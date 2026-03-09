#!/usr/bin/env python3
"""
10X Vibe Marketer — Knowledge Base Manager
Adapted from 10x Research-Skill by OpenAnalyst

Manages JSONL-based knowledge storage for strategies, plans, learnings, prompts, errors, and templates.
Agents use this to persist intelligence across sessions.

Usage:
    python knowledge_base.py init                                    # Initialize knowledge base
    python knowledge_base.py add learnings --title "..." --description "..." --tags tag1 tag2
    python knowledge_base.py search "query" --type learnings
    python knowledge_base.py context research --tags linkedin seo
    python knowledge_base.py stats
    python knowledge_base.py list --type strategies --verbose
"""

import json
import os
import sys
from datetime import datetime
from pathlib import Path
from typing import Optional, List, Dict, Any
import argparse
import hashlib

# Get script directory and knowledge base path
SCRIPT_DIR = Path(__file__).parent
PROJECT_DIR = SCRIPT_DIR.parent.parent  # Two levels up: scripts/research/ -> project root
KNOWLEDGE_DIR = PROJECT_DIR / "knowledge"

# Knowledge base files
KB_FILES = {
    "strategies": KNOWLEDGE_DIR / "strategies.jsonl",
    "plans": KNOWLEDGE_DIR / "plans.jsonl",
    "learnings": KNOWLEDGE_DIR / "learnings.jsonl",
    "prompts": KNOWLEDGE_DIR / "prompts.jsonl",
    "errors": KNOWLEDGE_DIR / "errors.jsonl",
    "templates": KNOWLEDGE_DIR / "templates.jsonl"
}


def ensure_knowledge_dir():
    """Ensure knowledge directory exists."""
    KNOWLEDGE_DIR.mkdir(parents=True, exist_ok=True)
    for kb_type, filepath in KB_FILES.items():
        if not filepath.exists():
            filepath.touch()
            print(f"Created: {filepath.name}")


def generate_id(kb_type: str) -> str:
    """Generate a unique ID for a knowledge entry."""
    prefix_map = {
        "strategies": "strat",
        "plans": "plan",
        "learnings": "learn",
        "prompts": "prompt",
        "errors": "err",
        "templates": "tmpl"
    }
    prefix = prefix_map.get(kb_type, "kb")
    timestamp = datetime.now().strftime("%Y%m%d%H%M%S")
    unique = hashlib.md5(f"{timestamp}{os.urandom(4)}".encode()).hexdigest()[:4]
    return f"{prefix}_{timestamp}_{unique}"


def compute_content_hash(data: Dict[str, Any]) -> str:
    """Compute SHA-256 hash of entry data for deduplication."""
    # Normalize: sort keys, remove volatile fields (id, timestamp, usage_count, last_used)
    stable_data = {k: v for k, v in data.items()
                   if k not in ("id", "timestamp", "usage_count", "last_used", "updated_at", "type")}
    content_str = json.dumps(stable_data, sort_keys=True, ensure_ascii=False)
    return hashlib.sha256(content_str.encode('utf-8')).hexdigest()


def load_entries(kb_type: str) -> List[Dict[str, Any]]:
    """Load all entries from a knowledge base file."""
    filepath = KB_FILES.get(kb_type)
    if not filepath or not filepath.exists():
        return []

    entries = []
    with open(filepath, 'r', encoding='utf-8') as f:
        for line in f:
            line = line.strip()
            if line:
                try:
                    entries.append(json.loads(line))
                except json.JSONDecodeError:
                    continue
    return entries


def save_entries(kb_type: str, entries: List[Dict[str, Any]]):
    """Save entries to a knowledge base file."""
    filepath = KB_FILES.get(kb_type)
    if not filepath:
        return

    with open(filepath, 'w', encoding='utf-8') as f:
        for entry in entries:
            f.write(json.dumps(entry, ensure_ascii=False) + '\n')


def add_entry(kb_type: str, entry_data: Dict[str, Any]) -> str:
    """Add a new entry to the knowledge base. Deduplicates by content hash."""
    entries = load_entries(kb_type)

    # Compute content hash for dedup
    content_hash = compute_content_hash(entry_data)

    # Check for existing entry with same content hash
    for i, existing in enumerate(entries):
        if existing.get("content_hash") == content_hash:
            # Duplicate found — update usage instead of inserting
            entries[i]["usage_count"] = existing.get("usage_count", 0) + 1
            entries[i]["last_used"] = datetime.now().isoformat() + "Z"
            save_entries(kb_type, entries)
            return existing.get("id", "duplicate")

    # Not a duplicate — generate ID and add
    entry_id = generate_id(kb_type)
    entry_data["id"] = entry_id
    entry_data["timestamp"] = datetime.now().isoformat() + "Z"
    entry_data["type"] = kb_type.rstrip('s')  # Remove plural
    entry_data["content_hash"] = content_hash

    # Set defaults
    if "usage_count" not in entry_data:
        entry_data["usage_count"] = 0
    if "tags" not in entry_data:
        entry_data["tags"] = []

    entries.append(entry_data)
    save_entries(kb_type, entries)

    return entry_id


