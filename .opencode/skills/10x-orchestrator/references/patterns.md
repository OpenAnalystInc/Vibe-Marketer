# 10X Vibe Marketer - Orchestration Patterns

> Six core marketing orchestration patterns that define how agents collaborate, sequence, and parallelize work within the 10X Vibe Marketer system.

---

## Pattern Overview

| # | Pattern Name | Type | Agents Involved | Complexity |
|---|-------------|------|-----------------|------------|
| 1 | Campaign Launch Pattern | Parallel Fan-Out | 8-12 agents | High |
| 2 | Content Pipeline Pattern | Sequential Chain | 4-6 agents | Medium |
| 3 | SEO Audit Pattern | Fan-Out/Merge | 3-5 agents | Medium |
| 4 | Competitor Swarm Pattern | Self-Organizing | 3-8 agents | High |
| 5 | Funnel Optimization Pattern | Sequential + Parallel | 4-6 agents | Medium |
| 6 | Cross-Channel Blitz Pattern | Parallel Execution | 6-10 agents | High |
| 7 | Platform Research Swarm | Fan-Out/Merge | 2-14 agents | High |
| 8 | Deep Research Pipeline | Sequential + Fan-Out | 4-16 agents | High |

---

## Pattern 1: Campaign Launch Pattern

### Description
The Campaign Launch Pattern orchestrates a full product or campaign launch by first establishing strategic foundations, then fanning out parallel workstreams across all marketing channels simultaneously. This pattern maximizes speed-to-market by identifying which tasks can run concurrently and which require upstream dependencies.

### When to Use
- New product launches
- Major campaign kickoffs (seasonal, promotional, brand campaigns)
- Go-to-market execution for new features or services
- Rebranding or repositioning launches
- Event or webinar launch campaigns

### Agent Assignments

| Phase | Agents | Model |
|-------|--------|-------|
| Phase 1: Research | research-analyst | opus |
| Phase 2: Strategy | strategy-planner, brand-creative-director | opus |
| Phase 3: Parallel Execution | copywriter, seo-specialist, social-media-manager, email-marketer, paid-ads-specialist, outreach-pr-specialist, community-manager | sonnet/haiku |
| Phase 4: Optimization | funnel-cro-specialist, content-strategist | sonnet |

### Task Dependencies (ASCII Diagram)

```
                         CAMPAIGN LAUNCH PATTERN
                         =======================

Phase 1 (Research):
                    +---------------------+
                    | research-analyst     |
                    | (opus)               |
                    | - Market research    |
                    | - Competitor analysis |
                    | - Audience insights  |
                    +----------+----------+
                               |
                               v
Phase 2 (Strategy):
              +----------------+----------------+
              |                                 |
    +---------+---------+           +-----------+---------+
    | strategy-planner  |           | brand-creative-dir  |
    | (opus)            |           | (opus)               |
    | - Campaign plan   |           | - Brand guidelines   |
    | - Budget alloc    |           | - Messaging framework|
    | - KPI framework   |           | - Creative brief     |
    +---------+---------+           +-----------+---------+
              |                                 |
              +----------------+----------------+
                               |
                               v
Phase 3 (Parallel Execution):
    +----------+----------+----------+----------+----------+----------+
    |          |          |          |          |          |          |
    v          v          v          v          v          v          v
+--------+ +--------+ +--------+ +--------+ +--------+ +--------+ +--------+
|copy-   | |seo-    | |social- | |email-  | |paid-   | |outreach| |commun- |
|writer  | |special | |media   | |market  | |ads     | |-pr     | |ity-mgr |
|(sonnet)| |(sonnet)| |(sonnet)| |(sonnet)| |(sonnet)| |(sonnet)| |(haiku) |
|        | |        | |        | |        | |        | |        | |        |
|Landing | |SEO     | |Social  | |Email   | |Ad      | |Press   | |Commun- |
|page    | |content | |content | |seqs    | |campgns | |release | |ity     |
|copy    | |briefs  | |plan    | |welcome | |struct  | |media   | |launch  |
|Ad copy | |Keyword | |Posts   | |nurture | |Copy    | |pitches | |plan    |
|Emails  | |targets | |Hashtag | |automat | |Target  | |Inflncr | |Events  |
+---+----+ +---+----+ +---+----+ +---+----+ +---+----+ +---+----+ +---+----+
    |          |          |          |          |          |          |
    +----------+----------+----------+----------+----------+----------+
                               |
                               v
Phase 4 (Optimization):
              +----------------+----------------+
              |                                 |
    +---------+---------+           +-----------+---------+
    | funnel-cro-spec   |           | content-strategist  |
    | (sonnet)          |           | (sonnet)             |
    | - Landing pg audit|           | - Content audit      |
    | - A/B test plan   |           | - Distribution plan  |
    | - CRO recommend   |           | - Calendar finalize  |
    +-------------------+           +---------------------+
```

