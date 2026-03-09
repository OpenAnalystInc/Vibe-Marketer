-- ============================================================
-- 10X Vibe Marketer - Database Helper Functions & Procedures
-- DoltgreSQL (PostgreSQL-compatible)
-- Developed by 10x.in
-- ============================================================

-- ============================================================
-- FUNCTION: get_agent_context
-- Returns historical intelligence for agent prompt injection.
-- Called by orchestrator BEFORE spawning any agent.
-- ============================================================

CREATE OR REPLACE FUNCTION get_agent_context(p_task_type VARCHAR DEFAULT NULL)
RETURNS TABLE(
    section TEXT,
    content TEXT
) AS $$
BEGIN
    -- Top performing channels
    RETURN QUERY
    SELECT 'top_channels'::TEXT,
           COALESCE(
               string_agg(sub.channel_name || ' (' || sub.positive_rate || '% positive)', ', '),
               'No channel data yet'
           )
    FROM (
        SELECT channel_name, positive_rate
        FROM v_top_channels
        WHERE positive_rate > 50
        LIMIT 5
    ) sub;

    -- Proven tactics (what works)
    RETURN QUERY
    SELECT 'proven_tactics'::TEXT,
           COALESCE(
               string_agg(sub.title || ': ' || sub.recommendation, ' | '),
               'No proven tactics yet'
           )
    FROM (
        SELECT title, recommendation
        FROM v_proven_tactics
        WHERE confidence = 'high'
        LIMIT 10
    ) sub;

    -- Failed approaches (what doesn't work)
    RETURN QUERY
    SELECT 'failed_approaches'::TEXT,
           COALESCE(
               string_agg(sub.title || ': ' || sub.recommendation, ' | '),
               'No failed approaches logged yet'
           )
    FROM (
        SELECT title, recommendation
        FROM v_failed_approaches
        LIMIT 10
    ) sub;

    -- Top content types
    RETURN QUERY
    SELECT 'top_content_types'::TEXT,
           COALESCE(
               string_agg(DISTINCT sub.content_type || ' (' || sub.verdict || ')', ', '),
               'No content performance data yet'
           )
    FROM (
        SELECT content_type, verdict
        FROM content_type_performance
        WHERE verdict = 'high'
        LIMIT 5
    ) sub;

    -- Active campaigns
    RETURN QUERY
    SELECT 'active_campaigns'::TEXT,
           COALESCE(
               string_agg(sub.campaign_name || ' [' || sub.status || ', phase ' || sub.current_phase || '/' || sub.total_phases || ']', ', '),
               'No active campaigns'
           )
    FROM (
        SELECT campaign_name, status, current_phase, total_phases
        FROM v_active_campaigns
        LIMIT 5
    ) sub;

    RETURN;
END;
$$ LANGUAGE plpgsql;

-- ============================================================
-- FUNCTION: log_activity
-- Single-call activity logging for any agent.
-- Returns the new activity_log ID.
-- ============================================================

CREATE OR REPLACE FUNCTION log_activity(
    p_agent VARCHAR,
    p_action VARCHAR,
    p_task TEXT,
    p_result TEXT,
    p_status VARCHAR DEFAULT 'success',
    p_learning TEXT DEFAULT NULL,
    p_campaign_id INT DEFAULT NULL,
    p_metrics JSONB DEFAULT '{}'::JSONB,
    p_output_files JSONB DEFAULT '[]'::JSONB
) RETURNS INT AS $$
DECLARE
    v_id INT;
BEGIN
    INSERT INTO activity_log (
        agent_name, action, task_description, result, status,
        learning, campaign_id, metrics, output_files
    ) VALUES (
        p_agent, p_action, p_task, p_result, p_status,
        p_learning, p_campaign_id, p_metrics, p_output_files
    ) RETURNING id INTO v_id;
    RETURN v_id;
END;
$$ LANGUAGE plpgsql;

-- ============================================================
-- FUNCTION: get_tactics_by_tags
-- Filter marketing tactics by tag array.
-- Usage: SELECT * FROM get_tactics_by_tags('["ads","seo"]');
-- ============================================================

CREATE OR REPLACE FUNCTION get_tactics_by_tags(p_tags JSONB)
RETURNS SETOF marketing_tactics AS $$
BEGIN
    RETURN QUERY
    SELECT mt.*
    FROM marketing_tactics mt
    WHERE mt.status = 'active'
      AND mt.tags ?| ARRAY(SELECT jsonb_array_elements_text(p_tags))
    ORDER BY mt.effectiveness_score DESC NULLS LAST, mt.times_used DESC;
END;
$$ LANGUAGE plpgsql;

-- ============================================================
-- FUNCTION: get_templates_for_use_case
-- Filter design templates by use case.
-- Usage: SELECT * FROM get_templates_for_use_case('social_post');
-- ============================================================

CREATE OR REPLACE FUNCTION get_templates_for_use_case(p_use_case VARCHAR)
RETURNS SETOF design_templates AS $$
BEGIN
    RETURN QUERY
    SELECT dt.*
    FROM design_templates dt
    WHERE dt.status = 'active'
      AND dt.use_cases ? p_use_case
    ORDER BY dt.times_used DESC;
END;
$$ LANGUAGE plpgsql;

-- ============================================================
-- FUNCTION: get_brand_context
-- Returns full brand context for an agent.
-- Usage: SELECT * FROM get_brand_context(1);
-- ============================================================

CREATE OR REPLACE FUNCTION get_brand_context(p_brand_id INT)
RETURNS TABLE(
    section TEXT,
    content TEXT
) AS $$
BEGIN
    -- Brand profile
    RETURN QUERY
    SELECT 'brand_profile'::TEXT,
           bp.brand_name || ' — ' || COALESCE(bp.tagline, '') || ' | Industry: ' || COALESCE(bp.industry, 'N/A') || ' | Market: ' || COALESCE(bp.target_market, 'N/A')
    FROM brand_profiles bp
    WHERE bp.id = p_brand_id;

    -- Brand voice
    RETURN QUERY
    SELECT 'brand_voice'::TEXT,
           COALESCE(bv.default_tone, 'No tone defined') || ' | Traits: ' || COALESCE(bv.personality_traits::TEXT, '[]')
    FROM brand_voice bv
    WHERE bv.brand_id = p_brand_id
    LIMIT 1;

    -- Personas
    RETURN QUERY
    SELECT 'personas'::TEXT,
           COALESCE(
               string_agg(p.persona_name || ' (' || p.persona_type || ')', ', '),
               'No personas defined'
           )
    FROM personas p
    WHERE p.brand_id = p_brand_id AND p.status = 'active';

    RETURN;
END;
$$ LANGUAGE plpgsql;

-- ============================================================
-- FUNCTION: record_learning
-- Convenience function to log a learning entry.
-- ============================================================

CREATE OR REPLACE FUNCTION record_learning(
    p_type VARCHAR,
    p_title VARCHAR,
    p_strategy TEXT,
    p_recommendation TEXT,
    p_confidence VARCHAR DEFAULT 'medium',
    p_context TEXT DEFAULT NULL,
    p_evidence TEXT DEFAULT NULL,
    p_tags JSONB DEFAULT '[]'::JSONB,
    p_campaign_id INT DEFAULT NULL,
    p_agent VARCHAR DEFAULT NULL
) RETURNS INT AS $$
DECLARE
    v_id INT;
BEGIN
    INSERT INTO learnings (
        learning_type, title, strategy_tactic, recommendation,
        confidence, context, evidence, tags, campaign_id, agent_name
    ) VALUES (
        p_type, p_title, p_strategy, p_recommendation,
        p_confidence, p_context, p_evidence, p_tags, p_campaign_id, p_agent
    ) RETURNING id INTO v_id;
    RETURN v_id;
END;
$$ LANGUAGE plpgsql;

-- ============================================================
-- FUNCTION: update_tactic_usage
-- Increment usage counter when an agent uses a marketing tactic.
-- ============================================================

CREATE OR REPLACE FUNCTION update_tactic_usage(p_tactic_id INT)
RETURNS VOID AS $$
BEGIN
    UPDATE marketing_tactics
    SET times_used = times_used + 1,
        last_used_at = CURRENT_TIMESTAMP,
        updated_at = CURRENT_TIMESTAMP
    WHERE id = p_tactic_id;
END;
$$ LANGUAGE plpgsql;

-- ============================================================
-- FUNCTION: update_template_usage
-- Increment usage counter when an agent uses a design template.
-- ============================================================

CREATE OR REPLACE FUNCTION update_template_usage(p_template_id INT)
RETURNS VOID AS $$
BEGIN
    UPDATE design_templates
    SET times_used = times_used + 1,
        last_used_at = CURRENT_TIMESTAMP,
        updated_at = CURRENT_TIMESTAMP
    WHERE id = p_template_id;
END;
$$ LANGUAGE plpgsql;
