# Marketing Intelligence Database Reference

## Connection Details

- **Database**: DoltgreSQL (PostgreSQL-compatible with Git-like version control)
- **Host**: localhost
- **Port**: 5432
- **Database name**: postgres

### Agent Connection (for all agent queries)
- **User**: agent_worker
- **Password**: worker_2024
- **Connection string**: `postgresql://agent_worker:worker_2024@localhost:5432/postgres?sslmode=disable`
- **Permissions**: Full DML on operational tables, read-only on reference tables, no DDL

### Superuser Connection (for schema governance only)
- **User**: postgres
- **Password**: tenx_marketer_2024 (override via DB_PASSWORD env var)
- **Connection string**: `postgresql://postgres:tenx_marketer_2024@localhost:5432/postgres?sslmode=disable`
- **Use only for**: migrations, schema proposals, /schema command

## How to Access

### Method 1: MCP (Preferred)
When the `marketing-db` MCP server is configured, use MCP tools to run SQL queries directly. This is the preferred method — faster and more structured.

### Method 2: Bash Fallback
If MCP is unavailable, use the query helper scripts:
- **Windows**: `powershell -File db/helpers/db-query.ps1 -Query "SQL HERE"`
- **macOS/Linux**: `bash db/helpers/db-query.sh "SQL HERE"`

### Method 3: Direct psql
If psql is available: `PGPASSWORD=tenx_marketer_2024 psql -h localhost -U postgres -c "SQL HERE"`

### Availability Check
Before querying, check if the database is available. If queries fail, fall back to file-based tracking in `output/tracking/`.

## Schema Overview

### Brand Context
| Table | Purpose |
|-------|---------|
| `brand_profiles` | Brand identity — name, tagline, website, industry, target market, mission, vision, UVP |
| `brand_voice` | Voice guidelines — personality traits, tone, writing style, preferred/avoided words |
| `brand_tone_contexts` | Per-context tone adjustments (blog, email, social, reports, ad copy, etc.) |
| `personas` | Audience personas — demographics, psychographics, behavioral data, pain points, goals |

### Asset Libraries
| Table | Purpose |
|-------|---------|
| `marketing_tactics` | 216+ proven marketing tactics with descriptions, tags, effort levels, effectiveness scores |
| `template_categories` | Groupings for design templates (LinkedIn Ads, Ecommerce, SaaS, Pitch Decks, etc.) |
| `design_templates` | 302+ design template links (Canva/Figma) with aspect ratios and use cases |

### Campaign Management
| Table | Purpose |
|-------|---------|
| `campaigns` | Campaign records — name, type, status, goals, channels, budget, KPIs, quality score |
| `campaign_phases` | Phase tracking — per-campaign phases with status, dates, dependencies |
| `campaign_tasks` | Task tracking — assigned agent, model tier, quality score, output file |

### Performance & Tracking
| Table | Purpose |
|-------|---------|
| `activity_log` | All agent activities — action, result, status, learning (append-only) |
| `channel_performance` | Channel-level metrics with verdict (positive/neutral/negative) |
| `content_type_performance` | Content type engagement tracking |
| `strategy_effectiveness` | Strategy-level quality scores and outcomes |
| `learnings` | What works / what doesn't — with confidence levels and recommendations |

### Quality & Reporting
| Table | Purpose |
|-------|---------|
| `content_library` | Metadata for all generated outputs — file path, quality score, status |
| `quality_evaluations` | Quality Judge scores — 6 sub-scores, verdict, revision tracking |
| `weekly_summaries` | Aggregated weekly performance data |

### Platform Research (Migration 002)
| Table | Purpose |
|-------|---------|
| `platform_research_sessions` | Multi-platform research session tracking — query, platforms requested/approved, status, quality score |
| `platform_research_results` | Per-platform results from each agent — platform, agent, raw data, structured findings, trending topics, data points |
| `platform_scraped_assets` | Tracks downloaded website assets — URL, scrape type, local folder, image count, metadata |
| `knowledge_entries` | JSONL knowledge base mirror in DB — type, entry ID, title, tags, usage count, data |

### Platform Research Views
| View | Purpose |
|------|---------|
| `v_research_sessions` | Sessions with campaign names and platform result counts |
| `v_platform_performance` | Platform-level stats — total researches, avg quality, success/fail counts |