### Model Selection
- **Phase 1-2:** Use `opus` for research and strategy -- these are foundational decisions that impact everything downstream. Quality here prevents rework later.
- **Phase 3:** Use `sonnet` for most execution agents (fast, high-quality output). Use `haiku` for community-manager (high-volume, pattern-based content).
- **Phase 4:** Use `sonnet` for optimization -- structured analytical work that needs speed.

---

## Pattern 2: Content Pipeline Pattern

### Description
The Content Pipeline Pattern implements a strict sequential workflow where each stage produces output that directly feeds the next. Research informs strategy, strategy produces briefs, briefs guide creation, SEO optimizes the content, and distribution plans push it out. This ensures every piece of content is strategically grounded and fully optimized before publication.

### When to Use
- Creating pillar content or cornerstone articles
- Developing comprehensive content series
- Building thought leadership content requiring deep research
- Producing SEO-driven content at scale
- Any content that requires strategic alignment before writing

### Agent Assignments

| Phase | Agent | Model | Duration |
|-------|-------|-------|----------|
| Phase 1: Research | research-analyst | opus | First |
| Phase 2: Strategy | content-strategist | sonnet | After Phase 1 |
| Phase 3: Creation | copywriter | sonnet | After Phase 2 |
| Phase 4: Optimization | seo-specialist | sonnet | After Phase 3 |
| Phase 5: Distribution | social-media-manager + email-marketer | sonnet | After Phase 4 |

### Task Dependencies (ASCII Diagram)

```
                    CONTENT PIPELINE PATTERN
                    ========================

    +---------------------+
    | research-analyst     |
    | (opus)               |
    |                      |
    | INPUT:               |
    |  - Topic/keyword     |
    |  - Target audience   |
    |                      |
    | OUTPUT:              |
    |  - Market data       |
    |  - Competitor content |
    |  - Audience insights |
    |  - Data points       |
    +----------+----------+
               |
               | research-report.md
               v
    +---------------------+
    | content-strategist   |
    | (sonnet)             |
    |                      |
    | INPUT:               |
    |  - Research report   |
    |  - Business goals    |
    |                      |
    | OUTPUT:              |
    |  - Content brief     |
    |  - Angle/hook        |
    |  - Structure outline |
    |  - Target keywords   |
    +----------+----------+
               |
               | content-brief.md
               v
    +---------------------+
    | copywriter           |
    | (sonnet)             |
    |                      |
    | INPUT:               |
    |  - Content brief     |
    |  - Brand voice guide |
    |                      |
    | OUTPUT:              |
    |  - Draft content     |
    |  - Headlines (5-10)  |
    |  - Meta description  |
    |  - CTA copy          |
    +----------+----------+
               |
               | draft-content.md
               v
    +---------------------+
    | seo-specialist       |
    | (sonnet)             |
    |                      |
    | INPUT:               |
    |  - Draft content     |
    |  - Target keywords   |
    |                      |
    | OUTPUT:              |
    |  - SEO-optimized ver |
    |  - Internal links    |
    |  - Schema markup     |
    |  - Technical notes   |
    +----------+----------+
               |
               | optimized-content.md
               v
    +----------+----------+
    |                      |
    v                      v
+-----------+    +-----------+
| social-   |    | email-    |
| media-mgr |    | marketer  |
| (sonnet)  |    | (sonnet)  |
|           |    |           |
| Social    |    | Newsletter|
| posts     |    | feature   |
| Hashtags  |    | Drip incl |
| Schedule  |    | Segment   |
+-----------+    +-----------+
```

### Model Selection
- **Phase 1:** `opus` -- research quality directly determines content quality. Invest in deep, accurate research.
- **Phases 2-5:** `sonnet` -- efficient execution with strong quality for strategy, writing, optimization, and distribution planning.

---

