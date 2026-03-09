-- ============================================================
-- 10X Vibe Marketer — Research Tables Migration
-- Migration: 002-research-tables.sql
-- Adds platform research tracking, scraped assets, and knowledge entries
-- ============================================================

-- Platform research sessions — tracks multi-platform research requests
CREATE TABLE IF NOT EXISTS platform_research_sessions (
    id                      SERIAL PRIMARY KEY,
    campaign_id             INT REFERENCES campaigns(id) ON DELETE SET NULL,
    session_name            VARCHAR(500) NOT NULL,
    research_query          TEXT NOT NULL,
    platforms_requested     JSONB NOT NULL DEFAULT '[]',
    platforms_approved      JSONB NOT NULL DEFAULT '[]',
    status                  VARCHAR(50) DEFAULT 'pending',
    initiated_by            VARCHAR(100) DEFAULT 'orchestrator',
    consolidated_report_path VARCHAR(1024),
    quality_score           NUMERIC(5,2),
    total_data_points       INT DEFAULT 0,
    started_at              TIMESTAMP,
    completed_at            TIMESTAMP,
    created_at              TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at              TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX IF NOT EXISTS idx_research_sessions_status ON platform_research_sessions(status);
CREATE INDEX IF NOT EXISTS idx_research_sessions_campaign ON platform_research_sessions(campaign_id);
CREATE INDEX IF NOT EXISTS idx_research_sessions_created ON platform_research_sessions(created_at DESC);

-- Platform research results — per-platform output from each agent
CREATE TABLE IF NOT EXISTS platform_research_results (
    id                      SERIAL PRIMARY KEY,
    session_id              INT NOT NULL REFERENCES platform_research_sessions(id) ON DELETE CASCADE,
    platform_name           VARCHAR(100) NOT NULL,
    agent_name              VARCHAR(100) NOT NULL,
    browser_tool_used       VARCHAR(50),
    research_type           VARCHAR(100),
    raw_data                JSONB DEFAULT '{}',
    structured_findings     JSONB DEFAULT '{}',
    trending_topics         JSONB DEFAULT '[]',
    key_metrics             JSONB DEFAULT '{}',
    data_points_count       INT DEFAULT 0,
    output_file             VARCHAR(1024),
    quality_score           NUMERIC(5,2),
    scrape_duration_ms      INT,
    error_log               TEXT,
    status                  VARCHAR(50) DEFAULT 'pending',
    created_at              TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at              TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX IF NOT EXISTS idx_research_results_session ON platform_research_results(session_id);
CREATE INDEX IF NOT EXISTS idx_research_results_platform ON platform_research_results(platform_name);
CREATE INDEX IF NOT EXISTS idx_research_results_status ON platform_research_results(status);

-- Platform scraped assets — tracks downloaded website assets
CREATE TABLE IF NOT EXISTS platform_scraped_assets (
    id                      SERIAL PRIMARY KEY,
    research_result_id      INT REFERENCES platform_research_results(id) ON DELETE SET NULL,
    url_scraped             VARCHAR(2048) NOT NULL,
    scrape_type             VARCHAR(50) NOT NULL,
    local_folder            VARCHAR(1024),
    images_count            INT DEFAULT 0,
    total_size_kb           INT DEFAULT 0,
    title                   VARCHAR(500),
    metadata                JSONB DEFAULT '{}',
    scraped_at              TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX IF NOT EXISTS idx_scraped_url ON platform_scraped_assets(url_scraped);
CREATE INDEX IF NOT EXISTS idx_scraped_result ON platform_scraped_assets(research_result_id);

-- Knowledge entries — JSONL knowledge base mirror in DB (optional sync)
CREATE TABLE IF NOT EXISTS knowledge_entries (
    id                      SERIAL PRIMARY KEY,
    kb_type                 VARCHAR(50) NOT NULL,
    entry_id                VARCHAR(100) UNIQUE NOT NULL,
    title                   VARCHAR(500),
    description             TEXT,
    tags                    JSONB DEFAULT '[]',
    usage_count             INT DEFAULT 0,
    last_used               TIMESTAMP,
    data                    JSONB DEFAULT '{}',
    created_at              TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at              TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX IF NOT EXISTS idx_kb_type ON knowledge_entries(kb_type);
CREATE INDEX IF NOT EXISTS idx_kb_tags ON knowledge_entries USING GIN(tags);
CREATE INDEX IF NOT EXISTS idx_kb_entry_id ON knowledge_entries(entry_id);

-- ============================================================
-- Views
-- ============================================================

-- Research sessions overview with platform result counts
CREATE OR REPLACE VIEW v_research_sessions AS
SELECT
    prs.id,
    prs.session_name,
    prs.research_query,
    prs.platforms_approved,
    prs.status,
    prs.quality_score,
    prs.total_data_points,
    prs.started_at,
    prs.completed_at,
    c.campaign_name,
    COUNT(prr.id) AS platform_results_count,
    COUNT(prr.id) FILTER (WHERE prr.status = 'completed') AS completed_platforms
FROM platform_research_sessions prs
LEFT JOIN campaigns c ON prs.campaign_id = c.id
LEFT JOIN platform_research_results prr ON prs.id = prr.session_id
GROUP BY prs.id, prs.session_name, prs.research_query, prs.platforms_approved,
         prs.status, prs.quality_score, prs.total_data_points, prs.started_at,
         prs.completed_at, c.campaign_name
ORDER BY prs.created_at DESC;

-- Platform performance stats — which platforms produce the best results
CREATE OR REPLACE VIEW v_platform_performance AS
SELECT
    platform_name,
    COUNT(*) AS total_researches,
    AVG(quality_score) AS avg_quality_score,
    AVG(data_points_count) AS avg_data_points,
    AVG(scrape_duration_ms) AS avg_duration_ms,
    COUNT(*) FILTER (WHERE status = 'completed') AS successful,
    COUNT(*) FILTER (WHERE status = 'failed') AS failed
FROM platform_research_results
GROUP BY platform_name
ORDER BY total_researches DESC;

-- ============================================================
-- End of migration 002
-- ============================================================