### Schema Governance
| Table | Purpose |
|-------|---------|
| `schema_proposals` | Agent-proposed schema changes on Dolt branches — pending user approval |

## Agent Access Matrix

### Department Agents

| Agent | Read Tables | Write Tables |
|-------|-------------|--------------|
| seo-specialist | marketing_tactics, content_library, channel_performance, learnings | activity_log, content_library |
| copywriter | brand_voice, brand_tone_contexts, design_templates, personas | activity_log, content_library |
| content-strategist | all tracking tables, marketing_tactics, personas, brand_voice | activity_log, content_library, content_type_performance |
| social-media-manager | design_templates, brand_voice, channel_performance, personas | activity_log, content_library, channel_performance |
| email-marketer | personas, brand_voice, content_type_performance, design_templates | activity_log, content_library |
| outreach-pr-specialist | marketing_tactics, content_library, channel_performance | activity_log |
| research-analyst | ALL tables (full read access for intelligence) | activity_log, learnings, channel_performance, strategy_effectiveness, platform_research_sessions, platform_research_results |
| strategy-planner | ALL tables | campaigns, campaign_phases, campaign_tasks, activity_log, learnings |
| paid-ads-specialist | design_templates, marketing_tactics, channel_performance | activity_log, channel_performance |
| brand-creative-director | brand_profiles, brand_voice, brand_tone_contexts, personas | brand_profiles, brand_voice, brand_tone_contexts, personas, activity_log |
| funnel-cro-specialist | marketing_tactics, channel_performance, content_type_performance | activity_log, learnings |
| community-manager | brand_voice, personas, channel_performance | activity_log, channel_performance |
| quality-judge | content_library, campaign_tasks, quality_evaluations | quality_evaluations, content_library (quality_score update) |

### Platform Research Agents (13)

| Agent | Read Tables | Write Tables |
|-------|-------------|--------------|
| platform-* (all 13) | platform_research_sessions (own session), knowledge_entries | platform_research_results, platform_scraped_assets, activity_log |

**Note:** Platform agents only write to DB when PERSISTENCE MODE is "full". In "file-only" mode, they write to files + JSONL knowledge base only.

## Common Query Patterns

### Pre-Task Intelligence (ALL agents — run before starting work)
```sql
-- Get full historical context (channels, tactics, learnings)
SELECT * FROM get_agent_context();

-- Get brand context for personalization
SELECT * FROM get_brand_context(1);  -- brand_id
```

### Marketing Tactics Lookup
```sql
-- Get tactics by tags
SELECT * FROM get_tactics_by_tags('["ads", "seo"]');

-- Get top tactics by effectiveness
SELECT * FROM v_tactic_effectiveness LIMIT 10;

-- Search tactics by type
SELECT * FROM marketing_tactics WHERE tactic_type = 'Conversion' AND effort_level = 'Low';

-- Mark a tactic as used
SELECT update_tactic_usage(42);  -- tactic_id
```

### Design Template Lookup
```sql
-- Get templates for a use case
SELECT * FROM get_templates_for_use_case('social_post');

-- Get templates by category
SELECT dt.* FROM design_templates dt
JOIN template_categories tc ON dt.category_id = tc.id
WHERE tc.category_slug = 'linkedin-ads';

-- Get templates by aspect ratio
SELECT * FROM design_templates WHERE aspect_ratio = '9:16' AND status = 'active';

-- Mark a template as used
SELECT update_template_usage(15);  -- template_id
```

### Activity Logging (ALL agents — run after completing work)
```sql
-- Log activity (returns new log ID)
SELECT log_activity(
    'agent-name',           -- your agent name
    'Completed SEO audit',  -- action
    'Full technical SEO audit for example.com',  -- task description
    '15 critical issues found, report saved',    -- result
    'success',              -- status: success/partial/failed
    'Title tags over 60 chars reduce CTR by 20%', -- learning (optional)
    1,                      -- campaign_id (optional, NULL if standalone)
    '{"issues_found": 15, "pages_audited": 50}'::jsonb,  -- metrics
    '["output/reports/seo-audits/2026-02-06-audit.md"]'::jsonb  -- output files
);
```