## Pattern 3: SEO Audit Pattern

### Description
The SEO Audit Pattern fans out across three parallel audit tracks -- technical SEO, content SEO, and competitive analysis -- then merges findings into a unified audit report with prioritized recommendations. This pattern enables comprehensive SEO analysis in minimal time by parallelizing independent audit dimensions.

### When to Use
- Quarterly or annual SEO health checks
- Before major website redesigns or migrations
- When organic traffic has declined unexpectedly
- New client onboarding (agency or consultant scenarios)
- Before launching new content campaigns to establish baseline

### Agent Assignments

| Track | Agent | Model | Focus |
|-------|-------|-------|-------|
| Technical Audit | seo-specialist | sonnet | Crawlability, indexing, speed, schema |
| Content Audit | content-strategist | sonnet | Content gaps, quality, freshness |
| Competitive Analysis | research-analyst | opus | Competitor keywords, backlinks, content |
| Synthesis | seo-specialist | sonnet | Merge findings, prioritize actions |
| Backlink Deep-Dive | outreach-pr-specialist | sonnet | Link profile quality, toxic links |

### Task Dependencies (ASCII Diagram)

```
                       SEO AUDIT PATTERN
                       ==================

                    +---------------------+
                    | ORCHESTRATOR        |
                    | Defines audit scope |
                    | Target: {domain}    |
                    +----+----+----+------+
                         |    |    |
              +----------+    |    +----------+
              |               |               |
              v               v               v
    +---------+----+ +--------+------+ +------+---------+
    | seo-         | | content-      | | research-      |
    | specialist   | | strategist    | | analyst        |
    | (sonnet)     | | (sonnet)      | | (opus)         |
    |              | |               | |                |
    | TECHNICAL    | | CONTENT       | | COMPETITIVE    |
    | AUDIT:       | | AUDIT:        | | ANALYSIS:      |
    | - Crawl errs | | - Thin content| | - Keyword gaps |
    | - Index stat | | - Duplicates  | | - Backlink gap |
    | - Speed/CWV  | | - Content gap | | - Content comp |
    | - Schema     | | - Freshness   | | - SERP features|
    | - Mobile     | | - Topic cover | | - Domain auth  |
    | - Sitemap    | | - Internal lnk| | - Top pages    |
    +------+-------+ +------+-------+ +-------+--------+
           |                |                  |
           |                |                  |
           |    +-----------+                  |
           |    |     +------------------------+
           |    |     |
           v    v     v
    +------+----+-----+------+
    | seo-specialist          |        +------------------+
    | (sonnet)                |------->| outreach-pr-spec |
    |                         |        | (sonnet)         |
    | SYNTHESIS:              |        |                  |
    | - Merge all findings    |        | BACKLINK AUDIT:  |
    | - Score severity        |        | - Toxic links    |
    | - Prioritize actions    |        | - Anchor text    |
    | - Create roadmap        |        | - Link building  |
    | - Quick wins vs long    |        |   opportunities  |
    |   term recommendations  |        +--------+---------+
    +------+------------------+                 |
           |                                    |
           +-------------------+----------------+
                               |
                               v
                    +----------+-----------+
                    | FINAL SEO AUDIT      |
                    | REPORT               |
                    |                      |
                    | - Executive summary  |
                    | - Technical findings |
                    | - Content findings   |
                    | - Competitive gaps   |
                    | - Backlink health    |
                    | - Priority matrix    |
                    | - 90-day action plan |
                    +----------------------+
```

### Model Selection
- **Technical & Content Audits:** `sonnet` -- structured, checklist-driven analysis that benefits from speed.
- **Competitive Analysis:** `opus` -- requires deep synthesis of multiple competitor data points and strategic insight.
- **Synthesis:** `sonnet` -- merging structured findings into prioritized recommendations.

---

## Pattern 4: Competitor Swarm Pattern

### Description
The Competitor Swarm Pattern deploys a self-organizing research swarm where the research-analyst spawns parallel sub-agents, each focused on analyzing one competitor. Results are then synthesized into a competitive landscape report. This pattern scales dynamically -- analyzing 3 competitors spawns 3 parallel research tasks; analyzing 8 spawns 8.

### When to Use
- Entering a new market or vertical
- Quarterly competitive intelligence updates
- Before major strategic pivots
- When facing new competitive threats
- Investor pitch preparation requiring market landscape analysis

