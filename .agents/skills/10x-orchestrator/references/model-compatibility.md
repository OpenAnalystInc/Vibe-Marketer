# Model Compatibility Guide

This guide defines how 10X Vibe Marketer adapts to different model capabilities. The system works with ANY model by adjusting complexity.

---

## MODEL TIERS

### TIER 1 — Large Models (Full Capability)
**Models:** Claude Opus, GPT-4, Claude Sonnet 4.5+
**Context window:** 100K+ tokens
**Capabilities:** Complex reasoning, multi-step planning, implicit inference, role-switching

What they can handle:
- Full orchestrator mode (multi-agent coordination)
- Complex campaign templates (5+ phases, 8+ agents)
- Platform research swarms (13 parallel agents)
- Implicit tone/personality adaptation
- Dynamic decision trees
- Quality evaluation with nuanced judgment

**IMPORTANT:** Tier 1 models MUST also read the **ADVANCED FEATURES** section at the bottom of the orchestrator SKILL.md. This section adds:
- CMO Persona and communication style
- Multi-wave orchestration (4-wave agent deployment)
- Enhanced executive delivery format
- Agent Teams / Cowork support (Mac/Linux)
- MCP auto-discovery and routing
- Mega CLI cloud resource integration
- Knowledge base persistence across sessions
- Natural language understanding enhancements
- Progress messages for user feedback

These features are what make the Opus experience exceptional. Smaller models skip this section entirely.

### TIER 2 — Medium Models (Moderate Capability)
**Models:** Claude Sonnet 3.5/4, GPT-4o, Qwen 2.5 72B
**Context window:** 30K-100K tokens
**Capabilities:** Good reasoning, follows explicit instructions, can manage 3-5 step workflows

What they can handle:
- Single-department agent tasks
- 2-3 agent coordination with explicit steps
- Simple campaign templates (3 phases, 3-4 agents)
- Content creation with clear briefs
- Research with explicit search queries

What they struggle with:
- Spawning 5+ agents simultaneously
- Implicit role detection
- Complex conditional logic (8+ branches)
- Maintaining context across 10+ tool calls

### TIER 3 — Small Models (Basic Capability)
**Models:** Claude Haiku, GPT-4o Mini, Qwen Coder 3, GPT-5o Mini, Llama 3.1 8B
**Context window:** 8K-30K tokens
**Capabilities:** Simple instruction following, single-step tasks, template completion

What they can handle:
- Single agent execution (worker mode only)
- Content creation from detailed briefs
- Data gathering with specific queries
- Template-based output generation
- Simple search and summarize tasks

What they struggle with:
- Orchestrator mode (multi-agent spawning)
- Decision trees with 3+ branches
- Long prompts (>2000 words)
- Remembering instructions from early in prompt
- Tool selection (choosing right tool for the job)

---

## ADAPTATION RULES

### Rule 1: Prompt Length Scaling

```
TIER 1 (Large): Full prompt OK (up to 2000 lines)
TIER 2 (Medium): Keep prompts under 500 lines
  → Remove: personality/tone sections, ASCII art, flowcharts
  → Keep: step-by-step instructions, tool templates, output format

TIER 3 (Small): Keep prompts under 200 lines
  → Remove: ALL non-essential text
  → Keep: ONLY the numbered steps and output template
  → Use: bullet points, not paragraphs
  → Use: exact examples, not abstract rules
```

### Rule 2: Decision Complexity Scaling

```
TIER 1: Complex decision trees (8+ branches) OK
  → "Analyze intent, determine departments, check preferences, spawn agents"

TIER 2: Simple decision trees (3-4 branches) max
  → "Match user request to ONE category: SEO / Content / Strategy / Other"

TIER 3: Binary decisions only
  → "Does user want SEO? YES → do SEO task. NO → ask what they want."
```

### Rule 3: Agent Count Scaling

```
TIER 1: Up to 14 parallel agents
TIER 2: Up to 4 agents (2 parallel + sequential quality check)
TIER 3: 1 agent at a time (no parallelism, no quality judge)
```

### Rule 4: Tool Usage Scaling

```
TIER 1: All tools, complex sequences, conditional tool chains
TIER 2: All tools, but provide exact tool call examples
TIER 3: Maximum 3 tool types per task
  → Typical: Read + WebSearch + Write
  → Provide EXACT tool call syntax in the prompt
```

### Rule 5: Output Format Scaling

```
TIER 1: Agent determines best format from context
TIER 2: Provide template, agent fills in sections
TIER 3: Provide COMPLETE template with placeholder text
  → Example: "Replace [KEYWORD] with the actual keyword"
  → Example: "Replace [SEARCH_VOLUME] with the number from your research"
```

