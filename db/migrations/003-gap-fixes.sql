-- Migration 003: Gap Fixes — Schema Safety, Financial Risk, Deduplication
-- 10X Vibe Marketer — Fixes 3 critical architecture gaps:
--   Gap 3: No financial risk scoring → adds financial_risk_level + hypothesis_validated to quality_evaluations
--   Gap 5: Schema safety is trust-based → creates agent_worker role with restricted permissions
--   Gap 6: No data deduplication → adds content_hash to knowledge_entries with unique index
--
-- Safe to run on existing data: all ADD COLUMN use defaults, role creation is idempotent.
-- Run after 001-schema.sql and 002-research-tables.sql.

BEGIN;

-- =============================================================================
-- GAP 5 FIX: Schema Safety — Create restricted agent_worker role
-- =============================================================================
-- Agents should use agent_worker (not postgres superuser) for operational queries.
-- agent_worker can: SELECT/INSERT/UPDATE/DELETE on operational tables
-- agent_worker cannot: CREATE/ALTER/DROP tables, or modify schema on main branch

-- Create the role (idempotent check)
DO $$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_roles WHERE rolname = 'agent_worker') THEN
        CREATE ROLE agent_worker WITH LOGIN PASSWORD 'worker_2024';
    END IF;
END
$$;

-- Grant connect
GRANT CONNECT ON DATABASE postgres TO agent_worker;
GRANT USAGE ON SCHEMA public TO agent_worker;

-- Full DML on operational/tracking tables (agents write here)
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE
    activity_log,
    campaigns,
    campaign_phases,
    campaign_tasks,
    channel_performance,
    content_type_performance,
    strategy_effectiveness,
    learnings,
    content_library,
    quality_evaluations,
    weekly_summaries,
    platform_research_sessions,
    platform_research_results,
    platform_scraped_assets,
    knowledge_entries,
    schema_proposals
TO agent_worker;

-- Read-only on reference tables (agents should not modify seed data)
GRANT SELECT ON TABLE
    brand_profiles,
    brand_voice,
    brand_tone_contexts,
    personas,
    marketing_tactics,
    template_categories,
    design_templates
TO agent_worker;

-- Grant sequence usage (for auto-increment IDs)
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO agent_worker;

-- Grant access to views
GRANT SELECT ON ALL TABLES IN SCHEMA public TO agent_worker;

-- Explicitly REVOKE DDL privileges (no CREATE/ALTER/DROP on main)
REVOKE CREATE ON SCHEMA public FROM agent_worker;

-- =============================================================================
-- GAP 3 FIX: Financial Risk Scoring — Add columns to quality_evaluations
-- =============================================================================

-- Financial risk tier for the evaluated deliverable
ALTER TABLE quality_evaluations
    ADD COLUMN IF NOT EXISTS financial_risk_level VARCHAR(10)
    DEFAULT 'free'
    CHECK (financial_risk_level IN ('free', 'low', 'medium', 'high'));

-- Whether hypothesis validation was performed
ALTER TABLE quality_evaluations
    ADD COLUMN IF NOT EXISTS hypothesis_validated BOOLEAN
    DEFAULT FALSE;

-- Financial risk score (0-10, weight 5%)
ALTER TABLE quality_evaluations
    ADD COLUMN IF NOT EXISTS financial_risk_score NUMERIC(4,2)
    DEFAULT 0;

-- =============================================================================
-- GAP 6 FIX: Data Deduplication — Add content_hash to knowledge_entries
-- =============================================================================

-- SHA-256 hash of entry content for dedup
ALTER TABLE knowledge_entries
    ADD COLUMN IF NOT EXISTS content_hash VARCHAR(64);

-- Unique index prevents duplicate inserts (same content = same hash)
CREATE UNIQUE INDEX IF NOT EXISTS idx_knowledge_entries_content_hash
    ON knowledge_entries(content_hash)
    WHERE content_hash IS NOT NULL;

-- Index for faster hash lookups
CREATE INDEX IF NOT EXISTS idx_knowledge_entries_freshness
    ON knowledge_entries(updated_at DESC)
    WHERE content_hash IS NOT NULL;

COMMIT;

-- =============================================================================
-- USAGE NOTES
-- =============================================================================
--
-- Agent connection string (use instead of postgres superuser):
--   postgresql://agent_worker:worker_2024@localhost:5432/postgres?sslmode=disable
--
-- What agent_worker CAN do:
--   - SELECT/INSERT/UPDATE/DELETE on operational tables
--   - SELECT on reference tables (marketing_tactics, design_templates, etc.)
--   - Use all views and functions
--
-- What agent_worker CANNOT do:
--   - CREATE TABLE, ALTER TABLE, DROP TABLE
--   - Modify schema on main branch
--   - Access pg_catalog system tables for DDL
--
-- Schema changes must go through the governance protocol:
--   1. Agent creates a Dolt branch
--   2. Agent proposes DDL on the branch
--   3. User reviews via /schema command
--   4. User approves → merge to main
--
-- To apply this migration:
--   docker exec -i 10x-marketer-db psql -U postgres < db/migrations/003-gap-fixes.sql