### Agent Assignments

| Role | Agent | Model | Per-Competitor |
|------|-------|-------|----------------|
| Coordinator | research-analyst | opus | 1 (orchestrates all) |
| Per-Competitor Research | research-analyst (sub-tasks) | sonnet | 1 per competitor |
| Brand Analysis | brand-creative-director | opus | 1 (post-synthesis) |
| Strategic Response | strategy-planner | opus | 1 (post-synthesis) |

### Task Dependencies (ASCII Diagram)

```
                    COMPETITOR SWARM PATTERN
                    ========================

                    +---------------------+
                    | research-analyst     |
                    | (opus) - COORDINATOR |
                    |                      |
                    | 1. Identify top N    |
                    |    competitors       |
                    | 2. Define analysis   |
                    |    framework         |
                    | 3. Spawn sub-tasks   |
                    +----+----+----+------+
                         |    |    |
            +------------+    |    +------------+
            |                 |                 |        ... (N competitors)
            v                 v                 v
    +-------+------+ +-------+------+ +--------+-----+
    | Sub-Task 1   | | Sub-Task 2   | | Sub-Task 3   |
    | Competitor A  | | Competitor B  | | Competitor C  |
    | (sonnet)     | | (sonnet)     | | (sonnet)     |
    |              | |              | |              |
    | ANALYZE:     | | ANALYZE:     | | ANALYZE:     |
    | - Website    | | - Website    | | - Website    |
    | - Pricing    | | - Pricing    | | - Pricing    |
    | - Features   | | - Features   | | - Features   |
    | - Content    | | - Content    | | - Content    |
    | - Social     | | - Social     | | - Social     |
    | - SEO/Ads    | | - SEO/Ads    | | - SEO/Ads    |
    | - Reviews    | | - Reviews    | | - Reviews    |
    +------+-------+ +------+-------+ +------+-------+
           |                |                  |
           +----------------+------------------+
                            |
                            v
                  +---------+----------+
                  | research-analyst    |
                  | (opus) - SYNTHESIS  |
                  |                     |
                  | - Merge all reports |
                  | - Comparison matrix |
                  | - Gap analysis      |
                  | - Opportunity map   |
                  | - Threat assessment |
                  +---------+----------+
                            |
               +------------+------------+
               |                         |
               v                         v
    +----------+--------+     +----------+--------+
    | brand-creative-dir|     | strategy-planner  |
    | (opus)            |     | (opus)            |
    |                   |     |                   |
    | BRAND RESPONSE:   |     | STRATEGIC RESPONSE|
    | - Differentiation |     | - Counter-strategy|
    |   opportunities   |     | - Positioning     |
    | - Messaging gaps  |     |   recommendations |
    | - Brand advantage |     | - Budget shifts   |
    |   analysis        |     | - Timeline        |
    +-------------------+     +-------------------+
```

### Model Selection
- **Coordinator:** `opus` -- needs to define comprehensive analysis framework and synthesize all findings into strategic intelligence.
- **Per-Competitor Sub-Tasks:** `sonnet` -- structured analysis following a defined framework. Speed matters when analyzing many competitors in parallel.
- **Strategic Response:** `opus` -- brand and strategy recommendations require highest reasoning quality.

### Self-Organizing Behavior
The Competitor Swarm is "self-organizing" because:
1. The coordinator dynamically determines how many competitors to analyze based on the market
2. Sub-task count scales with competitor count (not pre-defined)
3. If a sub-task discovers a previously unknown competitor, it can signal the coordinator to spawn an additional sub-task
4. The synthesis phase adapts its framework based on what the sub-tasks actually found

---

## Pattern 5: Funnel Optimization Pattern

### Description
The Funnel Optimization Pattern first performs a sequential top-to-bottom funnel analysis to identify bottlenecks, then fans out parallel optimization workstreams targeting each identified issue. This two-phase approach ensures optimization efforts are data-driven and focused on the highest-impact opportunities.

### When to Use
- Conversion rates are below industry benchmarks
- Post-launch funnel performance analysis
- Quarterly conversion optimization cycles
- When cost-per-acquisition is too high
- Before scaling paid ad spend (fix the funnel before pouring more in)

### Agent Assignments