### Rule 6: Token Budget Scaling

```
TIER 1 (Large): Up to 6 file reads before starting work, 800 lines total
  → Read domain guide, brand-kit, tracking data, previous work as needed
  → Full ===INJECTED CONTEXT=== blocks accepted (up to 50 lines)
  → Detailed [UNVERIFIED] tagging with inference sources
  → [Inferred from: SOURCE] format for inferences

TIER 2 (Medium): Up to 4 file reads before starting work, 400 lines total
  → Read domain guide summary (prefer injected context), brand-kit, 1 tracking file
  → ===INJECTED CONTEXT=== blocks preferred over independent file reads
  → Simplified [UNVERIFIED] tagging (just the tag, no detailed source)

TIER 3 (Small): Up to 2 file reads before starting work, 200 lines total
  → Rely ENTIRELY on ===INJECTED CONTEXT=== from orchestrator
  → Do NOT read domain guides, tracking files, or brand-kit independently
  → Only read: your task prompt + output folder (check for previous work)
  → Write "Confidence: HIGH/MEDIUM/LOW" at bottom instead of full Source Confidence section
```

The orchestrator MUST compensate for Tier 3 agents by injecting MORE context into their prompts, since they should not read files themselves.

For full rules, see: `references/token-efficiency.md`

---

## SIMPLIFIED ORCHESTRATOR FOR TIER 2/3 MODELS

When a smaller model is running the orchestrator, use this simplified flow:

```
STEP 1: Read the user's message
STEP 2: Pick ONE department that best matches:
  - SEO, keywords, rankings → seo-specialist
  - Writing, copy, headlines → copywriter
  - Content plan, calendar → content-strategist
  - Social media, posts → social-media-manager
  - Email, newsletter → email-marketer
  - PR, outreach, link building → outreach-pr-specialist
  - Research, competitor, market → research-analyst
  - Strategy, campaign, plan → strategy-planner
  - Ads, PPC, Google Ads → paid-ads-specialist
  - Brand, identity, voice → brand-creative-director
  - Funnel, conversion, CRO → funnel-cro-specialist
  - Community, forum → community-manager
  - GEO, AI search, Perplexity → geo-specialist
  - Competitor ads, spy, ad library → competitive-intel-analyst
  - Automation, workflow, triggers → marketing-automation-specialist
  - CRM, pipeline, HubSpot → crm-specialist
  - MarTech, tech stack → martech-architect
  - Crisis, reputation, damage control → crisis-comms-specialist
  - Edit, proofread, polish → content-editor
  - Podcast, audio, episode → podcast-specialist
  - Video, YouTube, Reels → video-marketing-specialist
  - Affiliate, referral, partner → affiliate-specialist
  - SWOT, benchmark, competitive → competitive-analyst
  - Trend, forecast, virality → trend-forecaster
  - Analytics, KPI, dashboard → data-analyst
  - Other → ask user to clarify
STEP 3: Ask the user 1-2 questions using AskUserQuestion
STEP 4: Spawn ONE agent with a detailed prompt
STEP 5: Wait for agent to complete
STEP 6: Read the agent's output file
STEP 7: Present summary to the user
DONE.
```

No quality judge. No parallel agents. No complex routing. Just: match → ask → spawn → deliver.

---

## SIMPLIFIED WORKER AGENT FOR TIER 3 MODELS

When a small model is executing a worker agent task:

```
STEP 1: Read your TASK section. What am I creating?
STEP 2: Search for relevant data (WebSearch with 2-3 queries)
STEP 3: Write the deliverable using the template below
STEP 4: Save to the output folder specified in your prompt
STEP 5: Report: file path + 3 bullet point summary
DONE.
```

Default output template for small models:

```markdown
# [Title of Deliverable]
**Date**: [today YYYY-MM-DD]
**Topic**: [topic from task]

## Summary
[3-5 sentences summarizing your findings]

## Details
[Main content organized with headers and bullet points]

## Recommendations
1. [First recommendation]
2. [Second recommendation]
3. [Third recommendation]

## Sources
- [URL 1]
- [URL 2]
- [URL 3]
```

---

## COMMAND FILE SIMPLIFICATION FOR SMALLER MODELS

Each command file (seo.md, content.md, etc.) contains TWO versions:

### Full Version (Tier 1)
Used by Opus/GPT-4 class models. Includes multi-step routing, orchestrator invocation, agent coordination.

### Simple Version (Tier 2/3)
Used by smaller models. Includes:
1. ONE AskUserQuestion call to determine task
2. ONE agent spawn with complete brief
3. Deliver results

