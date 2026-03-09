<!-- AUTO-GENERATED from .claude/ — DO NOT EDIT DIRECTLY. Run: npm run sync:opencode -->

---
description: "Review agent schema change proposals"
---

# /schema — Schema Governance

Review and manage database schema proposals from agents. Agents propose schema changes on Dolt branches; you approve or reject before merging to main.

## Instructions

When the user runs `/schema`:

### Step 1: Check for Pending Proposals

Query the schema_proposals table:
```sql
SELECT id, branch_name, proposed_by, description, reason, created_at
FROM schema_proposals
WHERE status = 'pending'
ORDER BY created_at DESC;
```

### Step 2: Display Proposals

If proposals exist, show each with:
- **ID**: Proposal number
- **Branch**: Dolt branch name
- **Agent**: Which agent proposed it
- **Description**: What the change does
- **DDL**: The actual SQL statements
- **Reason**: Why it's needed
- **Created**: When it was proposed

### Step 3: User Action

For each pending proposal, present options via AskUserQuestion:
1. **Approve & Merge** — Merge the branch to main, apply the schema change
2. **Reject** — Reject the proposal, delete the branch
3. **View Diff** — Show the exact changes on the branch before deciding
4. **Skip** — Leave pending for later review

### Execution

#### Approve & Merge
```sql
-- Switch to main and merge the branch
CALL DOLT_CHECKOUT('main');
SELECT DOLT_MERGE('{branch_name}');
-- Update proposal status
UPDATE schema_proposals SET status = 'approved', reviewed_at = CURRENT_TIMESTAMP, reviewed_by = 'user' WHERE id = {proposal_id};
-- Commit the merge
SELECT DOLT_ADD('-A');
SELECT DOLT_COMMIT('-m', 'Approved schema proposal: {description}');
```

#### Reject
```sql
-- Delete the branch
SELECT DOLT_BRANCH('-d', '{branch_name}');
-- Update proposal status
UPDATE schema_proposals SET status = 'rejected', reviewed_at = CURRENT_TIMESTAMP, reviewed_by = 'user' WHERE id = {proposal_id};
```

#### View Diff
```sql
-- Show what changed on the branch
CALL DOLT_CHECKOUT('{branch_name}');
SELECT * FROM DOLT_STATUS;
CALL DOLT_CHECKOUT('main');
```

### No Proposals
If no pending proposals exist, show:
- "No pending schema proposals. Agents will create proposals when they need schema changes."
- Show recent approved/rejected proposals for reference:
```sql
SELECT id, branch_name, proposed_by, description, status, reviewed_at
FROM schema_proposals
WHERE status IN ('approved', 'rejected')
ORDER BY reviewed_at DESC
LIMIT 10;
```

### Database Access
- **MCP (preferred)**: Use `marketing-db` MCP tool
- **Bash fallback**: Use `db/helpers/db-query.ps1` or `db-query.sh`
- **Reference**: `.claude/skills/10x-orchestrator/references/database.md`