| Phase | Agent | Model | Focus |
|-------|-------|-------|-------|
| Phase 1: Analysis | funnel-cro-specialist | sonnet | Full funnel mapping and bottleneck ID |
| Phase 1: Data | research-analyst | opus | Benchmark data and user behavior |
| Phase 2a: Landing Pages | copywriter + funnel-cro-specialist | sonnet | Landing page copy optimization |
| Phase 2b: Email Flows | email-marketer | sonnet | Nurture sequence optimization |
| Phase 2c: Ad Targeting | paid-ads-specialist | sonnet | Audience and creative optimization |
| Phase 2d: SEO Pages | seo-specialist | sonnet | Organic landing page optimization |
| Phase 3: Test Plan | funnel-cro-specialist | sonnet | A/B test prioritization |

### Task Dependencies (ASCII Diagram)

```
                  FUNNEL OPTIMIZATION PATTERN
                  ============================

Phase 1 (Sequential Analysis):

    +---------------------+      +---------------------+
    | funnel-cro-spec     |<---->| research-analyst     |
    | (sonnet)            |      | (opus)               |
    |                     |      |                      |
    | FUNNEL ANALYSIS:    |      | BENCHMARK DATA:      |
    | - Map full funnel   |      | - Industry CVR rates |
    | - Identify stages   |      | - Competitor funnels |
    | - Calculate CVR per |      | - User behavior data |
    |   stage             |      | - Best practices     |
    | - Find bottlenecks  |      |                      |
    | - Prioritize issues |      |                      |
    +----------+----------+      +---------------------+
               |
               | bottleneck-report.md
               | (prioritized list of funnel issues)
               |
               v
Phase 2 (Parallel Fixes - based on identified bottlenecks):

    +----------+----------+----------+-----------+
    |          |          |          |           |
    v          v          v          v           v
+---+----+ +--+-----+ +-+------+ +-+-------+ +-+-------+
|copy-   | |email-  | |paid-   | |seo-     | |funnel-  |
|writer  | |marketer| |ads-    | |special- | |cro-spec |
|(sonnet)| |(sonnet)| |spec    | |ist      | |(sonnet) |
|        | |        | |(sonnet)| |(sonnet) | |         |
|FIX:    | |FIX:    | |FIX:    | |FIX:     | |FIX:     |
|Landing | |Email   | |Ad-to-  | |Organic  | |UX/Form  |
|page    | |nurture | |page    | |landing  | |optimiz- |
|copy    | |drops   | |match   | |page     | |ation    |
|Hero    | |Subject | |Audience| |intent   | |Trust    |
|section | |lines   | |target  | |match    | |signals  |
|CTAs    | |CTAs    | |Creativ | |Title/   | |Mobile   |
|Social  | |Timing  | |Budget  | |meta     | |Speed    |
|proof   | |Segment | |Bidding | |Schema   | |Layout   |
+---+----+ +---+----+ +---+----+ +---+-----+ +---+-----+
    |          |          |          |             |
    +----------+----------+----------+-------------+
                          |
                          v
Phase 3 (Test Plan):
              +---------------------+
              | funnel-cro-spec     |
              | (sonnet)            |
              |                     |
              | A/B TEST PLAN:      |
              | - Prioritize tests  |
              | - Define hypotheses |
              | - Set success KPIs  |
              | - Calculate sample  |
              |   sizes             |
              | - Timeline rollout  |
              +---------------------+
```

### Model Selection
- **Analysis Phase:** `sonnet` for funnel mapping (structured analytical work), `opus` for research (deep benchmark and competitive analysis).
- **Fix Phase:** `sonnet` across all agents -- efficient, high-quality execution of specific optimization tasks.
- **Test Plan:** `sonnet` -- structured test design following clear frameworks.

---

## Pattern 6: Cross-Channel Blitz Pattern

### Description
The Cross-Channel Blitz Pattern executes coordinated marketing messaging across all channels simultaneously. After a brief strategic alignment phase, all channel agents launch in parallel with synchronized messaging, timing, and creative themes. This pattern is designed for maximum market impact through coordinated multi-channel presence.

### When to Use
- Time-sensitive promotions (flash sales, limited offers)
- Product announcement blitzes
- Event marketing pushes (webinar, conference, launch event)
- Seasonal campaign pushes (Black Friday, year-end, etc.)
- Brand awareness campaigns requiring maximum reach
- Crisis communication requiring consistent cross-channel messaging

### Agent Assignments

