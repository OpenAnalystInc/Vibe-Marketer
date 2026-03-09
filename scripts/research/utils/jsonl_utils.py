"""
JSONL Utilities - Helper functions for JSONL files
"""

import json
from pathlib import Path
from typing import List, Dict, Any, Optional


def read_jsonl(filepath: Path) -> List[Dict[str, Any]]:
    """Read all entries from a JSONL file, skipping schema line."""
    entries = []
    if not filepath.exists():
        return entries
    with open(filepath, 'r', encoding='utf-8') as f:
        for line in f:
            line = line.strip()
            if not line:
                continue
            try:
                data = json.loads(line)
                if "_schema" not in data:
                    entries.append(data)
            except json.JSONDecodeError:
                continue
    return entries


def append_entry(filepath: Path, entry: Dict[str, Any]) -> bool:
    """Append a single entry to a JSONL file."""
    filepath.parent.mkdir(parents=True, exist_ok=True)
    with open(filepath, 'a', encoding='utf-8') as f:
        f.write(json.dumps(entry, ensure_ascii=False) + '\n')
    return True


def find_by_id(filepath: Path, entry_id: str) -> Optional[Dict[str, Any]]:
    """Find a single entry by its ID."""
    for entry in read_jsonl(filepath):
        if entry.get("id") == entry_id:
            return entry
    return None


def count_by_field(filepath: Path, field: str) -> Dict[str, int]:
    """Count entries grouped by a field value."""
    counts = {}
    for entry in read_jsonl(filepath):
        value = entry.get(field, "unknown")
        counts[value] = counts.get(value, 0) + 1
    return counts
