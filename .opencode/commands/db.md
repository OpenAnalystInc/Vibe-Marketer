<!-- AUTO-GENERATED from .claude/ — DO NOT EDIT DIRECTLY. Run: npm run sync:opencode -->

---
description: "Database operations, queries, and management"
---

# /db — Database Operations

Manage the DoltgreSQL marketing intelligence database. Query data, view status, import assets, and manage version history.

## Instructions

When the user runs `/db`, present options via AskUserQuestion:

### Options Menu
1. **Query data** — Run a read query against the marketing database
2. **Database status** — Check connection, table counts, and recent activity
3. **Import data** — Import marketing tactics or design templates from Excel files
4. **Version history** — View Dolt commit log and branch status
5. **Branch management** — View, create, or merge Dolt branches
6. **Schema proposals** — Review pending schema change proposals from agents (same as /schema)

### Execution

#### Query Data
1. Ask user what they want to query (multiple-choice): campaigns, tactics, templates, brand, personas, activity, learnings, performance
2. Run the appropriate SQL query via MCP (`marketing-db`) or Bash fallback (`db/helpers/db-query.ps1` / `db-query.sh`)
3. Format and display results

#### Database Status
Run these queries and present a dashboard:
```sql
SELECT COUNT(*) as count, 'campaigns' as table_name FROM campaigns
UNION ALL SELECT COUNT(*), 'marketing_tactics' FROM marketing_tactics
UNION ALL SELECT COUNT(*), 'design_templates' FROM design_templates
UNION ALL SELECT COUNT(*), 'brand_profiles' FROM brand_profiles
UNION ALL SELECT COUNT(*), 'personas' FROM personas
UNION ALL SELECT COUNT(*), 'activity_log' FROM activity_log
UNION ALL SELECT COUNT(*), 'learnings' FROM learnings
UNION ALL SELECT COUNT(*), 'content_library' FROM content_library
UNION ALL SELECT COUNT(*), 'quality_evaluations' FROM quality_evaluations;
```

#### Import Data
1. Ask which data source (multiple-choice): Scrapbook tactics, Canva/Figma templates, Custom Excel
2. Run the appropriate Python import script:
   - Tactics: `python db/import/import-scrapbook.py`
   - Templates: `python db/import/import-templates.py`
3. Report results

#### Version History
```sql
SELECT * FROM DOLT_LOG LIMIT 20;
```

#### Branch Management
```sql
-- List branches: check Dolt documentation for exact syntax
SELECT * FROM DOLT_STATUS;
```

### Database Access
- **MCP (preferred)**: Use `marketing-db` MCP tool for SQL queries
- **Bash fallback**: `powershell -File db/helpers/db-query.ps1 -Query "SQL"` (Windows) or `bash db/helpers/db-query.sh "SQL"` (Unix)
- **Reference**: Read `.claude/skills/10x-orchestrator/references/database.md` for full schema documentation

### Error Handling
If the database is not available:
1. Check if Docker is running: `docker ps --filter "name=10x-marketer-db"`
2. If not running, suggest: "Run `/setup` to configure the database"
3. If connection fails, suggest checking `docker compose logs`