### Learnings
```sql
-- Record a new learning
SELECT record_learning(
    'works',                -- type: 'works' or 'doesnt_work'
    'Short subject lines',  -- title
    'Subject lines under 40 chars', -- strategy/tactic
    'Keep email subjects under 40 characters for 23% higher open rate', -- recommendation
    'high',                 -- confidence: high/medium/low
    'Email campaign for SaaS product launch', -- context
    'A/B test: 40-char vs 60-char, 23% lift', -- evidence
    '["email", "subject_lines"]'::jsonb,       -- tags
    1,                      -- campaign_id (optional)
    'email-marketer'        -- agent name
);

-- Read proven tactics
SELECT * FROM v_proven_tactics;

-- Read failed approaches
SELECT * FROM v_failed_approaches;
```

### Campaign Management (strategy-planner)
```sql
-- Create a new campaign
INSERT INTO campaigns (brand_id, campaign_name, campaign_type, goal, channels, start_date)
VALUES (1, 'Q1 Product Launch', 'full_launch', 'Generate 500 leads', '["email","social","ads"]'::jsonb, '2026-03-01')
RETURNING id;

-- Create campaign phases
INSERT INTO campaign_phases (campaign_id, phase_number, phase_name, status)
VALUES (1, 1, 'Research & Discovery', 'pending');

-- Create campaign tasks
INSERT INTO campaign_tasks (campaign_id, phase_id, task_name, assigned_agent, model_tier)
VALUES (1, 1, 'Competitor analysis', 'research-analyst', 'opus');

-- Update campaign progress
UPDATE campaigns SET current_phase = 2, updated_at = CURRENT_TIMESTAMP WHERE id = 1;

-- View active campaigns
SELECT * FROM v_active_campaigns;
```

### Quality Evaluation (quality-judge)
```sql
-- Record evaluation
INSERT INTO quality_evaluations (
    content_id, campaign_task_id, overall_score,
    accuracy_score, completeness_score, actionability_score,
    relevance_score, quality_score, tenx_factor_score,
    verdict, strengths, issues_found, recommendation
) VALUES (
    1, 1, 82.5,
    22.0, 17.5, 18.0, 13.0, 7.0, 5.0,
    'approved',
    '["Thorough research", "Actionable recommendations"]'::jsonb,
    '["Missing local SEO section"]'::jsonb,
    'Strong audit. Add local SEO section for completeness.'
);

-- Update content quality score
UPDATE content_library SET quality_score = 82.5, status = 'approved' WHERE id = 1;
```

### Brand Context (brand-creative-director)
```sql
-- Create brand profile
INSERT INTO brand_profiles (brand_name, tagline, website_url, industry, target_market)
VALUES ('Acme Corp', 'Better solutions, faster', 'https://acme.com', 'SaaS', 'SMB owners')
RETURNING id;

-- Set brand voice
INSERT INTO brand_voice (brand_id, personality_traits, default_tone, preferred_words, words_to_avoid)
VALUES (1,
    '[{"trait":"Confident","description":"Assertive but not aggressive"}]'::jsonb,
    'Professional, warm, data-driven',
    '[{"use":"Strategy","instead_of":"Plan"},{"use":"Optimize","instead_of":"Fix"}]'::jsonb,
    '[{"word":"Synergy","reason":"Overused"},{"word":"Disrupt","reason":"Cliche"}]'::jsonb
);

-- Add tone contexts
INSERT INTO brand_tone_contexts (brand_voice_id, context_name, tone_description)
VALUES
    (1, 'blog_posts', 'Conversational and educational. Use data to support claims.'),
    (1, 'email', 'Direct and action-oriented. Short paragraphs.'),
    (1, 'social_media', 'Casual and engaging. Use questions to drive interaction.'),
    (1, 'ad_copy', 'Punchy and benefit-focused. Lead with the value proposition.');
```

### Persona Management
```sql
-- Create persona
INSERT INTO personas (brand_id, persona_name, persona_type, demographics, psychographics, pain_points, goals)
VALUES (1, 'Marketing Mary', 'customer',
    '{"age_range":"30-45","role":"Marketing Manager","company_size":"50-200"}'::jsonb,
    '{"values":["efficiency","ROI"],"lifestyle":"Busy, data-driven"}'::jsonb,
    '["Not enough time for content","Difficulty proving ROI","Too many tools"]'::jsonb,
    '["Automate marketing tasks","Show clear ROI to leadership","Consolidate tool stack"]'::jsonb
);
```

## Dolt Version Control Commands

DoltgreSQL supports Git-like version control via SQL functions:

### Branching
```sql
-- Create a new branch
SELECT DOLT_BRANCH('feature/new-persona');

-- Switch to branch
CALL DOLT_CHECKOUT('feature/new-persona');

-- List branches (check Dolt docs for exact syntax)
-- SELECT * FROM dolt_branches;
```

### Committing
```sql
-- Stage all changes
SELECT DOLT_ADD('-A');

-- Commit with message
SELECT DOLT_COMMIT('-m', 'Added new B2B persona for enterprise segment');
```

### Merging
```sql
-- Switch to main
CALL DOLT_CHECKOUT('main');

-- Merge feature branch
SELECT DOLT_MERGE('feature/new-persona');
```

### Viewing History
```sql
-- View commit log
SELECT * FROM DOLT_LOG LIMIT 10;

-- View uncommitted changes
SELECT * FROM DOLT_STATUS;

-- View table diff
SELECT * FROM DOLT_DIFF('marketing_tactics');
```

## Schema Governance Protocol

When an agent needs to modify the schema (new table, new column, etc.):

1. **NEVER modify schema on the main branch directly**
2. Create a Dolt branch: `SELECT DOLT_BRANCH('schema/{agent}-{description}');`
3. Switch to branch: `CALL DOLT_CHECKOUT('schema/{agent}-{description}');`
4. Execute DDL changes (ALTER TABLE, CREATE TABLE, etc.)
5. Stage and commit: `SELECT DOLT_ADD('-A'); SELECT DOLT_COMMIT('-m', '...');`
6. Switch back to main: `CALL DOLT_CHECKOUT('main');`
7. Record the proposal:
```sql
INSERT INTO schema_proposals (branch_name, proposed_by, description, ddl_statements, reason)
VALUES ('schema/research-analyst-add-sentiment', 'research-analyst',
    'Add sentiment_score column to channel_performance',
    'ALTER TABLE channel_performance ADD COLUMN sentiment_score NUMERIC(4,2);',
    'Need to track sentiment alongside performance metrics for social channels');
```
8. Report to orchestrator that a schema proposal is pending review

The user reviews proposals via the `/schema` slash command and approves or rejects.

## Data Priority (for all agents) — KB-First

1. **Knowledge Base** (KB-first) — JSONL files in `knowledge/` + DB `knowledge_entries` table. Check here BEFORE fetching from web. Run: `python scripts/research/knowledge_base.py check --query "TOPIC"`. If fresh data (< 7 days) → use it.
2. **Database reference tables** (dynamic data) — campaigns, tracking, tactics, templates, brand, personas
3. **Local files** (static data) — frameworks, domain guides, agent configs, output templates
4. **Web research** (only if KB miss) — WebSearch, WebFetch for fresh data. After fetching, save findings back to KB for future reuse.
5. **Other MCP servers** — additional integrations from .mcp.json

If the database is unavailable, fall back to file-based tracking in `output/tracking/`.

## Schema Safety Rules

### Agent Worker Role

Agents MUST use the `agent_worker` role for all operational database queries. The `postgres` superuser is reserved for schema governance (migrations, approvals) only.

- **Agent connection**: `postgresql://agent_worker:worker_2024@localhost:5432/postgres?sslmode=disable`
- **Superuser connection**: `postgresql://postgres:tenx_marketer_2024@localhost:5432/postgres?sslmode=disable` (governance only)

### What agent_worker CAN Do
- SELECT, INSERT, UPDATE, DELETE on operational tables (activity_log, campaigns, campaign_phases, campaign_tasks, channel_performance, content_type_performance, strategy_effectiveness, learnings, content_library, quality_evaluations, weekly_summaries, platform_research_sessions, platform_research_results, platform_scraped_assets, knowledge_entries, schema_proposals)
- SELECT on reference tables (brand_profiles, brand_voice, brand_tone_contexts, personas, marketing_tactics, template_categories, design_templates)
- Use all views and stored functions

### What agent_worker CANNOT Do
- CREATE TABLE, ALTER TABLE, DROP TABLE (no DDL on main branch)
- Modify schema directly — must use Schema Governance Protocol (Dolt branching + schema_proposals)
- Access system catalogs for DDL operations

### Migration Reference
- Schema safety role created in: `db/migrations/003-gap-fixes.sql`
- Apply with: `docker exec -i 10x-marketer-db psql -U postgres < db/migrations/003-gap-fixes.sql`