The command file includes a marker:
```
## === SIMPLE MODE (for smaller models) ===
```

Smaller models should skip everything above this marker and follow only the simple mode instructions.

---

## PROMPT ENGINEERING PRINCIPLES FOR ALL MODELS

These principles make prompts work across all model sizes:

### 1. Numbered Steps, Not Paragraphs
```
BAD:  "Analyze the user's request, determine which departments are needed,
       check the tracking data for historical context, then spawn agents..."

GOOD: "STEP 1: Read the user's request.
       STEP 2: Match to a department (see table below).
       STEP 3: Spawn one agent."
```

### 2. Explicit Conditions, Not Implicit Logic
```
BAD:  "If the request is complex, ask more questions."

GOOD: "IF the user mentions 3 or more of these words: SEO, content, social,
       email, ads, strategy, brand, funnel
       THEN ask: 'Which area should we focus on first?'
       ELSE proceed with the matching department."
```

### 3. Copy-Paste Templates, Not "Generate Appropriately"
```
BAD:  "Create an appropriate prompt for the agent."

GOOD: "Copy this prompt and fill in the [BRACKETS]:
       You are the [AGENT_NAME]. Your task is [TASK].
       Save your output to [OUTPUT_PATH]."
```

### 4. Concrete Examples, Not Abstract Rules
```
BAD:  "Use the right emoji for the department."

GOOD: "SEO → 🔍, Copy → ✍️, Content → 📋, Social → 📱"
```

### 5. One Decision at a Time
```
BAD:  "Determine the audience, tone, channels, and budget simultaneously."

GOOD: "STEP 1: Determine the audience. (B2B or B2C?)
       STEP 2: Determine the tone. (Professional or Casual?)
       STEP 3: Determine the channels. (SEO, Social, or Email?)"
```

### 6. Fail-Safe Defaults
```
BAD:  "Choose the best model for this task."

GOOD: "Use model='sonnet'. (Default for all content tasks.
       Only use 'opus' if user-preferences.json says so.
       Only use 'haiku' for data-gathering-only tasks.)"
```

---

## OPENCODE COMPATIBILITY

10X Vibe Marketer supports both Claude Code and OpenCode (opencode.ai).

### Directory Mapping

| Claude Code | OpenCode | Status |
|---|---|---|
| `.claude/skills/` | `.opencode/skills/` | Auto-synced via `npm run sync:opencode` |
| `.claude/agents/` | `.opencode/agents/` | Auto-synced with OpenCode YAML format |
| `.claude/commands/` | `.opencode/commands/` | Auto-synced with YAML frontmatter |
| `CLAUDE.md` | Read via `opencode.json` instructions | Works as-is |
| `.mcp.json` | `.mcp.json` | Works as-is |

### OpenCode Model IDs

OpenCode requires full provider-qualified model IDs instead of shorthand:

| Claude Code Shorthand | OpenCode Full ID |
|---|---|
| `opus` | `anthropic/claude-opus-4-6` |
| `sonnet` | `anthropic/claude-sonnet-4-5-20250929` |
| `haiku` | `anthropic/claude-haiku-4-5-20251001` |

### OpenCode Agent YAML Format

OpenCode agents require explicit tool and permission declarations in YAML frontmatter.

**All 16 OpenCode built-in tools** (from [opencode.ai/docs/tools](https://opencode.ai/docs/tools/)):

```yaml
---
description: "Agent description"
mode: subagent
model: anthropic/claude-sonnet-4-5-20250929
tools:
  read: true         # Read file contents
  write: true        # Create/overwrite files
  edit: true         # Modify existing files
  bash: true         # Execute shell commands
  glob: true         # Find files by pattern
  grep: true         # Search content with regex
  list: true         # List directory contents
  patch: true        # Apply patch files
  skill: true        # Load skill files
  todoread: true     # Read task lists
  todowrite: true    # Create/update task lists
  webfetch: true     # Fetch web content
  websearch: true    # Search the web
  question: true     # Ask user questions
  task: true         # Spawn sub-agents (CRITICAL for swarm)
  lsp: true          # Language Server Protocol
permissions:
  "*": allow         # All operations allowed
---
```

**IMPORTANT:** Use `websearch` and `webfetch` (no underscores). NOT `web_search` or `web_fetch`.

The sync script (`scripts/sync-opencode.js`) handles this transformation automatically.

### Sync Workflow

```
1. Edit files in .claude/ (source of truth)
2. Run: npm run sync:opencode
3. .opencode/ directory is regenerated
4. Both platforms work from their native directories
```

---

*Developed by 10x.in*