| Phase | Agent | Model | Deliverable |
|-------|-------|-------|-------------|
| Phase 0: Brief | strategy-planner | opus | Campaign brief with unified message |
| Phase 0: Brand | brand-creative-director | opus | Messaging framework and voice guide |
| Phase 1a: Social | social-media-manager | sonnet | Multi-platform social content |
| Phase 1b: Email | email-marketer | sonnet | Email blast + sequence |
| Phase 1c: Ads | paid-ads-specialist | sonnet | Paid campaigns across platforms |
| Phase 1d: Content | copywriter | sonnet | Blog posts, landing pages |
| Phase 1e: PR | outreach-pr-specialist | sonnet | Press release, media outreach |
| Phase 1f: SEO | seo-specialist | sonnet | SEO-optimized content assets |
| Phase 1g: Community | community-manager | haiku | Community announcements and engagement |
| Phase 2: QA | content-strategist | sonnet | Cross-channel consistency check |

### Task Dependencies (ASCII Diagram)

```
                   CROSS-CHANNEL BLITZ PATTERN
                   ============================

Phase 0 (Strategic Alignment):

    +-------------------+        +----------------------+
    | strategy-planner  |------->| brand-creative-dir   |
    | (opus)            |        | (opus)               |
    |                   |        |                      |
    | CAMPAIGN BRIEF:   |        | MESSAGING FRAMEWORK: |
    | - Core message    |        | - Key messages       |
    | - Target audience |        | - Voice/tone for     |
    | - Timing          |        |   this campaign      |
    | - Goals/KPIs      |        | - Visual direction   |
    | - Budget split    |        | - Do's and Don'ts    |
    | - Channel priority|        | - Hashtag/tagline    |
    +--------+----------+        +----------+-----------+
             |                              |
             +-------------+----------------+
                           |
                           | unified-brief.md + messaging-framework.md
                           |
                           v
Phase 1 (Parallel Channel Execution):

    +------+------+------+------+------+------+------+
    |      |      |      |      |      |      |      |
    v      v      v      v      v      v      v      v
  +----+ +----+ +----+ +----+ +----+ +----+ +----+
  |SOC | |EML | |ADS | |COPY| |PR  | |SEO | |COMM|
  |MGR | |MKT | |SPC | |WRT | |SPC | |SPC | |MGR |
  |snnt| |snnt| |snnt| |snnt| |snnt| |snnt| |hku |
  |    | |    | |    | |    | |    | |    | |    |
  |Twt | |Bst | |Ggl | |Blg | |Prs | |SEO | |Disc|
  |IG  | |Seq | |Meta| |LP  | |rel | |brf | |ord |
  |LI  | |Seg | |LI  | |Web | |Mda | |Int | |Ann |
  |TkTk| |Aut | |Rtg | |pg  | |Pit | |lnk | |AMA |
  |FB  | |    | |    | |    | |Inf | |    | |    |
  +--+-+ +-+--+ +-+--+ +-+--+ +-+--+ +-+--+ +-+--+
     |     |      |      |      |      |      |
     +-----+------+------+------+------+------+
                          |
                          v
Phase 2 (Cross-Channel QA):

              +---------------------+
              | content-strategist  |
              | (sonnet)            |
              |                     |
              | CONSISTENCY CHECK:  |
              | - Message alignment |
              | - Timing sync       |
              | - CTA consistency   |
              | - Brand compliance  |
              | - Link verification |
              | - Final go/no-go    |
              +---------------------+
```

### Model Selection
- **Phase 0:** `opus` for both strategy and brand -- the unified brief and messaging framework are the foundation. Quality here ensures channel consistency.
- **Phase 1:** `sonnet` for all execution agents (fast, parallel output). `haiku` for community-manager (high-volume community posts).
- **Phase 2:** `sonnet` for quality assurance -- needs enough depth to catch inconsistencies across all channel outputs.

---

## Pattern 7: Platform Research Swarm

### Description
The Platform Research Swarm deploys up to 13 platform-specific research agents in parallel, each gathering real-time data from their assigned platform. Results are merged by the research-analyst (acting as Research Lead) into a consolidated cross-platform intelligence report. This pattern enables comprehensive multi-platform research in minimal time by leveraging specialized agents with platform expertise.

