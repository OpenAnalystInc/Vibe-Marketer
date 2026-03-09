# Activity Tracking System

## Overview

Every agent automatically tracks the outcomes of their work. The tracking system records:
- Campaign activities and their results
- Content performance (what resonates, what doesn't)
- Strategy effectiveness scores
- Channel performance comparisons
- A/B test results and learnings
- Agent task completion metrics
- Timeline adherence

The tracking system is the intelligence backbone of the 10X Vibe Marketer. It enables data-driven decision-making by accumulating institutional knowledge across every campaign, every piece of content, and every strategy executed. Over time, the system becomes smarter — recommending what works, warning about what doesn't, and auto-optimizing future plans.

---

## Tracking File Structure

```
output/tracking/
├── activity-log.md          # Master activity log (append-only)
├── campaigns/
│   └── {campaign-name}.md   # Per-campaign tracking
├── performance/
│   ├── channels.md          # Channel performance tracker
│   ├── content-types.md     # Content type performance
│   └── strategies.md        # Strategy effectiveness
├── learnings/
│   ├── what-works.md        # Proven tactics and approaches
│   └── what-doesnt.md       # Failed approaches and why
└── metrics/
    └── weekly-summary.md    # Weekly performance summary
```

---

## Activity Log Format

Each entry in `activity-log.md` follows this exact structure:

```markdown
## [DATE] [AGENT] [ACTION]
- **Task:** What was done
- **Result:** Outcome/deliverable
- **Metrics:** Relevant numbers (if applicable)
- **Status:** success/partial/failed
- **Learning:** Key takeaway
- **Files:** Output file paths
```

### Field Specifications

| Field | Required | Format | Description |
|-------|----------|--------|-------------|
| DATE | Yes | YYYY-MM-DD | Date the activity was completed |
| AGENT | Yes | Agent name (e.g., `Content-Writer`, `SEO-Strategist`) | Which agent performed the work |
| ACTION | Yes | Verb phrase (e.g., `Created Blog Post`, `Ran A/B Test`) | Short description of the action |
| Task | Yes | Free text | Detailed description of what was done |
| Result | Yes | Free text | The outcome or deliverable produced |
| Metrics | No | Numbers, percentages, scores | Any quantifiable results |
| Status | Yes | `success` / `partial` / `failed` | Outcome classification |
| Learning | Yes | Free text | The key insight or takeaway |
| Files | No | Comma-separated file paths | Paths to any output files created |

### Status Definitions

- **success** — Task completed fully, deliverable meets or exceeds quality standards, no issues.
- **partial** — Task completed but with caveats: quality below target, scope reduced, or requires follow-up.
- **failed** — Task could not be completed, deliverable rejected by Quality Judge, or approach proved unviable.

---

## Format Specifications

### Campaign Tracker Format (`campaigns/{campaign-name}.md`)

Each campaign gets its own tracking file created when the campaign begins:

```markdown
# Campaign: {Campaign Name}
**Created:** YYYY-MM-DD
**Status:** planning / active / completed / paused
**Goal:** Campaign objective
**Target Audience:** Who this campaign targets
**Channels:** List of channels used
**Budget:** If applicable

## Timeline
| Phase | Planned Start | Actual Start | Planned End | Actual End | Status |
|-------|--------------|-------------|-------------|------------|--------|

## Activities
### [DATE] [AGENT] [ACTION]
- **Task:** ...
- **Result:** ...
- **Status:** ...

## Results Summary
- **Total Content Pieces:** X
- **Best Performing:** ...
- **Worst Performing:** ...
- **Overall Quality Score:** X/10
- **Key Learnings:** ...
```

### Channel Performance Format (`performance/channels.md`)

Markdown table with these columns:

| Column | Format | Description |
|--------|--------|-------------|
| Date | YYYY-MM-DD | When the data was recorded |
| Channel | Channel name | e.g., Twitter, LinkedIn, Email, Blog |
| Campaign | Campaign name | Which campaign this belongs to |
| Metric | Metric name | e.g., engagement rate, click-through, impressions |
| Value | Number or percentage | The measured value |
| Verdict | positive / neutral / negative | Performance assessment |

### Content Type Performance Format (`performance/content-types.md`)

| Column | Format | Description |
|--------|--------|-------------|
| Date | YYYY-MM-DD | When the data was recorded |
| Content Type | Type name | e.g., blog post, tweet thread, video script |
| Topic | Topic/subject | What the content was about |
| Platform | Platform name | Where it was published |
| Engagement | Number or descriptor | Engagement level or metric |
| Verdict | high / medium / low | Performance tier |

### Strategy Effectiveness Format (`performance/strategies.md`)

| Column | Format | Description |
|--------|--------|-------------|
| Date | YYYY-MM-DD | When the strategy was evaluated |
| Strategy | Strategy name | e.g., "Thought leadership via LinkedIn" |
| Campaign | Campaign name | Which campaign used this strategy |
| Quality Score | X/10 | Score assigned by Quality Judge |
| Outcome | success / partial / failed | Overall outcome |
| Notes | Free text | Context and reasoning |

### Learnings Format (`learnings/what-works.md` and `learnings/what-doesnt.md`)

```markdown
### [DATE] — [Short Title]
- **Strategy/Tactic:** What was tried
- **Context:** Campaign and channel details
- **Evidence:** Data or scores that prove the outcome
- **Recommendation:** How to apply (or avoid) this in the future
- **Confidence:** high / medium / low (based on sample size and consistency)
```

---

## Agent Tracking Rules

1. **After completing any task**, the agent MUST append to `activity-log.md`.
2. **After a campaign phase completes**, update the campaign tracker in `campaigns/{campaign-name}.md`.
3. **Quality Judge scores** are logged to `performance/strategies.md`.
4. **Content performance data** goes to `performance/content-types.md`.
5. **Channel-specific results** go to `performance/channels.md`.
6. **Proven tactics** go to `learnings/what-works.md`.
7. **Failed approaches** go to `learnings/what-doesnt.md`.
8. **Never overwrite** — always append. The activity log is append-only.
9. **Never fabricate metrics** — if data is not available, mark as "N/A" or "pending."
10. **Always include the learning** — every entry must have a takeaway, even if minor.

---

## Intelligence Layer

The orchestrator reads tracking data to make intelligent decisions for all future work.

### How the Orchestrator Aggregates Data

The orchestrator performs the following aggregation steps before spawning agents for a new task:

1. **Read `performance/channels.md`** — Extract the top 3 and bottom 3 channels by verdict ratio (positive vs. negative entries).
2. **Read `performance/content-types.md`** — Identify which content types have the highest engagement verdicts.
3. **Read `performance/strategies.md`** — Calculate average Quality Score per strategy type. Flag any strategy with an average below 5/10.
4. **Read `learnings/what-works.md`** — Pull all entries with `high` confidence as proven recommendations.
5. **Read `learnings/what-doesnt.md`** — Pull all entries as warnings to pass to agents.
6. **Read `metrics/weekly-summary.md`** — Check the most recent weekly summary for current trends.

### What the Orchestrator Does With This Data

- **Recommend proven strategies** for new campaigns based on historical success.
- **Warn about approaches** that have failed before, including the reasons why.
- **Show performance trends** to the user when they ask for status updates.
- **Auto-optimize future campaign plans** based on historical data (e.g., if LinkedIn outperforms Twitter consistently, weight LinkedIn higher in future plans).
- **Suggest which channels/content types perform best** for the specific user and brand.

### Context Injection Template

When spawning agents, the orchestrator includes relevant tracking context using this template:

```
HISTORICAL CONTEXT:
- Best performing channels: [from channels.md — top 3 by positive verdict count]
- Proven content types: [from content-types.md — types with "high" engagement]
- Top strategies: [from strategies.md — strategies with avg score >= 7/10]
- Approaches to avoid: [from what-doesnt.md — all entries, summarized]
- Recent trends: [from weekly-summary.md — latest week's highlights]
Use this context to inform your work. Prioritize proven approaches unless the user requests experimentation.
```

---

## How Agents Read Past Learnings Before Starting New Work

Every agent, upon receiving a task, follows this protocol:

1. **Check `learnings/what-works.md`** — Read all proven tactics relevant to the current task type (content creation, strategy planning, channel selection, etc.).
2. **Check `learnings/what-doesnt.md`** — Read all failed approaches relevant to the current task type. Actively avoid repeating these mistakes.
3. **Check the relevant performance tracker** — If writing content, check `content-types.md`. If planning channels, check `channels.md`. If designing strategy, check `strategies.md`.
4. **Incorporate learnings into work** — The agent must explicitly reference at least one historical learning in their output rationale (e.g., "Based on past success with long-form LinkedIn posts, this campaign prioritizes that format.").
5. **If no historical data exists** — The agent proceeds with best practices and flags the output as "baseline" for future comparison.

### Agent Pre-Work Checklist

```
Before starting work, I have:
[ ] Read relevant entries from what-works.md
[ ] Read relevant entries from what-doesnt.md
[ ] Checked performance data for my task type
[ ] Identified at least one historical learning to apply
[ ] Noted any warnings from past failures
```

---

## Weekly Summary Generation

The weekly summary (`metrics/weekly-summary.md`) is auto-generated by the orchestrator every 7 days or on-demand when the user requests it.

### Weekly Summary Format

```markdown
## Week of [START DATE] to [END DATE]

### Activity Overview
- **Total Tasks Completed:** X
- **Success Rate:** X% (success / total)
- **Agents Active:** List of agents that worked this week

### Campaign Progress
| Campaign | Phase | Tasks Done | Quality Avg | Status |
|----------|-------|-----------|-------------|--------|

### Top Performers
- **Best Channel:** [Channel] — [Reason]
- **Best Content Type:** [Type] — [Reason]
- **Best Strategy:** [Strategy] — [Score]

### Areas for Improvement
- [Area 1] — [What went wrong and suggested fix]
- [Area 2] — [What went wrong and suggested fix]

### New Learnings Added
- [Count] new entries in what-works.md
- [Count] new entries in what-doesnt.md

### Recommendations for Next Week
1. [Recommendation based on data]
2. [Recommendation based on data]
3. [Recommendation based on data]
```

### Summary Generation Process

1. **Scan `activity-log.md`** for all entries in the past 7 days.
2. **Count statuses** — tally success, partial, and failed.
3. **Read `performance/`** files for new entries added this week.
4. **Read `learnings/`** files for new entries added this week.
5. **Calculate averages** — average quality scores, engagement rates.
6. **Identify patterns** — are certain channels trending up or down?
7. **Generate recommendations** — based on the data, what should next week focus on?
8. **Append the summary** to `metrics/weekly-summary.md` (do not overwrite previous weeks).

---

## Dashboard Integration with the Visualizer

The tracking system feeds data to the visualizer agent for dashboard generation.

### Data Points Available for Visualization

| Data Source | Visualization Type | Description |
|-------------|-------------------|-------------|
| `activity-log.md` | Timeline / Gantt chart | Show task completion over time |
| `channels.md` | Bar chart / Comparison | Channel performance side-by-side |
| `content-types.md` | Pie chart / Heatmap | Content type distribution and performance |
| `strategies.md` | Scatter plot / Trend line | Quality scores over time per strategy |
| `weekly-summary.md` | Dashboard cards | Key metrics at a glance |
| `what-works.md` | Highlighted list | Proven tactics for quick reference |
| `what-doesnt.md` | Warning list | Failed approaches to avoid |

### Visualizer Integration Protocol

When the user requests a dashboard or report:

1. The orchestrator reads all tracking files.
2. It aggregates data into structured summaries.
3. It passes the structured data to the visualizer agent with instructions:
   ```
   Generate a marketing performance dashboard using the following data:
   - Activity timeline: [from activity-log.md]
   - Channel comparison: [from channels.md]
   - Content performance: [from content-types.md]
   - Strategy scores: [from strategies.md]
   - Weekly trend: [from weekly-summary.md]
   Output format: HTML dashboard with charts
   ```
4. The visualizer creates the dashboard in `output/dashboards/`.

### Real-Time Status Queries

Users can ask the orchestrator questions like:
- "What's working best right now?" — Reads `what-works.md` and recent `channels.md` / `content-types.md`.
- "What should we stop doing?" — Reads `what-doesnt.md` and low-scoring entries in `strategies.md`.
- "Show me this week's progress" — Generates or reads the latest `weekly-summary.md`.
- "Compare channel performance" — Reads `channels.md` and generates a comparison view.
- "What content type should we focus on?" — Reads `content-types.md` and ranks by engagement verdict.

---

## Platform Research Tracking

Platform research sessions and results are tracked both in files and (optionally) in the database.

### File-Based Research Tracking

Research outputs are automatically saved to the `output/research/` directory structure:

```
output/research/
├── linkedin/           # LinkedIn platform research outputs
├── twitter/            # Twitter/X platform research outputs
├── reddit/             # Reddit platform research outputs
├── instagram/          # Instagram platform research outputs
├── facebook/           # Facebook platform research outputs
├── google-ads/         # Google Ads research outputs
├── google-keywords/    # Google Keywords research outputs
├── youtube/            # YouTube platform research outputs
├── pinterest/          # Pinterest platform research outputs
├── tiktok/             # TikTok platform research outputs
├── quora/              # Quora platform research outputs
├── medium/             # Medium platform research outputs
├── producthunt/        # Product Hunt platform research outputs
├── consolidated/       # Cross-platform consolidated reports
└── scraped/            # Web scraper downloaded assets
```

### Research Activity Log Format

Platform research adds entries to `activity-log.md`:

```markdown
## [DATE] [platform-{name}] [Platform Research]
- **Task:** Research {topic} on {platform}
- **Result:** {data_points_count} data points collected
- **Metrics:** Duration: {ms}ms, Quality: {score}/100
- **Status:** success/partial/failed
- **Learning:** {key insight from this platform}
- **Files:** output/research/{platform}/YYYY-MM-DD-{platform}-{topic}.md
```

### JSONL Knowledge Base Tracking

Research learnings are also persisted to the JSONL knowledge base for cross-session intelligence:
- `knowledge/learnings.jsonl` — Platform-specific learnings (e.g., "LinkedIn search syntax requires quotes for exact match")
- `knowledge/strategies.jsonl` — Research strategies that proved effective
- `knowledge/errors.jsonl` — Platform access errors and solutions

Agents read knowledge base context BEFORE starting research and write learnings AFTER completing research.

---

## System Initialization

When the tracking system is first set up, the following files are created with header templates:
- `activity-log.md` — Empty log ready for entries
- `performance/channels.md` — Table header, no data rows
- `performance/content-types.md` — Table header, no data rows
- `performance/strategies.md` — Table header, no data rows
- `learnings/what-works.md` — Empty, ready for entries
- `learnings/what-doesnt.md` — Empty, ready for entries
- `metrics/weekly-summary.md` — Empty, ready for weekly summaries

Campaign tracker files are created dynamically when a new campaign begins.

---

## Database-Backed Tracking

When DoltgreSQL marketing database is available, tracking data is stored in structured tables for richer querying:

### Migration from Files to Database

| File-Based | Database Table | Benefits |
|------------|---------------|----------|
| `activity-log.md` | `activity_log` | SQL queries, filtering by agent/date/status |
| `performance/channels.md` | `channel_performance` | Aggregation, ranking, trending |
| `performance/content-types.md` | `content_type_performance` | Cross-campaign analysis |
| `performance/strategies.md` | `strategy_effectiveness` | Score comparison, ROI tracking |
| `learnings/what-works.md` | `learnings WHERE type='works'` | Tag-based search, confidence filtering |
| `learnings/what-doesnt.md` | `learnings WHERE type='doesnt_work'` | Historical pattern detection |
| `metrics/weekly-summary.md` | `weekly_summaries` | Multi-week trending, averages |

### How Agents Write Tracking Data

**With Database (preferred):**
```sql
SELECT log_activity('agent-name', 'action', 'task', 'result', 'success', 'learning');
SELECT record_learning('works', 'title', 'strategy', 'recommendation', 'high');
```

**Without Database (fallback):**
Append to markdown files in `output/tracking/` using existing format.

### Orchestrator Intelligence Queries
The orchestrator uses pre-built views for fast intelligence loading:
- `v_recent_activity` — last 50 agent actions
- `v_top_channels` — channels ranked by success rate
- `v_proven_tactics` — high-confidence learnings
- `v_failed_approaches` — approaches to avoid
- `v_active_campaigns` — current campaign status
- `get_agent_context()` — all-in-one intelligence function

### Dual-Write Strategy
Agents can optionally write to BOTH database and files:
1. Always write to database (primary) when available
2. Optionally export key data to markdown files for human browsing
3. File-based tracking is always the fallback when DB is unavailable

---

*Developed by 10x.in*