def search_entries(kb_type: str, query: str, tags: Optional[List[str]] = None) -> List[Dict[str, Any]]:
    """Search entries by query string and/or tags."""
    entries = load_entries(kb_type)
    results = []

    query_lower = query.lower() if query else ""

    for entry in entries:
        # Search in title and description
        title = entry.get("title", "").lower()
        description = entry.get("description", "").lower()
        entry_tags = entry.get("tags", [])

        # Check query match
        query_match = not query or query_lower in title or query_lower in description

        # Check tags match
        tags_match = not tags or any(tag in entry_tags for tag in tags)

        if query_match and tags_match:
            results.append(entry)

    return results


def get_entry(kb_type: str, entry_id: str) -> Optional[Dict[str, Any]]:
    """Get a specific entry by ID."""
    entries = load_entries(kb_type)
    for entry in entries:
        if entry.get("id") == entry_id:
            return entry
    return None


def update_entry(kb_type: str, entry_id: str, updates: Dict[str, Any]) -> bool:
    """Update an existing entry."""
    entries = load_entries(kb_type)

    for i, entry in enumerate(entries):
        if entry.get("id") == entry_id:
            entries[i].update(updates)
            entries[i]["updated_at"] = datetime.now().isoformat() + "Z"
            save_entries(kb_type, entries)
            return True

    return False


def increment_usage(kb_type: str, entry_id: str) -> bool:
    """Increment usage count for an entry."""
    entries = load_entries(kb_type)

    for i, entry in enumerate(entries):
        if entry.get("id") == entry_id:
            entries[i]["usage_count"] = entry.get("usage_count", 0) + 1
            entries[i]["last_used"] = datetime.now().isoformat() + "Z"
            save_entries(kb_type, entries)
            return True

    return False


def check_existing(query: str, tags: Optional[List[str]] = None, max_age_days: int = 7) -> List[Dict[str, Any]]:
    """
    Check if relevant data already exists in KB.
    Returns matching entries that are fresh (within max_age_days).
    Used by agents to implement KB-first pattern.
    """
    from datetime import timedelta

    cutoff = datetime.now() - timedelta(days=max_age_days)
    results = []

    for kb_type in KB_FILES.keys():
        matches = search_entries(kb_type, query, tags)
        for entry in matches:
            # Check freshness
            ts = entry.get("timestamp", "")
            try:
                entry_date = datetime.fromisoformat(ts.rstrip("Z"))
                if entry_date >= cutoff:
                    entry["_kb_type"] = kb_type
                    entry["_age_days"] = (datetime.now() - entry_date).days
                    results.append(entry)
            except (ValueError, TypeError):
                continue

    # Sort by relevance (usage_count) then freshness
    results.sort(key=lambda x: (-x.get("usage_count", 0), x.get("_age_days", 999)))
    return results


def find_or_fetch(query: str, tags: Optional[List[str]] = None, max_age_days: int = 7) -> Optional[List[Dict[str, Any]]]:
    """
    KB-first orchestration function.
    Returns existing KB data if fresh, or None if caller should fetch from web.

    Usage by agents:
        results = find_or_fetch("SaaS SEO trends", tags=["seo", "saas"])
        if results:
            # Use KB data directly
            ...
        else:
            # Fetch from web, then save to KB
            ...
    """
    existing = check_existing(query, tags, max_age_days)
    if existing:
        # Increment usage for retrieved entries
        for entry in existing:
            kb_type = entry.pop("_kb_type", None)
            entry.pop("_age_days", None)
            if kb_type and entry.get("id"):
                increment_usage(kb_type, entry["id"])
        return existing
    return None


def delete_entry(kb_type: str, entry_id: str) -> bool:
    """Delete an entry by ID."""
    entries = load_entries(kb_type)
    original_count = len(entries)

    entries = [e for e in entries if e.get("id") != entry_id]

    if len(entries) < original_count:
        save_entries(kb_type, entries)
        return True

    return False