### When to Use
- Real-time market research across multiple platforms
- Trending topic discovery before content creation
- Competitive intelligence gathering across social/search platforms
- Audience research — what people are discussing, asking, and sharing
- Campaign planning informed by platform-specific data
- SEO/keyword research combined with social listening

### Agent Assignments

| Phase | Agents | Model | Focus |
|-------|--------|-------|-------|
| Phase 0: Approval | CMO (orchestrator) | — | Platform selection via multiSelect AskUserQuestion |
| Phase 1: Fan-Out | 1-13 platform agents (user-approved) | sonnet/haiku | Parallel platform-specific research |
| Phase 2: Consolidation | research-analyst (Research Lead) | opus | Cross-platform synthesis and analysis |
| Phase 3: Quality Gate | quality-judge | sonnet | Score >= 75 to deliver |

### Task Dependencies (ASCII Diagram)

```
                    PLATFORM RESEARCH SWARM
                    ========================

Phase 0 (Platform Approval):

                    +---------------------+
                    | CMO (Orchestrator)   |
                    |                      |
                    | 1. Detect research   |
                    |    intent            |
                    | 2. Check setup status|
                    |    (warn if needed)  |
                    | 3. AskUserQuestion   |
                    |    multiSelect       |
                    |    platforms         |
                    | 4. User approves     |
                    +----+----+----+------+
                         |    |    |
Phase 1 (Parallel Fan-Out):
            +------------+    |    +------------+        ... (up to 13)
            |                 |                 |
            v                 v                 v
    +-------+------+ +-------+------+ +--------+-----+
    | 🔗 LinkedIn  | | 🐦 Twitter   | | 🟠 Reddit    |
    | platform-    | | platform-    | | platform-    |
    | linkedin     | | twitter      | | reddit       |
    | (sonnet)     | | (sonnet)     | | (sonnet)     |
    |              | |              | |              |
    | /chrome or   | | WebSearch or | | WebSearch +  |
    | WebSearch    | | /chrome      | | WebFetch     |
    |              | |              | |              |
    | OUTPUT:      | | OUTPUT:      | | OUTPUT:      |
    | output/      | | output/      | | output/      |
    | research/    | | research/    | | research/    |
    | linkedin/    | | twitter/     | | reddit/      |
    +------+-------+ +------+-------+ +------+-------+
           |                |                  |
           +----------------+------------------+
                            |
                            v
Phase 2 (Consolidation):
                  +---------+----------+
                  | 📊 research-analyst |
                  | (opus) RESEARCH LEAD|
                  |                     |
                  | - Read all platform |
                  |   output files      |
                  | - Cross-reference   |
                  |   findings          |
                  | - Identify patterns |
                  |   across platforms  |
                  | - Rank by strategic |
                  |   value             |
                  | - Save to knowledge |
                  |   base              |
                  |                     |
                  | OUTPUT:             |
                  | output/research/    |
                  | consolidated/       |
                  +---------+----------+
                            |
                            v
Phase 3 (Quality Gate):
                  +---------+----------+
                  | ⚖️ quality-judge    |
                  | (sonnet)            |
                  |                     |
                  | Score >= 75: DELIVER|
                  | Score < 75: REVISE  |
                  +---------------------+
```

### Model Selection
- **Phase 1:** `sonnet` for major platforms (LinkedIn, Twitter, Reddit, Instagram, Facebook, Google Ads, Google Keywords, YouTube, Pinterest, TikTok). `haiku` for content platforms (Quora, Medium, Product Hunt) — public data, less complex extraction.
- **Phase 2:** `opus` for consolidation — cross-platform synthesis requires highest reasoning to identify non-obvious patterns.
- **Phase 3:** `sonnet` for quality evaluation — structured scoring rubric.

### No-Setup Mode
All platform agents work without database setup. When PERSISTENCE MODE is "file-only":
- Platform agents save to files + JSONL knowledge base only
- Research lead consolidates from file outputs
- No database queries attempted

---

## Pattern 8: Deep Research Pipeline

### Description
The Deep Research Pipeline combines platform research with strategic analysis and content creation. It starts with multi-platform research (Pattern 7), then routes findings to relevant department agents who create research-informed deliverables. This pattern ensures that strategy, content, and campaigns are always grounded in real-time market data.

### When to Use
- "Research trending topics and create content based on findings"
- "Find out what competitors are doing on LinkedIn then create our strategy"
- "Research SEO keywords and create optimized content"
- Any task that needs real-time research BEFORE strategic/creative work

