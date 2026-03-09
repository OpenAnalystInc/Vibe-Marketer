-- ============================================================
-- 10X Vibe Marketer - Marketing Intelligence Database Schema
-- DoltgreSQL (PostgreSQL-compatible with Git-like versioning)
-- Version: 1.0.0
-- Developed by 10x.in
-- ============================================================

-- ============================================================
-- 1. BRAND CONTEXT
-- ============================================================

CREATE TABLE IF NOT EXISTS brand_profiles (
    id              SERIAL PRIMARY KEY,
    brand_name      VARCHAR(255) NOT NULL,
    tagline         TEXT,
    website_url     VARCHAR(512),
    industry        VARCHAR(255),
    target_market   VARCHAR(255),
    brand_stage     VARCHAR(50) DEFAULT 'active',
    mission         TEXT,
    vision          TEXT,
    unique_value_prop TEXT,
    competitors     JSONB DEFAULT '[]',
    created_at      TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at      TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS brand_voice (
    id                  SERIAL PRIMARY KEY,
    brand_id            INT NOT NULL REFERENCES brand_profiles(id) ON DELETE CASCADE,
    personality_traits  JSONB NOT NULL DEFAULT '[]',
    default_tone        TEXT,
    writing_style       JSONB DEFAULT '{}',
    preferred_words     JSONB DEFAULT '[]',
    words_to_avoid      JSONB DEFAULT '[]',
    voice_checklist     JSONB DEFAULT '[]',
    formatting_rules    JSONB DEFAULT '{}',
    created_at          TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at          TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS brand_tone_contexts (
    id              SERIAL PRIMARY KEY,
    brand_voice_id  INT NOT NULL REFERENCES brand_voice(id) ON DELETE CASCADE,
    context_name    VARCHAR(100) NOT NULL,
    tone_description TEXT NOT NULL,
    examples        JSONB DEFAULT '[]',
    created_at      TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ============================================================
-- 2. AUDIENCE & PERSONAS
-- ============================================================

CREATE TABLE IF NOT EXISTS personas (
    id                  SERIAL PRIMARY KEY,
    brand_id            INT NOT NULL REFERENCES brand_profiles(id) ON DELETE CASCADE,
    persona_name        VARCHAR(255) NOT NULL,
    persona_type        VARCHAR(50) DEFAULT 'customer',
    demographics        JSONB DEFAULT '{}',
    psychographics      JSONB DEFAULT '{}',
    behavioral          JSONB DEFAULT '{}',
    pain_points         JSONB DEFAULT '[]',
    goals               JSONB DEFAULT '[]',
    decision_triggers   JSONB DEFAULT '[]',
    objections          JSONB DEFAULT '[]',
    preferred_channels  JSONB DEFAULT '[]',
    content_preferences JSONB DEFAULT '[]',
    messaging_angle     TEXT,
    status              VARCHAR(20) DEFAULT 'active',
    created_at          TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at          TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ============================================================
-- 3. MARKETING TACTICS LIBRARY
-- ============================================================

CREATE TABLE IF NOT EXISTS marketing_tactics (
    id                  SERIAL PRIMARY KEY,
    tactic_name         VARCHAR(500) NOT NULL,
    description         TEXT,
    hypothesis          TEXT,
    image_urls          JSONB DEFAULT '[]',
    tactic_type         VARCHAR(50),
    page_type           VARCHAR(255),
    tags                JSONB DEFAULT '[]',
    effort_level        VARCHAR(20),
    dev_needed          BOOLEAN DEFAULT FALSE,
    source              VARCHAR(100) DEFAULT 'scrapbook',
    status              VARCHAR(20) DEFAULT 'active',
    effectiveness_score NUMERIC(3,1),
    times_used          INT DEFAULT 0,
    last_used_at        TIMESTAMP,
    created_at          TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at          TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX IF NOT EXISTS idx_tactics_type ON marketing_tactics(tactic_type);
CREATE INDEX IF NOT EXISTS idx_tactics_effort ON marketing_tactics(effort_level);
CREATE INDEX IF NOT EXISTS idx_tactics_tags ON marketing_tactics USING GIN(tags);
CREATE INDEX IF NOT EXISTS idx_tactics_status ON marketing_tactics(status);

-- ============================================================
-- 4. DESIGN TEMPLATE LIBRARY
-- ============================================================

CREATE TABLE IF NOT EXISTS template_categories (
    id              SERIAL PRIMARY KEY,
    category_name   VARCHAR(255) NOT NULL,
    category_slug   VARCHAR(255),
    parent_id       INT REFERENCES template_categories(id),
    source_platform VARCHAR(50),
    description     TEXT,
    sort_order      INT DEFAULT 0,
    created_at      TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS design_templates (
    id              SERIAL PRIMARY KEY,
    category_id     INT REFERENCES template_categories(id),
    title           VARCHAR(500),
    auto_title      VARCHAR(500),
    source_platform VARCHAR(50) NOT NULL,
    source_url      VARCHAR(1024) NOT NULL,
    aspect_ratio    VARCHAR(20),
    template_type   VARCHAR(100),
    tags            JSONB DEFAULT '[]',
    use_cases       JSONB DEFAULT '[]',
    times_used      INT DEFAULT 0,
    last_used_at    TIMESTAMP,
    status          VARCHAR(20) DEFAULT 'active',
    created_at      TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at      TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX IF NOT EXISTS idx_templates_category ON design_templates(category_id);
CREATE INDEX IF NOT EXISTS idx_templates_platform ON design_templates(source_platform);
CREATE INDEX IF NOT EXISTS idx_templates_aspect ON design_templates(aspect_ratio);
CREATE INDEX IF NOT EXISTS idx_templates_type ON design_templates(template_type);
CREATE INDEX IF NOT EXISTS idx_templates_tags ON design_templates USING GIN(tags);

-- ============================================================
-- 5. CAMPAIGN MANAGEMENT
-- ============================================================

CREATE TABLE IF NOT EXISTS campaigns (
    id              SERIAL PRIMARY KEY,
    brand_id        INT REFERENCES brand_profiles(id),
    campaign_name   VARCHAR(255) NOT NULL,
    description     TEXT,
    campaign_type   VARCHAR(100),
    status          VARCHAR(50) DEFAULT 'planning',
    goal            TEXT,
    target_audience TEXT,
    channels        JSONB DEFAULT '[]',
    budget          JSONB DEFAULT '{}',
    kpis            JSONB DEFAULT '[]',
    start_date      DATE,
    end_date        DATE,
    total_phases    INT DEFAULT 0,
    current_phase   INT DEFAULT 0,
    quality_score   NUMERIC(5,2),
    created_at      TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at      TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX IF NOT EXISTS idx_campaigns_status ON campaigns(status);
CREATE INDEX IF NOT EXISTS idx_campaigns_type ON campaigns(campaign_type);
CREATE INDEX IF NOT EXISTS idx_campaigns_brand ON campaigns(brand_id);

CREATE TABLE IF NOT EXISTS campaign_phases (
    id              SERIAL PRIMARY KEY,
    campaign_id     INT NOT NULL REFERENCES campaigns(id) ON DELETE CASCADE,
    phase_number    INT NOT NULL,
    phase_name      VARCHAR(255) NOT NULL,
    description     TEXT,
    status          VARCHAR(50) DEFAULT 'pending',
    planned_start   DATE,
    actual_start    DATE,
    planned_end     DATE,
    actual_end      DATE,
    dependencies    JSONB DEFAULT '[]',
    created_at      TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at      TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(campaign_id, phase_number)
);

CREATE TABLE IF NOT EXISTS campaign_tasks (
    id              SERIAL PRIMARY KEY,
    campaign_id     INT NOT NULL REFERENCES campaigns(id) ON DELETE CASCADE,
    phase_id        INT REFERENCES campaign_phases(id) ON DELETE SET NULL,
    task_name       VARCHAR(500) NOT NULL,
    description     TEXT,
    assigned_agent  VARCHAR(100),
    model_tier      VARCHAR(20) DEFAULT 'sonnet',
    status          VARCHAR(50) DEFAULT 'pending',
    priority        INT DEFAULT 5,
    output_file     VARCHAR(1024),
    quality_score   NUMERIC(5,2),
    revision_count  INT DEFAULT 0,
    started_at      TIMESTAMP,
    completed_at    TIMESTAMP,
    created_at      TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at      TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX IF NOT EXISTS idx_tasks_campaign ON campaign_tasks(campaign_id);
CREATE INDEX IF NOT EXISTS idx_tasks_agent ON campaign_tasks(assigned_agent);
CREATE INDEX IF NOT EXISTS idx_tasks_status ON campaign_tasks(status);

-- ============================================================
-- 6. ACTIVITY TRACKING & PERFORMANCE
-- ============================================================

CREATE TABLE IF NOT EXISTS activity_log (
    id              SERIAL PRIMARY KEY,
    activity_date   DATE NOT NULL DEFAULT CURRENT_DATE,
    agent_name      VARCHAR(100) NOT NULL,
    action          VARCHAR(500) NOT NULL,
    task_description TEXT,
    result          TEXT,
    metrics         JSONB DEFAULT '{}',
    status          VARCHAR(20) NOT NULL DEFAULT 'success',
    learning        TEXT,
    output_files    JSONB DEFAULT '[]',
    campaign_id     INT REFERENCES campaigns(id) ON DELETE SET NULL,
    created_at      TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX IF NOT EXISTS idx_activity_date ON activity_log(activity_date);
CREATE INDEX IF NOT EXISTS idx_activity_agent ON activity_log(agent_name);
CREATE INDEX IF NOT EXISTS idx_activity_status ON activity_log(status);
CREATE INDEX IF NOT EXISTS idx_activity_campaign ON activity_log(campaign_id);

CREATE TABLE IF NOT EXISTS channel_performance (
    id              SERIAL PRIMARY KEY,
    recorded_date   DATE NOT NULL DEFAULT CURRENT_DATE,
    channel_name    VARCHAR(100) NOT NULL,
    campaign_id     INT REFERENCES campaigns(id) ON DELETE SET NULL,
    campaign_name   VARCHAR(255),
    metric_name     VARCHAR(255) NOT NULL,
    metric_value    NUMERIC(15,4),
    metric_unit     VARCHAR(50),
    verdict         VARCHAR(20) NOT NULL DEFAULT 'neutral',
    notes           TEXT,
    created_at      TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX IF NOT EXISTS idx_channel_perf_date ON channel_performance(recorded_date);
CREATE INDEX IF NOT EXISTS idx_channel_perf_channel ON channel_performance(channel_name);
CREATE INDEX IF NOT EXISTS idx_channel_perf_verdict ON channel_performance(verdict);

CREATE TABLE IF NOT EXISTS content_type_performance (
    id              SERIAL PRIMARY KEY,
    recorded_date   DATE NOT NULL DEFAULT CURRENT_DATE,
    content_type    VARCHAR(100) NOT NULL,
    topic           VARCHAR(500),
    platform        VARCHAR(100),
    engagement_value VARCHAR(100),
    verdict         VARCHAR(20) NOT NULL DEFAULT 'medium',
    notes           TEXT,
    campaign_id     INT REFERENCES campaigns(id) ON DELETE SET NULL,
    created_at      TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX IF NOT EXISTS idx_content_perf_type ON content_type_performance(content_type);
CREATE INDEX IF NOT EXISTS idx_content_perf_verdict ON content_type_performance(verdict);

CREATE TABLE IF NOT EXISTS strategy_effectiveness (
    id              SERIAL PRIMARY KEY,
    recorded_date   DATE NOT NULL DEFAULT CURRENT_DATE,
    strategy_name   VARCHAR(500) NOT NULL,
    campaign_id     INT REFERENCES campaigns(id) ON DELETE SET NULL,
    campaign_name   VARCHAR(255),
    quality_score   NUMERIC(4,1) NOT NULL,
    outcome         VARCHAR(20) NOT NULL DEFAULT 'partial',
    notes           TEXT,
    created_at      TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ============================================================
-- 7. LEARNINGS SYSTEM
-- ============================================================

CREATE TABLE IF NOT EXISTS learnings (
    id              SERIAL PRIMARY KEY,
    learning_date   DATE NOT NULL DEFAULT CURRENT_DATE,
    learning_type   VARCHAR(20) NOT NULL,
    title           VARCHAR(500) NOT NULL,
    strategy_tactic TEXT NOT NULL,
    context         TEXT,
    evidence        TEXT,
    recommendation  TEXT NOT NULL,
    confidence      VARCHAR(20) NOT NULL DEFAULT 'medium',
    tags            JSONB DEFAULT '[]',
    campaign_id     INT REFERENCES campaigns(id) ON DELETE SET NULL,
    agent_name      VARCHAR(100),
    created_at      TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX IF NOT EXISTS idx_learnings_type ON learnings(learning_type);
CREATE INDEX IF NOT EXISTS idx_learnings_confidence ON learnings(confidence);
CREATE INDEX IF NOT EXISTS idx_learnings_tags ON learnings USING GIN(tags);

-- ============================================================
-- 8. CONTENT LIBRARY
-- ============================================================

CREATE TABLE IF NOT EXISTS content_library (
    id              SERIAL PRIMARY KEY,
    brand_id        INT REFERENCES brand_profiles(id) ON DELETE SET NULL,
    campaign_id     INT REFERENCES campaigns(id) ON DELETE SET NULL,
    title           VARCHAR(500) NOT NULL,
    content_type    VARCHAR(100) NOT NULL,
    file_path       VARCHAR(1024) NOT NULL,
    agent_produced  VARCHAR(100),
    quality_score   NUMERIC(5,2),
    status          VARCHAR(50) DEFAULT 'draft',
    metadata        JSONB DEFAULT '{}',
    created_at      TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at      TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX IF NOT EXISTS idx_content_type ON content_library(content_type);
CREATE INDEX IF NOT EXISTS idx_content_campaign ON content_library(campaign_id);
CREATE INDEX IF NOT EXISTS idx_content_status ON content_library(status);

-- ============================================================
-- 9. QUALITY EVALUATIONS
-- ============================================================

CREATE TABLE IF NOT EXISTS quality_evaluations (
    id                      SERIAL PRIMARY KEY,
    content_id              INT REFERENCES content_library(id) ON DELETE SET NULL,
    campaign_task_id        INT REFERENCES campaign_tasks(id) ON DELETE SET NULL,
    evaluator_agent         VARCHAR(100) DEFAULT 'quality-judge',
    overall_score           NUMERIC(5,2) NOT NULL,
    accuracy_score          NUMERIC(4,2),
    completeness_score      NUMERIC(4,2),
    actionability_score     NUMERIC(4,2),
    relevance_score         NUMERIC(4,2),
    quality_score           NUMERIC(4,2),
    tenx_factor_score       NUMERIC(4,2),
    verdict                 VARCHAR(20) NOT NULL,
    strengths               JSONB DEFAULT '[]',
    issues_found            JSONB DEFAULT '[]',
    required_revisions      JSONB DEFAULT '[]',
    recommendation          TEXT,
    revision_round          INT DEFAULT 1,
    evaluation_file         VARCHAR(1024),
    created_at              TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX IF NOT EXISTS idx_evaluations_verdict ON quality_evaluations(verdict);
CREATE INDEX IF NOT EXISTS idx_evaluations_score ON quality_evaluations(overall_score);

-- ============================================================
-- 10. WEEKLY SUMMARIES
-- ============================================================

CREATE TABLE IF NOT EXISTS weekly_summaries (
    id                      SERIAL PRIMARY KEY,
    week_start              DATE NOT NULL,
    week_end                DATE NOT NULL,
    total_tasks             INT DEFAULT 0,
    success_count           INT DEFAULT 0,
    partial_count           INT DEFAULT 0,
    failed_count            INT DEFAULT 0,
    success_rate            NUMERIC(5,2),
    agents_active           JSONB DEFAULT '[]',
    top_channel             VARCHAR(100),
    top_content_type        VARCHAR(100),
    top_strategy            VARCHAR(255),
    areas_for_improvement   JSONB DEFAULT '[]',
    new_works_learnings     INT DEFAULT 0,
    new_doesnt_learnings    INT DEFAULT 0,
    recommendations         JSONB DEFAULT '[]',
    generated_at            TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(week_start, week_end)
);

-- ============================================================
-- 11. SCHEMA GOVERNANCE
-- ============================================================

CREATE TABLE IF NOT EXISTS schema_proposals (
    id              SERIAL PRIMARY KEY,
    branch_name     VARCHAR(255) NOT NULL,
    proposed_by     VARCHAR(100) NOT NULL,
    description     TEXT NOT NULL,
    ddl_statements  TEXT NOT NULL,
    reason          TEXT NOT NULL,
    status          VARCHAR(20) DEFAULT 'pending',
    reviewed_at     TIMESTAMP,
    reviewed_by     VARCHAR(100),
    merge_commit    VARCHAR(255),
    created_at      TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ============================================================
-- VIEWS
-- ============================================================

CREATE OR REPLACE VIEW v_recent_activity AS
SELECT
    al.id,
    al.activity_date,
    al.agent_name,
    al.action,
    al.status,
    al.learning,
    c.campaign_name
FROM activity_log al
LEFT JOIN campaigns c ON al.campaign_id = c.id
ORDER BY al.created_at DESC
LIMIT 50;

CREATE OR REPLACE VIEW v_top_channels AS
SELECT
    channel_name,
    COUNT(*) FILTER (WHERE verdict = 'positive') AS positive_count,
    COUNT(*) FILTER (WHERE verdict = 'negative') AS negative_count,
    COUNT(*) AS total_entries,
    ROUND(
        COUNT(*) FILTER (WHERE verdict = 'positive')::NUMERIC /
        NULLIF(COUNT(*), 0) * 100, 1
    ) AS positive_rate
FROM channel_performance
GROUP BY channel_name
ORDER BY positive_rate DESC;

CREATE OR REPLACE VIEW v_proven_tactics AS
SELECT
    l.id,
    l.title,
    l.strategy_tactic,
    l.recommendation,
    l.confidence,
    l.learning_date,
    l.tags,
    c.campaign_name
FROM learnings l
LEFT JOIN campaigns c ON l.campaign_id = c.id
WHERE l.learning_type = 'works'
  AND l.confidence IN ('high', 'medium')
ORDER BY
    CASE l.confidence WHEN 'high' THEN 1 WHEN 'medium' THEN 2 ELSE 3 END,
    l.learning_date DESC;

CREATE OR REPLACE VIEW v_failed_approaches AS
SELECT
    l.id,
    l.title,
    l.strategy_tactic,
    l.recommendation,
    l.confidence,
    l.learning_date,
    l.tags,
    c.campaign_name
FROM learnings l
LEFT JOIN campaigns c ON l.campaign_id = c.id
WHERE l.learning_type = 'doesnt_work'
ORDER BY l.learning_date DESC;

CREATE OR REPLACE VIEW v_active_campaigns AS
SELECT
    c.id,
    c.campaign_name,
    c.campaign_type,
    c.status,
    c.current_phase,
    c.total_phases,
    c.quality_score,
    c.start_date,
    c.end_date,
    COUNT(ct.id) FILTER (WHERE ct.status = 'completed') AS completed_tasks,
    COUNT(ct.id) AS total_tasks
FROM campaigns c
LEFT JOIN campaign_tasks ct ON c.id = ct.campaign_id
WHERE c.status IN ('planning', 'active')
GROUP BY c.id, c.campaign_name, c.campaign_type, c.status,
         c.current_phase, c.total_phases, c.quality_score,
         c.start_date, c.end_date
ORDER BY c.updated_at DESC;

CREATE OR REPLACE VIEW v_content_by_quality AS
SELECT
    cl.id,
    cl.title,
    cl.content_type,
    cl.quality_score,
    cl.status,
    cl.agent_produced,
    cl.file_path,
    cam.campaign_name
FROM content_library cl
LEFT JOIN campaigns cam ON cl.campaign_id = cam.id
WHERE cl.quality_score IS NOT NULL
ORDER BY cl.quality_score DESC;

CREATE OR REPLACE VIEW v_tactic_effectiveness AS
SELECT
    mt.id,
    mt.tactic_name,
    mt.tactic_type,
    mt.effort_level,
    mt.dev_needed,
    mt.effectiveness_score,
    mt.times_used,
    mt.tags
FROM marketing_tactics mt
WHERE mt.status = 'active'
ORDER BY mt.effectiveness_score DESC NULLS LAST, mt.times_used DESC;

CREATE OR REPLACE VIEW v_weekly_performance AS
SELECT
    ws.week_start,
    ws.week_end,
    ws.total_tasks,
    ws.success_count,
    ws.success_rate,
    ws.top_channel,
    ws.top_content_type,
    ws.top_strategy,
    ws.recommendations
FROM weekly_summaries ws
ORDER BY ws.week_start DESC
LIMIT 12;

-- ============================================================
-- INITIAL DOLT COMMIT
-- ============================================================
-- Run after schema creation:
-- SELECT DOLT_ADD('-A');
-- SELECT DOLT_COMMIT('-m', 'Initial schema: 15 tables, 8 views — Marketing Intelligence Database v1.0');