def list_all(kb_type: Optional[str] = None) -> Dict[str, List[Dict[str, Any]]]:
    """List all entries, optionally filtered by type."""
    result = {}

    types_to_list = [kb_type] if kb_type else list(KB_FILES.keys())

    for t in types_to_list:
        if t in KB_FILES:
            result[t] = load_entries(t)

    return result


def get_stats() -> Dict[str, Any]:
    """Get statistics about the knowledge base."""
    stats = {
        "total_entries": 0,
        "by_type": {},
        "most_used": [],
        "recent": []
    }

    all_entries = []

    for kb_type in KB_FILES.keys():
        entries = load_entries(kb_type)
        stats["by_type"][kb_type] = len(entries)
        stats["total_entries"] += len(entries)
        all_entries.extend(entries)

    # Sort by usage
    by_usage = sorted(all_entries, key=lambda x: x.get("usage_count", 0), reverse=True)
    stats["most_used"] = by_usage[:5]

    # Sort by timestamp
    by_time = sorted(all_entries, key=lambda x: x.get("timestamp", ""), reverse=True)
    stats["recent"] = by_time[:5]

    return stats


def get_context(task_type: str, tags: Optional[List[str]] = None) -> Dict[str, List[Dict[str, Any]]]:
    """
    Get relevant context from knowledge base for a task.
    This is the main function to call before executing any task.
    """
    context = {
        "strategies": [],
        "plans": [],
        "learnings": [],
        "prompts": [],
        "templates": [],
        "errors": []
    }

    # Map task types to relevant knowledge
    task_tag_map = {
        "research": ["research", "web-tools", "websearch", "platform", "trending"],
        "content": ["content", "blog", "email", "social", "writing"],
        "image": ["image", "generation", "gemini", "visual"],
        "scrape": ["scraping", "assets", "download", "web"],
        "analyze": ["analysis", "competitor", "review"],
        "plan": ["planning", "strategy", "workflow"],
        "seo": ["seo", "keywords", "serp", "backlinks", "ranking"],
        "social": ["social", "linkedin", "twitter", "instagram", "tiktok", "facebook"],
        "email": ["email", "newsletter", "sequence", "drip"],
        "ads": ["ads", "ppc", "google-ads", "meta-ads", "budget"],
        "brand": ["brand", "voice", "identity", "messaging"],
        "funnel": ["funnel", "cro", "conversion", "landing-page"],
        "outreach": ["outreach", "pr", "link-building", "influencer"],
        "community": ["community", "engagement", "moderation"],
        "linkedin": ["linkedin", "professional", "b2b"],
        "twitter": ["twitter", "x", "threads", "hashtags"],
        "reddit": ["reddit", "subreddit", "community"],
        "instagram": ["instagram", "reels", "stories", "carousel"],
        "youtube": ["youtube", "video", "thumbnail", "channel"],
        "tiktok": ["tiktok", "short-form", "trends", "sounds"],
        "google-ads": ["google-ads", "ppc", "bid", "quality-score"],
        "google-keywords": ["keywords", "serp", "search-volume", "trends"],
        "pinterest": ["pinterest", "pins", "boards", "visual"],
        "facebook": ["facebook", "groups", "pages", "ad-library"],
        "quora": ["quora", "questions", "answers", "pain-points"],
        "medium": ["medium", "articles", "publications", "thought-leadership"],
        "producthunt": ["producthunt", "launches", "upvotes", "makers"],
    }

    # Get relevant tags
    search_tags = tags or []
    if task_type in task_tag_map:
        search_tags.extend(task_tag_map[task_type])

    # Search each knowledge type
    for kb_type in context.keys():
        if search_tags:
            context[kb_type] = search_entries(kb_type, "", search_tags)
        else:
            # Get top entries by usage if no specific tags
            entries = load_entries(kb_type)
            context[kb_type] = sorted(entries, key=lambda x: x.get("usage_count", 0), reverse=True)[:3]

    return context


def print_entry(entry: Dict[str, Any], verbose: bool = False):
    """Print a formatted entry."""
    print(f"\n  [{entry.get('id', 'N/A')}] {entry.get('title', 'Untitled')}")
    print(f"  {entry.get('description', 'No description')[:100]}...")
    if verbose:
        print(f"  Tags: {', '.join(entry.get('tags', []))}")
        print(f"  Usage: {entry.get('usage_count', 0)} | Created: {entry.get('timestamp', 'N/A')[:10]}")