### Agent Assignments

| Phase | Agents | Model | Focus |
|-------|--------|-------|-------|
| Phase 1: Research | 1-13 platform agents | sonnet/haiku | Real-time platform data |
| Phase 2: Consolidation | research-analyst | opus | Cross-platform synthesis |
| Phase 3: Strategy | strategy-planner, content-strategist, or relevant dept agent | opus/sonnet | Research-informed strategy |
| Phase 4: Execution | copywriter, social-media-manager, or relevant dept agents | sonnet | Content creation from research |
| Phase 5: Quality | quality-judge | sonnet | Final quality gate |

### Task Dependencies (ASCII Diagram)

```
                    DEEP RESEARCH PIPELINE
                    =======================

Phase 1-2: [Pattern 7: Platform Research Swarm]
                            |
                            | consolidated-report.md
                            v
Phase 3 (Research-Informed Strategy):

              +-------------+-------------+
              |                           |
              v                           v
    +---------+---------+       +---------+---------+
    | strategy-planner  |       | content-strategist |
    | (opus)            |       | (sonnet)            |
    |                   |       |                     |
    | INFORMED BY:      |       | INFORMED BY:        |
    | - Platform trends |       | - Content trends    |
    | - Competitor data |       | - Audience interests|
    | - Market signals  |       | - Topic clusters    |
    |                   |       |                     |
    | OUTPUT:           |       | OUTPUT:             |
    | Campaign strategy |       | Content briefs      |
    +---------+---------+       +---------+---------+
              |                           |
              +-------------+-------------+
                            |
                            v
Phase 4 (Research-Informed Execution):

    +----------+----------+----------+-----------+
    |          |          |          |           |
    v          v          v          v           v
+---+----+ +--+-----+ +-+------+ +-+-------+ +-+-------+
|copy-   | |social- | |email-  | |seo-     | |paid-    |
|writer  | |media   | |marketer| |special  | |ads      |
|(sonnet)| |(sonnet)| |(sonnet)| |(sonnet) | |(sonnet) |
|        | |        | |        | |         | |         |
|Research| |Research| |Research| |Research | |Research |
|backed  | |backed  | |backed  | |backed   | |backed   |
|content | |posts   | |emails  | |keywords | |ads      |
+--------+ +--------+ +--------+ +---------+ +---------+
                            |
                            v
Phase 5: [Quality Judge evaluation]
```

### Key Principle: Research Context Injection
The CMO injects research findings into every department agent's prompt:
```
RESEARCH CONTEXT AVAILABLE:
Recent platform research has been completed:
- LinkedIn: output/research/linkedin/{date}-{topic}.md
- Reddit: output/research/reddit/{date}-{topic}.md
- Consolidated: output/research/consolidated/{date}-{topic}.md
Use these findings to inform your work. Do NOT re-research what's already gathered.
```

---

## Pattern Selection Guide

```
+---------------------------+-----------------------------------+
| User Request Contains     | Recommended Pattern               |
+---------------------------+-----------------------------------+
| "launch", "go-to-market"  | Campaign Launch Pattern           |
| "blog", "article",        | Content Pipeline Pattern          |
|   "content piece"         |                                   |
| "SEO audit", "site audit" | SEO Audit Pattern                 |
| "competitors", "landscape"| Competitor Swarm Pattern          |
| "conversion", "funnel",   | Funnel Optimization Pattern       |
|   "optimize"              |                                   |
| "blitz", "all channels",  | Cross-Channel Blitz Pattern       |
|   "promotion", "announce" |                                   |
| "research", "trending",   | Platform Research Swarm           |
|   "what's happening on",  |                                   |
|   platform names           |                                   |
| "research and create",    | Deep Research Pipeline            |
|   "research then strategy"|                                   |
+---------------------------+-----------------------------------+
```

## Pattern Composition

Patterns can be composed together for complex campaigns:

```
FULL LAUNCH = Competitor Swarm --> Campaign Launch --> Funnel Optimization
              (understand market)  (execute launch)   (optimize post-launch)

CONTENT AT SCALE = Content Pipeline x N (parallel pipelines per topic)
                   orchestrated by content-strategist

SEO RECOVERY = SEO Audit --> Content Pipeline (for content fixes)
                          --> Funnel Optimization (for technical fixes)
```

---

*Developed by 10x.in*
