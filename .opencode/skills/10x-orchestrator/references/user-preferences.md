# User Preferences Reference

The user's preferences are stored in `user-preferences.json` (project root). This file is created by the `/setup` wizard and drives how the entire plugin behaves.

## How to Read Preferences

Before starting any task, read the preferences file:
```
Read file: user-preferences.json
```

## Preference Fields

### `wizard_completed` (boolean)
- `true` — User has completed the setup wizard, preferences are set
- `false` — Wizard not completed, use sensible defaults and offer to run `/setup`

### `business.type` (string)
User's business type. Affects agent tone, examples, and strategy recommendations.
- `"saas"` — Software as a Service
- `"ecommerce"` — E-commerce / Online Store
- `"agency"` — Marketing Agency / Freelancer
- `"local_business"` — Local / Brick-and-Mortar Business
- `"creator"` — Content Creator / Personal Brand
- `"startup"` — Early-Stage Startup
- `"enterprise"` — Large Enterprise / Corporate
- `null` — Not set, use generic examples

### `database.provider` (string)
Which database the user chose. Determines data access method.
- `"doltgresql_docker"` — DoltgreSQL via Docker (full features)
- `"doltgresql_binary"` — DoltgreSQL via local binary
- `"supabase"` — Supabase PostgreSQL (cloud)
- `"file_only"` — No database, file-based tracking only
- `"later"` — User deferred, treat as file_only until changed
- `null` — Not set, default to file_only

### `database.auto_import_tactics` (boolean)
Whether to auto-import the 216 marketing tactics from Scrapbook on first DB setup.

### `database.auto_import_templates` (boolean)
Whether to auto-import the 302 design templates from Canva/Figma on first DB setup.

### `marketing_focus` (array of strings)
User's priority marketing areas. Agents in these areas get opus model for higher quality. Others get sonnet.
- `"seo"`, `"content"`, `"social"`, `"email"`, `"ads"`, `"branding"`, `"funnel_cro"`, `"research"`, `"outreach"`, `"community"`
- Empty array = all areas equally weighted

### `campaign_style` (string)
User's primary campaign approach. Affects default campaign template suggestions.
- `"product_launch"` — Focus on launches and go-to-market
- `"content_marketing"` — Focus on content-driven growth
- `"lead_generation"` — Focus on leads and pipeline
- `"brand_awareness"` — Focus on brand building
- `"ecommerce_sales"` — Focus on direct sales and revenue
- `"community_growth"` — Focus on community building
- `null` — No preference, suggest based on context

### `visuals.tool` (string)
Visual report generation preference.
- `"tldraw"` — TLDraw SDK canvas (richest output)
- `"mermaid"` — Mermaid diagrams (lighter, text-based)
- `"both"` — Use TLDraw for strategy maps, Mermaid for flowcharts
- `"text_only"` — No visual generation, markdown tables only
- `null` — Default to TLDraw if installed, Mermaid fallback

### `tracking.level` (string)
How detailed activity tracking should be.
- `"full"` — Track everything: activities, learnings, performance, weekly summaries
- `"minimal"` — Track activities only, skip performance and learnings
- `"off"` — No tracking (not recommended)
- `null` — Default to full

### `agent_teams.enabled` (boolean)
Whether experimental Agent Teams mode is enabled (Mac/Linux only, requires tmux).

## How Agents Should Use Preferences

### Model Selection
If `marketing_focus` contains the agent's domain, use opus model for that agent. Otherwise, use the default model from the agent registry.

### Database Access
Check `database.provider`:
- If `"doltgresql_docker"` or `"doltgresql_binary"` → Use MCP `marketing-db` or Bash fallback
- If `"supabase"` → Use MCP `supabase`
- If `"file_only"` or `"later"` or `null` → Use file-based tracking only

### Content Style
Use `business.type` to tailor:
- B2B tone for `"saas"`, `"enterprise"`, `"agency"`
- B2C tone for `"ecommerce"`, `"local_business"`, `"creator"`
- Startup-friendly for `"startup"` (lean, scrappy, growth-focused)

### Campaign Suggestions
Use `campaign_style` to recommend appropriate campaign templates when user asks for campaigns.

### Visual Output
Check `visuals.tool` before generating any visual deliverable:
- Skip visual generation entirely if `"text_only"`
- Use appropriate tool based on preference

### Tracking Behavior
Check `tracking.level`:
- `"off"` → Skip all tracking writes
- `"minimal"` → Only log to activity_log, skip performance/learnings
- `"full"` → Full tracking with all tables and files