def main():
    parser = argparse.ArgumentParser(description="10X Vibe Marketer Knowledge Base Manager")
    subparsers = parser.add_subparsers(dest="command", help="Commands")

    # Add command
    add_parser = subparsers.add_parser("add", help="Add a new entry")
    add_parser.add_argument("type", choices=list(KB_FILES.keys()), help="Knowledge type")
    add_parser.add_argument("--title", required=True, help="Entry title")
    add_parser.add_argument("--description", required=True, help="Entry description")
    add_parser.add_argument("--tags", nargs="+", default=[], help="Tags for the entry")

    # Search command
    search_parser = subparsers.add_parser("search", help="Search entries")
    search_parser.add_argument("query", nargs="?", default="", help="Search query")
    search_parser.add_argument("--type", choices=list(KB_FILES.keys()), help="Filter by type")
    search_parser.add_argument("--tags", nargs="+", help="Filter by tags")

    # List command
    list_parser = subparsers.add_parser("list", help="List all entries")
    list_parser.add_argument("--type", choices=list(KB_FILES.keys()), help="Filter by type")
    list_parser.add_argument("--verbose", "-v", action="store_true", help="Verbose output")

    # Context command
    context_parser = subparsers.add_parser("context", help="Get context for a task")
    context_parser.add_argument("task_type", help="Type of task (research, content, seo, linkedin, etc.)")
    context_parser.add_argument("--tags", nargs="+", help="Additional tags")

    # Stats command
    subparsers.add_parser("stats", help="Show knowledge base statistics")

    # Init command
    subparsers.add_parser("init", help="Initialize knowledge base")

    # Check command (KB-first lookup for agents)
    check_parser = subparsers.add_parser("check", help="Check if data exists in KB (KB-first pattern)")
    check_parser.add_argument("--query", required=True, help="Topic to check for")
    check_parser.add_argument("--tags", nargs="+", help="Filter by tags")
    check_parser.add_argument("--max-age", type=int, default=7, help="Max age in days (default: 7)")

    args = parser.parse_args()

    if args.command == "init":
        ensure_knowledge_dir()
        print("Knowledge base initialized!")
        print(f"Location: {KNOWLEDGE_DIR}")

    elif args.command == "add":
        entry_id = add_entry(args.type, {
            "title": args.title,
            "description": args.description,
            "tags": args.tags
        })
        print(f"Added entry: {entry_id}")

    elif args.command == "search":
        kb_type = args.type
        if kb_type:
            results = search_entries(kb_type, args.query, args.tags)
            print(f"\n{kb_type.upper()} ({len(results)} results):")
            for entry in results:
                print_entry(entry)
        else:
            for t in KB_FILES.keys():
                results = search_entries(t, args.query, args.tags)
                if results:
                    print(f"\n{t.upper()} ({len(results)} results):")
                    for entry in results:
                        print_entry(entry)

    elif args.command == "list":
        all_entries = list_all(args.type)
        for kb_type, entries in all_entries.items():
            print(f"\n{'='*60}")
            print(f"{kb_type.upper()} ({len(entries)} entries)")
            print("="*60)
            for entry in entries:
                print_entry(entry, args.verbose)

    elif args.command == "context":
        context = get_context(args.task_type, args.tags)
        print(f"\nContext for '{args.task_type}' task:")
        print("="*60)
        for kb_type, entries in context.items():
            if entries:
                print(f"\n{kb_type.upper()}:")
                for entry in entries[:3]:
                    print_entry(entry)

    elif args.command == "stats":
        stats = get_stats()
        print("\n10X Vibe Marketer Knowledge Base Statistics")
        print("="*60)
        print(f"Total entries: {stats['total_entries']}")
        print("\nBy type:")
        for t, count in stats["by_type"].items():
            print(f"  {t}: {count}")
        if stats["most_used"]:
            print("\nMost used:")
            for entry in stats["most_used"]:
                print(f"  [{entry.get('usage_count', 0)}x] {entry.get('title', 'Untitled')}")

    elif args.command == "check":
        results = check_existing(args.query, args.tags, args.max_age)
        if results:
            print(f"FOUND {len(results)} matching entries (fresh within {args.max_age} days):")
            for entry in results:
                age = entry.pop("_age_days", "?")
                kb_type = entry.pop("_kb_type", "unknown")
                print(f"\n  [{kb_type}] {entry.get('id', 'N/A')} — {entry.get('title', 'Untitled')}")
                print(f"  Age: {age} days | Usage: {entry.get('usage_count', 0)}x")
                print(f"  {entry.get('description', 'No description')[:120]}")
        else:
            print("NOT_FOUND")

    else:
        parser.print_help()


if __name__ == "__main__":
    main()
