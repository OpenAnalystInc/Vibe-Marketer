<!-- AUTO-GENERATED from .claude/ — DO NOT EDIT DIRECTLY. Run: npm run sync:opencode -->

---
description: "Quick status check"
---

# /status - Quick Status Check

Quick status check for the 10X Vibe Marketer system. Shows current campaign status, active tasks, recent outputs, and system health at a glance.

## Instructions

When the user runs `/status`, follow these steps immediately (no menu needed):

### Step 1: Scan System Health

Check the following components:

**1. Skill Files:**
Verify these exist:
- `.claude/skills/10x-orchestrator/SKILL.md`
- `.claude/skills/10x-campaigns/SKILL.md`
- `.claude/skills/10x-visualizer/SKILL.md`
- `.claude/skills/10x-setup/SKILL.md`

**2. Command Files:**
Verify these exist:
- `.claude/commands/campaign.md`
- `.claude/commands/audit.md`
- `.claude/commands/report.md`
- `.claude/commands/setup.md`
- `.claude/commands/seo.md`
- `.claude/commands/content.md`
- `.claude/commands/social.md`
- `.claude/commands/email.md`
- `.claude/commands/ads.md`
- `.claude/commands/brand.md`
- `.claude/commands/funnel.md`
- `.claude/commands/outreach.md`
- `.claude/commands/research.md`
- `.claude/commands/strategy.md`
- `.claude/commands/community.md`
- `.claude/commands/copy.md`
- `.claude/commands/track.md`
- `.claude/commands/visualize.md`
- `.claude/commands/status.md`
- `.claude/commands/mega.md`
- `.claude/commands/help-10x.md`

**3. Resource Files:**
Check for:
- `resources/brand-kit/brand-voice.md`
- `resources/templates/` directory with template files

**4. Output Directories:**
Check for:
- `output/campaigns/`
- `output/content/`
- `output/reports/`
- `output/strategies/`
- `output/visuals/`

**5. Integrations:**
Check `.mcp.json` for configured integrations (Supabase, Pinecone). Check `node_modules/` for TLDraw SDK. Check Mega CLI availability.

### Database Health
- Check if DoltgreSQL container is running: `docker ps --filter "name=10x-marketer-db" --format "{{.Status}}"`
- If running, show table counts:
```sql
SELECT COUNT(*) as count, 'campaigns' as tbl FROM campaigns
UNION ALL SELECT COUNT(*), 'marketing_tactics' FROM marketing_tactics
UNION ALL SELECT COUNT(*), 'design_templates' FROM design_templates
UNION ALL SELECT COUNT(*), 'activity_log' FROM activity_log
UNION ALL SELECT COUNT(*), 'learnings' FROM learnings
UNION ALL SELECT COUNT(*), 'content_library' FROM content_library;
```
- Show recent Dolt commit: `SELECT * FROM DOLT_LOG LIMIT 1;`
- Show MCP status: Check if `marketing-db` entry exists in `.mcp.json`
- If not running: Show "DoltgreSQL: Not running — run `/setup` to configure"

### Step 2: Scan Recent Activity

Use `Glob` to find the 10 most recently modified files in the `output/` directory tree. For each file, read the first line to get the title.

### Step 3: Check Active Campaigns

Scan `output/campaigns/` for directories. For each campaign directory, check for a status or progress file.

### Step 4: Display Status Dashboard

Present the dashboard:

```
============================================================
  10X VIBE MARKETER — STATUS
  [current date and time]
============================================================

  SYSTEM HEALTH
  ------------------------------------------------
  Skills:     [X/4] loaded     [checkmark or X for each]
  Commands:   [X/21] available [checkmark or X for each]
  Resources:  [checkmark] Brand kit found / [X] Brand kit missing
  Output dirs:[checkmark] Ready / [X] Run /setup first
  TLDraw SDK: [checkmark] Installed (node_modules/) / [X] Not installed (Mermaid fallback)

  RECENT ACTIVITY (last 10 outputs)
  ------------------------------------------------
  [date] [file-type] [title/filename]
  [date] [file-type] [title/filename]
  [date] [file-type] [title/filename]
  ...
  (or "No outputs yet — start with /campaign or describe what you need")

  ACTIVE CAMPAIGNS
  ------------------------------------------------
  [campaign-name] — [phase/status]
  ...
  (or "No active campaigns")

  QUICK ACTIONS
  ------------------------------------------------
  /campaign    Launch a campaign
  /audit       Run an audit
  /content     Create content
  /help-10x    See all commands and capabilities

============================================================
  10X Vibe Marketer — Developed by 10x.in
============================================================
```

### Step 5: Handle Arguments

If the user runs `/status` with an argument:

| Argument | Action |
|----------|--------|
| `health` or `system` | Show only system health section |
| `recent` or `activity` | Show only recent activity |
| `campaigns` | Show only active campaigns |
| `full` or `verbose` | Show expanded status with file sizes and full paths |

### Step 6: Offer Quick Actions

After displaying status, if there are issues (missing skills, no output dirs), suggest:
- `/setup` to fix configuration issues
- `/campaign` to get started with a campaign
- `/help-10x` to see the full command guide

### Examples

- `/status` -- Full status dashboard
- `/status health` -- System health check only
- `/status recent` -- Recent activity only
- `/status campaigns` -- Active campaigns only

---

*Developed by 10x.in*
