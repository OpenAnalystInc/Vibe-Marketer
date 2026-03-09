# 10X Vibe Marketer — Architecture Analysis & Gap Assessment
## Detailed Agent Swarm Flow, Validation Layers, and Recommendations

**Date:** 2026-02-07
**Version:** v2.4
**Scope:** Full system architecture analysis — DoltgreSQL schema, agent orchestration, real-time data, hypothesis validation, knowledge base strategy
**Developed by:** 10x.in

---

## PART 1: EXECUTIVE SUMMARY

The 10X Vibe Marketer is a 93-file marketing agency skills plugin with 26 specialist agents, 27 slash commands, and 8 campaign templates. After deep analysis of every component — database schema, agent files, orchestrator logic, research scripts, knowledge base — here is an honest assessment of what **works well**, what has **critical gaps**, and what needs to be **engineered next**.

### Verdict: Strong Foundation, 6 Critical Gaps

| Area | Status | Assessment |
|------|--------|------------|
| Agent orchestration & multi-wave | STRONG | 9-step protocol, 4-wave campaigns, context injection |
| Quality Judge scoring | STRONG | 6 criteria, hallucination detection, revision loop |
| DoltgreSQL schema design | STRONG | 22 tables, 10 views, 8 functions, schema governance |
| Token efficiency | STRONG | T1-T5 rules, ===INJECTED CONTEXT===, tier budgets |
| Anti-hallucination rules | STRONG | H1-H7 rules, [UNVERIFIED] tagging, source hierarchy |
| Three-platform support | STRONG | Claude Code + OpenCode + Codex, unified directory |
| **Hypothesis validation** | **GAP** | No per-hypothesis confidence, no testability scoring |
| **KB-first data strategy** | **GAP** | Agents go to web first, not KB first |
| **Financial risk scoring** | **GAP** | No cost/risk flagging on recommendations |
| **Per-recommendation confidence** | **GAP** | Overall score exists, per-item does not |
| **Schema safety enforcement** | **PARTIAL** | Governance protocol exists, enforcement is trust-based |
| **Data deduplication** | **GAP** | No check-before-fetch in agent workflows |

---

## PART 2: CURRENT ARCHITECTURE — WHAT EXISTS

### 2.1 Database (DoltgreSQL) — STRONG

**22 Tables across 11 groups:**

```
BRAND CONTEXT (3 tables)
├── brand_profiles        ← Brand identity, mission, vision, UVP
├── brand_voice           ← Tone, personality, writing style
└── brand_tone_contexts   ← Per-context tone (blog, email, social, ads)

AUDIENCE (1 table)
└── personas              ← Demographics, psychographics, pain points

ASSET LIBRARIES (3 tables)
├── marketing_tactics     ← 216+ tactics (Scrapbook Bundle)
├── template_categories   ← 6 pre-seeded categories
└── design_templates      ← 300+ Canva/Figma templates

CAMPAIGN MANAGEMENT (3 tables)
├── campaigns             ← Campaign container (type, status, KPIs)
├── campaign_phases       ← Multi-phase structure
└── campaign_tasks        ← Agent-assigned tasks with quality scores

PERFORMANCE & TRACKING (4 tables)
├── activity_log          ← Full audit trail (append-only)
├── channel_performance   ← Per-channel metrics with verdict
├── content_type_performance ← Content format tracking
└── strategy_effectiveness ← Strategy-level quality scores

LEARNINGS (1 table)
└── learnings             ← What works / what doesn't (confidence-tagged)

CONTENT (1 table)
└── content_library       ← Registry of all produced deliverables

QUALITY (1 table)
└── quality_evaluations   ← 6-criteria scoring + revision tracking

RESEARCH (4 tables)
├── platform_research_sessions ← Multi-platform research tracking
├── platform_research_results  ← Per-platform findings
├── platform_scraped_assets    ← Downloaded website assets
└── knowledge_entries          ← JSONL knowledge base mirror in DB

GOVERNANCE (2 tables)
├── schema_proposals      ← Agent-proposed DDL changes on Dolt branches
└── weekly_summaries      ← Aggregated weekly performance
```

**8 Stored Functions:**
- `get_agent_context()` — Pre-task intelligence (top channels, tactics, learnings)
- `get_brand_context(brand_id)` — Brand profile + voice + personas
- `log_activity(...)` — Single-call activity logging
- `record_learning(...)` — Capture what works/doesn't
- `get_tactics_by_tags(tags)` — Filter tactics by JSONB tags
- `get_templates_for_use_case(use_case)` — Filter templates by use case
- `update_tactic_usage(id)` — Increment tactic counter
- `update_template_usage(id)` — Increment template counter

**10 Views:**
- `v_recent_activity` — Last 50 activities
- `v_top_channels` — Channel ranking by positive rate
- `v_proven_tactics` — High/medium confidence "what works"
- `v_failed_approaches` — "What doesn't work"
- `v_active_campaigns` — Current campaigns with task counts
- `v_content_by_quality` — Content ranked by quality score
- `v_tactic_effectiveness` — Tactics by effectiveness + usage
- `v_weekly_performance` — Last 12 weeks aggregated
- `v_research_sessions` — Research sessions with result counts
- `v_platform_performance` — Platform-level research stats

**Schema Governance Protocol (EXISTS):**
1. Agent NEVER modifies schema on main branch
2. Creates Dolt branch: `schema/{agent}-{description}`
3. Executes DDL changes on the branch
4. Commits changes with DOLT_ADD + DOLT_COMMIT
5. Switches back to main
6. Inserts row in `schema_proposals` table
7. Reports to orchestrator
8. User reviews via `/schema` command → Approve, Reject, View Diff, Skip

### 2.2 Agent Orchestration — STRONG

**9-Step Universal Execution Protocol:**

```
Step 1:  ROLE CHECK — Am I CMO or Worker?
Step 2:  CLASSIFY REQUEST — A (single) / B (multi) / C (campaign) / D (unclear)
Step 3:  ASSUMPTION REGISTER — What I know / assume / don't know
Step 3.5: TOKEN AND TRUTH CHECK — Budget, anti-hallucination
Step 4:  CLARIFYING QUESTIONS — AskUserQuestion (multiple choice)
Step 4.5: PREPARE CONTEXT INJECTION — Read files ONCE, extract excerpts
Step 5:  LOAD DOMAIN GUIDES — Core Capabilities
Step 6:  DEPLOY AGENTS — Task() with injected context
Step 7:  QUALITY CHECK — Quality Judge evaluation
Step 8:  DELIVER — Summary + files + next steps
Step 9:  TRACK — Log activity, record learnings
```

**Multi-Wave Orchestration (Category B/C):**

```
WAVE 1: INTELLIGENCE ──────────────── (Parallel)
│  research-analyst (opus)
│  seo-specialist (sonnet)
│  platform-agents (up to 13, parallel)
│  ↳ Each uses WebSearch → WebFetch → Chrome
│
├── Save to: output/research/{platform}/
├── Each produces: structured findings + source URLs
│
▼ WAIT ▼

WAVE 2: STRATEGY ──────────────────── (Sequential)
│  strategy-planner (opus)
│  ↳ Receives Wave 1 summaries via ===INJECTED CONTEXT===
│  brand-creative-director (opus)
│  ↳ Receives strategy context
│
├── Save to: output/strategies/
│
▼ WAIT ▼

WAVE 3: EXECUTION ─────────────────── (Parallel)
│  copywriter (sonnet)
│  social-media-manager (sonnet)
│  email-marketer (sonnet)
│  paid-ads-specialist (sonnet)
│  outreach-pr-specialist (sonnet)
│  community-manager (haiku)
│  ↳ ALL receive Wave 1+2 summaries (injected, not re-read)
│
├── Save to: output/content/{type}/
│
▼ WAIT ▼

WAVE 4: QUALITY & OPTIMIZATION ────── (Sequential)
│  funnel-cro-specialist (sonnet)
│  quality-judge (sonnet)
│  ↳ Scores 6 criteria, hallucination detection
│  ↳ >= 75: APPROVED / 50-74: REVISION / <50: REJECTED
│
├── Save to: output/reports/
│
▼ DELIVER ▼
```

### 2.3 Quality Judge — STRONG (but needs enhancement)

**Current Scoring:**

| Criterion | Weight | Max | What It Checks |
|-----------|--------|-----|----------------|
| Accuracy | 25% | 25 | Facts correct? Sources cited? No hallucinations? |
| Completeness | 20% | 20 | All requirements met? Nothing missing? |
| Actionability | 20% | 20 | Can someone act on this immediately? |
| Relevance | 15% | 15 | Directly addresses the task? |
| Quality | 10% | 10 | Professional, well-organized? |
| 10x Factor | 10% | 10 | Exceeds typical agency output? |

**Hallucination Detection (within Accuracy):**
- -2 points per invented statistic
- -3 points per fabricated URL
- -1 point per untagged claim
- -1 point for missing Source Confidence section

### 2.4 Knowledge Base — EXISTS but passive

**JSONL Files (6 categories):**
```
knowledge/
├── strategies.jsonl    ← Research approaches
├── plans.jsonl         ← Workflow plans
├── learnings.jsonl     ← Platform-specific learnings
├── prompts.jsonl       ← Effective prompts
├── errors.jsonl        ← Error patterns + solutions
└── templates.jsonl     ← Output format templates
```

**Python Script (`knowledge_base.py`) supports:**
- `add` — Add new entry with title, description, tags
- `search` — Search by query + tags
- `context` — Get relevant context for a task type
- `stats` — Show knowledge base statistics
- `list` — List all entries

**DB Mirror:** `knowledge_entries` table exists with UNIQUE entry_id, GIN index on tags.

---

## PART 3: CRITICAL GAP ANALYSIS

### GAP 1: No Hypothesis Validation Layer

**The Problem:**
Marketing is hypothesis-driven. Every campaign, strategy, ad, and content piece is a hypothesis: "If we do X, we expect Y because Z." But the current architecture treats deliverables as facts, not hypotheses.

**What's Missing:**
- No structured hypothesis format in deliverables (IF → THEN → BECAUSE)
- No testability scoring (can this hypothesis be measured?)
- No risk classification (what's the cost if this hypothesis is wrong?)
- Quality Judge scores accuracy but doesn't evaluate "is this a testable hypothesis?"

**Current State:**
- Agent creates a strategy: "Use LinkedIn for B2B outreach"
- Quality Judge: "Is this well-written? Sources cited? Score: 85/100"
- Missing: "Is this testable? What metrics prove/disprove it? What's the cost of being wrong?"

**Impact if not fixed:** User follows strategy, spends money, can't tell if it worked or why it failed. No learning loop on the hypothesis itself.

### GAP 2: No KB-First Data Strategy

**The Problem:**
Agents currently check local files first, then web. But the knowledge base (JSONL + DB) is NOT the first source. Agents don't check if data already exists before going to WebSearch.

**Current Priority (from database.md):**
```
1. Database (dynamic data)
2. Local files (static data)
3. Web research
4. Other MCP servers
```

**But in practice (from agent files):**
```
1. Read task prompt
2. Check output/ for previous work (IF statement exists)
3. WebSearch for current data  ← Goes straight to web
4. WebFetch for specific URLs
5. Database (IF available)     ← DB is last, not first
```

**What's Missing:**
- No "check knowledge_entries/JSONL before WebSearch" step in agent workflows
- No deduplication logic — same topic researched again re-fetches everything
- No `usage_count` increment when agents reuse existing data
- `knowledge_base.py` has search/context functions but agents don't call them

**Impact if not fixed:** Wasted tokens, wasted API calls, inconsistent data (old research says X, new fetch says Y — no reconciliation).

### GAP 3: No Financial Risk Scoring

**The Problem:**
Some marketing recommendations cost $0 (write a blog post) while others cost $10,000+ (launch paid ads campaign). The current system treats all recommendations equally.

**What's Missing:**
- No cost estimate per recommendation
- No risk classification (low/medium/high financial exposure)
- No "budget required" field in deliverables
- Quality Judge doesn't flag high-cost recommendations for extra scrutiny

**Impact if not fixed:** User follows a "recommended" $5K ad campaign that was hallucinated or based on [UNVERIFIED] data. Money lost with no recovery.

### GAP 4: No Per-Recommendation Confidence

**The Problem:**
Currently, Source Confidence is a single summary at the END of a deliverable:
```
Source Confidence:
- Web-verified: 12
- Inferred: 5
- Unverified: 3
- Overall: MEDIUM
```

But each individual recommendation has different confidence. Recommendation #1 might be HIGH (backed by data), Recommendation #5 might be LOW (general knowledge).

**What's Missing:**
- No per-item confidence tags inline
- No "Confidence: HIGH/MEDIUM/LOW" next to each recommendation
- No grouping by confidence level (act on HIGH first, verify LOW before acting)

**Impact if not fixed:** User can't prioritize which recommendations to act on first. Treats all equally, wastes resources on low-confidence items.

### GAP 5: Schema Safety Enforcement

**The Problem:**
Schema governance PROTOCOL exists (branch → DDL → commit → propose → user reviews). But enforcement is trust-based — nothing physically prevents an agent from running `ALTER TABLE` on main.

**What Exists:**
- `schema_proposals` table for tracking proposals
- `/schema` command for user review
- Documentation says "NEVER modify schema on main branch directly"
- Dolt branching for safe changes

**What's Missing:**
- No database-level role restrictions (agents use same postgres superuser)
- No pre-execution check that blocks DDL on main branch
- No automated validation that DDL won't drop existing columns/data
- No rollback procedure documented if an agent DOES corrupt data

**Impact if not fixed:** One agent runs `ALTER TABLE DROP COLUMN` on main → data loss → no automatic recovery.

### GAP 6: No Data Deduplication

**The Problem:**
If user runs `/deep-research SaaS pricing` on Monday and again on Friday, both sessions re-fetch everything from scratch. The existing knowledge base data is ignored.

**What Exists:**
- `knowledge_entries` table with UNIQUE entry_id
- `platform_research_results` with session tracking
- `platform_scraped_assets` with url_scraped index
- `knowledge_base.py` search function

**What's Missing:**
- No pre-research dedup check: "Has this topic been researched in the last N days?"
- No freshness logic: "Data from 2 days ago is still valid; data from 30 days ago needs refresh"
- No incremental research: "Only fetch NEW data, merge with existing"
- Agents don't query `platform_research_results` before starting new research

**Impact if not fixed:** Wasted tokens, wasted time, potential inconsistency between old and new data.

---

## PART 4: DETAILED AGENT SWARM FLOWS

### 4.1 Flow A: Single Department Task

```
USER: "Write me 10 LinkedIn headlines for our SaaS product"

    ┌──────────────────────────────────┐
    │         CMO ORCHESTRATOR         │
    │  Step 1: Role = CMO             │
    │  Step 2: Category A (single)    │
    │  Step 3: Assumptions:           │
    │    - Platform: LinkedIn         │
    │    - Format: Headlines          │
    │    - Count: 10                  │
    │    - Tone: Unknown              │
    │  Step 4: Skip questions (clear) │
    │  Step 4.5: Inject context       │
    │    - Read brand-voice.md        │
    │    - Read what-works.md         │
    └──────────┬───────────────────────┘
               │
               ▼
    ┌──────────────────────────────────┐
    │  SUB-AGENT: copywriter (sonnet)  │
    │                                  │
    │  Receives:                       │
    │  ===INJECTED CONTEXT===          │
    │  [BRAND VOICE]: "Direct..."      │
    │  [HISTORICAL]: "Short headines   │
    │   outperform long by 2x..."      │
    │  ===END===                       │
    │                                  │
    │  Step 1: Read task               │
    │  Step 2: List assumptions        │
    │  Step 3: TOKEN+TRUTH CHECK       │
    │  Step 4: Research (WebSearch)    │
    │  Step 5: Create 10 headlines     │
    │  Step 6: Save to output/         │
    │  Step 7: Verify save             │
    │  Step 8: Report back             │
    └──────────┬───────────────────────┘
               │
               ▼
    ┌──────────────────────────────────┐
    │  SUB-AGENT: quality-judge        │
    │                                  │
    │  Step 1: Read deliverable        │
    │  Step 2: Score 6 criteria        │
    │  Step 3: Hallucination check     │
    │  Step 4: Write evaluation        │
    │  Step 5: Report verdict          │
    │                                  │
    │  Score: 87/100 → APPROVED        │
    └──────────┬───────────────────────┘
               │
               ▼
    ┌──────────────────────────────────┐
    │       DELIVER TO USER            │
    │  - 10 headlines                  │
    │  - Quality score: 87/100         │
    │  - File: output/content/...      │
    │  - Next: /social to distribute   │
    └──────────────────────────────────┘
               │
               ▼
    ┌──────────────────────────────────┐
    │       PERSISTENCE                │
    │  - activity-log.md (append)      │
    │  - what-works.md (if learned)    │
    │  - knowledge/learnings.jsonl     │
    │  - DB: log_activity() [optional] │
    └──────────────────────────────────┘
```

**Agents involved:** 2 (copywriter + quality-judge)
**Token budget:** ~3 file reads + 2-3 WebSearches
**Time estimate:** 2-4 minutes

---

### 4.2 Flow B: Multi-Department Campaign (Full Launch)

```
USER: "Launch a full marketing campaign for our AI productivity tool"

    ┌──────────────────────────────────────────────┐
    │              CMO ORCHESTRATOR                 │
    │  Step 1: Role = CMO                          │
    │  Step 2: Category C (Campaign Template)      │
    │  Step 3: Assumptions:                        │
    │    - Product: AI productivity tool           │
    │    - Campaign: Full launch                   │
    │    - Budget: Unknown                         │
    │    - Audience: Unknown                       │
    │  Step 4: AskUserQuestion:                    │
    │    Q1: Target audience?                      │
    │      [B2B / B2C / Developer / Enterprise]    │
    │    Q2: Budget range?                         │
    │      [$0-1K / $1K-5K / $5K-20K / $20K+]     │
    │    Q3: Priority channel?                     │
    │      [SEO / Social / Email / Paid Ads]       │
    │  Step 4.5: Read brand-kit ONCE               │
    │            Read what-works.md ONCE            │
    │            Read domain guides ONCE            │
    │            Format ===INJECTED CONTEXT===      │
    └──────────┬───────────────────────────────────┘
               │
    ═══════════╪═══════════════════════════════════
    WAVE 1:    │  INTELLIGENCE (All Parallel)
    ═══════════╪═══════════════════════════════════
               │
    ┌──────────┼──────────┬──────────────┐
    │          │          │              │
    ▼          ▼          ▼              ▼
┌────────┐ ┌────────┐ ┌────────┐ ┌────────────┐
│Research│ │SEO     │ │Platform│ │Platform    │
│Analyst │ │Special.│ │LinkedIn│ │Reddit      │
│(opus)  │ │(sonnet)│ │(sonnet)│ │(sonnet)    │
│        │ │        │ │        │ │            │
│Market  │ │Keyword │ │B2B     │ │Pain points │
│research│ │opport. │ │trends  │ │discussions │
│Compet. │ │SERP    │ │Content │ │Community   │
│analysis│ │analysis│ │patterns│ │feedback    │
└───┬────┘ └───┬────┘ └───┬────┘ └─────┬──────┘
    │          │          │             │
    │          │          │             │
    ├── output/research/competitive-analysis.md
    ├── output/reports/seo-audits/keyword-research.md
    ├── output/research/linkedin/trends.md
    └── output/research/reddit/pain-points.md

    ═══════════╤═══════════════════════════════════
    WAVE 2:    │  STRATEGY (Sequential)
    ═══════════╤═══════════════════════════════════
               │
               │ Orchestrator reads Wave 1 outputs
               │ Extracts executive summaries ONLY
               │ Injects as ===WAVE CONTEXT===
               │
               ▼
    ┌──────────────────────┐
    │  Strategy Planner    │
    │  (opus)              │
    │                      │
    │  ===INJECTED===      │
    │  [WAVE 1-Research]:  │
    │    5 key findings    │
    │  [WAVE 1-SEO]:       │
    │    Top 10 keywords   │
    │  [WAVE 1-LinkedIn]:  │
    │    B2B trends        │
    │  [BRAND VOICE]:...   │
    │  ===END===           │
    │                      │
    │  Creates:            │
    │  - Campaign strategy │
    │  - KPI framework     │
    │  - Channel allocation│
    │  - 90-day timeline   │
    └─────────┬────────────┘
              │
              ▼
    ┌──────────────────────┐
    │  Brand Creative Dir  │
    │  (opus)              │
    │                      │
    │  Receives strategy   │
    │  context injection   │
    │                      │
    │  Creates:            │
    │  - Messaging framewk │
    │  - Brand voice guide │
    │  - Creative brief    │
    └─────────┬────────────┘

    ═══════════╤═══════════════════════════════════
    WAVE 3:    │  EXECUTION (All Parallel)
    ═══════════╤═══════════════════════════════════
               │
    ┌──────────┼────────┬────────┬────────┬────────┬────────┐
    │          │        │        │        │        │        │
    ▼          ▼        ▼        ▼        ▼        ▼        ▼
┌──────┐ ┌──────┐ ┌──────┐ ┌──────┐ ┌──────┐ ┌──────┐ ┌──────┐
│Copy- │ │SEO   │ │Social│ │Email │ │Paid  │ │Out-  │ │Commu-│
│writer│ │Spec. │ │Media │ │Mktg  │ │Ads   │ │reach │ │nity  │
│sonnet│ │sonnet│ │sonnet│ │sonnet│ │sonnet│ │sonnet│ │haiku │
│      │ │      │ │      │ │      │ │      │ │      │ │      │
│Land- │ │Cont. │ │Post  │ │Welc. │ │Google│ │Press │ │Comm. │
│ing   │ │briefs│ │plan  │ │seq.  │ │Ads   │ │rel.  │ │plan  │
│page  │ │Tech  │ │Hash- │ │Nurt. │ │Meta  │ │Media │ │      │
│Ad    │ │check │ │tag   │ │seq.  │ │Ads   │ │pitch │ │      │
│copy  │ │list  │ │strat │ │Blast │ │Targ. │ │      │ │      │
│Blog  │ │      │ │      │ │      │ │      │ │      │ │      │
└──┬───┘ └──┬───┘ └──┬───┘ └──┬───┘ └──┬───┘ └──┬───┘ └──┬───┘
   │        │        │        │        │        │        │
   ALL receive Wave 1+2 executive summaries (injected)
   ALL save to output/{type}/YYYY-MM-DD-{type}-{desc}.md

    ═══════════╤═══════════════════════════════════
    WAVE 4:    │  QUALITY & OPTIMIZATION
    ═══════════╤═══════════════════════════════════
               │
    ┌──────────┼──────────┐
    │          │          │
    ▼          ▼          ▼
┌────────┐ ┌────────┐
│Funnel  │ │Quality │
│CRO     │ │Judge   │
│Spec.   │ │(sonnet)│
│(sonnet)│ │        │
│        │ │Scores  │
│CRO     │ │ALL     │
│audit   │ │outputs │
│A/B     │ │6 crit. │
│tests   │ │Halluc. │
│Funnel  │ │detect  │
│map     │ │        │
└───┬────┘ └───┬────┘
    │          │
    ▼          ▼
DELIVER TO USER
├── 20-30 deliverables across all channels
├── Quality scores for each
├── Campaign package in output/campaigns/
├── Activity logged, learnings recorded
└── Next steps suggested
```

**Agents involved:** 10-14 (depending on platform research scope)
**Total sub-agents spawned:** Up to 20+ (including platform agents)
**Token budget:** Wave 1 heavy (research), Waves 2-3 lean (injected context)
**Time estimate:** 15-30 minutes

---

### 4.3 Flow C: Deep Research (13 Platform Agents)

```
USER: "/deep-research AI productivity tools market"

    ┌──────────────────────────────────────────────┐
    │              CMO ORCHESTRATOR                 │
    │  Detects: Research intent                    │
    │  AskUserQuestion (multiSelect):              │
    │    "Which platforms to research?"             │
    │    [LinkedIn] [Twitter] [Reddit] [YouTube]   │
    │    [Instagram] [TikTok] [Pinterest]          │
    │    [Google Keywords] [Google Ads]             │
    │    [Facebook] [Quora] [Medium] [ProductHunt] │
    │                                              │
    │  User selects: All major (6 platforms)        │
    │                                              │
    │  Step 4.5: Load KB context                   │
    │    python knowledge_base.py context research  │
    │    --tags "ai productivity tools"             │
    └──────────┬───────────────────────────────────┘
               │
               │ Spawn 6 platform agents IN PARALLEL
               │ Each runs in background
               │
    ┌──────────┼──────────┬──────────┬──────────┬──────────┬──────────┐
    │          │          │          │          │          │          │
    ▼          ▼          ▼          ▼          ▼          ▼          ▼
┌────────┐┌────────┐┌────────┐┌────────┐┌────────┐┌────────┐
│🔗 LI  ││🐦 TW  ││🟠 RD  ││▶️ YT  ││🔎 GK  ││📸 IG  │
│LinkedIn││Twitter ││Reddit  ││YouTube ││Google  ││Insta-  │
│Agent   ││Agent   ││Agent   ││Agent   ││Keyword ││gram    │
│(sonnet)││(sonnet)││(sonnet)││(sonnet)││(sonnet)││(sonnet)│
│        ││        ││        ││        ││        ││        │
│Step 1: ││Step 1: ││Step 1: ││Step 1: ││Step 1: ││Step 1: │
│ Read   ││ Read   ││ Read   ││ Read   ││ Read   ││ Read   │
│Step 1.5││Step 1.5││Step 1.5││Step 1.5││Step 1.5││Step 1.5│
│ Check  ││ Check  ││ Check  ││ Check  ││ Check  ││ Check  │
│ inject ││ inject ││ inject ││ inject ││ inject ││ inject │
│Step 2: ││Step 2: ││Step 2: ││Step 2: ││Step 2: ││Step 2: │
│ 3-5    ││ 3-5    ││ 3-5    ││ 3-5    ││ 3-5    ││ 3-5   │
│ Web-   ││ Web-   ││ Web-   ││ Web-   ││ Web-   ││ Web-  │
│ Search ││ Search ││ Search ││ Search ││ Search ││ Search│
│Step 3: ││Step 3: ││Step 3: ││Step 3: ││Step 3: ││Step 3:│
│ Web-   ││ Web-   ││ Web-   ││ Web-   ││ Web-   ││ Web-  │
│ Fetch  ││ Fetch  ││ Fetch  ││ Fetch  ││ Fetch  ││ Fetch │
│Step 4: ││Step 4: ││Step 4: ││Step 4: ││Step 4: ││Step 4:│
│Extract ││Extract ││Extract ││Extract ││Extract ││Extrac │
│Step 5: ││Step 5: ││Step 5: ││Step 5: ││Step 5: ││Step 5:│
│ Write  ││ Write  ││ Write  ││ Write  ││ Write  ││ Write │
│Step 6: ││Step 6: ││Step 6: ││Step 6: ││Step 6: ││Step 6:│
│ Save   ││ Save   ││ Save   ││ Save   ││ Save   ││ Save  │
│Step 7: ││Step 7: ││Step 7: ││Step 7: ││Step 7: ││Step 7:│
│Report  ││Report  ││Report  ││Report  ││Report  ││Report │
└───┬────┘└───┬────┘└───┬────┘└───┬────┘└───┬────┘└───┬───┘
    │         │         │         │         │         │
    ▼         ▼         ▼         ▼         ▼         ▼
output/research/  output/research/  output/research/
linkedin/         twitter/          reddit/
  YYYY-MM-DD-       YYYY-MM-DD-       YYYY-MM-DD-
  linkedin-ai-      twitter-ai-       reddit-ai-
  productivity.md   productivity.md   productivity.md

    ═══════════════════════════════════════════════
    CONSOLIDATION PHASE
    ═══════════════════════════════════════════════

    ┌──────────────────────────────────────────────┐
    │  📊 Research Analyst (Research Lead Mode)     │
    │  (opus)                                      │
    │                                              │
    │  Step 1: Read ALL 6 platform files           │
    │  Step 2: Cross-reference themes              │
    │  Step 3: Rank by:                            │
    │    - Frequency (appeared on 2+ platforms)     │
    │    - Strategic value                         │
    │    - Actionability                           │
    │  Step 4: Map platform-specific variations    │
    │  Step 5: Identify content opportunities      │
    │  Step 6: Write consolidated report           │
    │  Step 7: Save to output/research/            │
    │          consolidated/                        │
    └──────────┬───────────────────────────────────┘
               │
               ▼
    ┌──────────────────────────────────────────────┐
    │  ⚖️ Quality Judge                             │
    │  Evaluates consolidated report               │
    │  Score: 91/100 → APPROVED                    │
    └──────────┬───────────────────────────────────┘
               │
               ▼
    ┌──────────────────────────────────────────────┐
    │  DELIVER + PERSIST                           │
    │  - 6 per-platform reports                    │
    │  - 1 consolidated cross-platform report      │
    │  - Quality score                             │
    │  - Logged to activity-log.md                 │
    │  - Saved to knowledge/learnings.jsonl        │
    │  - DB: platform_research_sessions [optional] │
    │  - DB: platform_research_results [optional]  │
    └──────────────────────────────────────────────┘
```

**Agents involved:** 7-14 (selected platforms + research lead + quality judge)
**Sub-agents per platform:** 1 (each does ONE platform thoroughly)
**Time estimate:** 10-20 minutes

---

## PART 5: RECOMMENDATIONS

### Recommendation 1: Add Hypothesis Validation Framework

**What to build:** Every marketing recommendation should carry a hypothesis structure.

**Proposed format for all deliverables:**

```markdown
### Recommendation: [Title]

**Hypothesis:** IF [action] THEN [expected result] BECAUSE [reasoning]
**Testability:** HIGH / MEDIUM / LOW
  - Metric: [what to measure]
  - Timeline: [when to evaluate]
  - Success criteria: [specific number]
**Confidence:** HIGH / MEDIUM / LOW
  - Based on: [sources]
**Financial Risk:** $0 / $100-500 / $500-2K / $2K-10K / $10K+
  - Budget required: [amount]
  - Reversibility: [can you undo this if it fails?]
**Priority:** P1 (act now) / P2 (act this week) / P3 (backlog)
```

**Where to implement:**
- Update all 12 department agent output format sections
- Update quality-judge to score hypothesis structure
- Add `hypothesis_score` to quality_evaluations table

### Recommendation 2: Implement KB-First Data Strategy

**What to build:** Before any WebSearch, agents should check existing knowledge.

**Proposed data priority (revised):**

```
1. ===INJECTED CONTEXT=== (if present, skip steps 2-3)
2. Knowledge base (JSONL + DB knowledge_entries)
   → python knowledge_base.py search "{topic}" --tags {tags}
   → SELECT * FROM knowledge_entries WHERE tags @> '["topic"]'
3. Previous research files (output/research/)
   → Check if topic was researched in last 7 days
4. Database (campaigns, learnings, tactics, templates)
5. WebSearch / WebFetch (only for NEW or STALE data)
6. Claude in Chrome (only for authenticated data)
```

**Freshness rules:**
- Data < 7 days old → Use as-is
- Data 7-30 days old → Use but flag as "[MAY BE STALE]"
- Data > 30 days old → Re-fetch, merge with existing

**Where to implement:**
- Add Step 3.7 (CHECK KNOWLEDGE BASE) to execution-protocol.md
- Update all 13 platform agents with KB-check before WebSearch
- Add dedup function to knowledge_base.py

### Recommendation 3: Add Financial Risk Scoring

**What to build:** Every recommendation that costs money gets a risk tag.

**Proposed risk levels:**

| Level | Cost Range | Quality Judge Action |
|-------|-----------|---------------------|
| ZERO | $0 (organic) | Normal scoring |
| LOW | $1-500 | Normal scoring |
| MEDIUM | $500-5K | Flag for user attention |
| HIGH | $5K-20K | Require extra evidence |
| CRITICAL | $20K+ | Auto-flag, require user confirmation |

**Where to implement:**
- Add `financial_risk` field to quality_evaluations table
- Update quality-judge to assess financial risk per recommendation
- Add risk classification to agent output templates

### Recommendation 4: Enforce Schema Safety

**What to build:** Database-level protection against accidental data loss.

**Options (in order of implementation effort):**

1. **Documentation enforcement** (current state, trust-based)
2. **Pre-DDL validation function** — Create a `validate_schema_change()` function that checks:
   - No DROP COLUMN on tables with data
   - No DROP TABLE without explicit backup
   - All ALTER TABLE ADD COLUMN have DEFAULT values
   - No TRUNCATE without explicit confirmation
3. **Read-only DB user for agents** — Create a `marketer_agent` role with INSERT/UPDATE/SELECT only. Only orchestrator or user has DDL permissions.

**Where to implement:**
- Add migration 003-schema-safety.sql
- Update database.md with safety procedures
- Update agent Database Access sections

### Recommendation 5: Implement Data Deduplication

**What to build:** Before researching, check if data already exists.

**Proposed dedup flow:**

```
BEFORE RESEARCH:
1. Query: SELECT * FROM platform_research_results
   WHERE platform_name = '{platform}'
   AND research_query ILIKE '%{topic}%'
   AND created_at > NOW() - INTERVAL '7 days';
2. IF results exist AND quality_score >= 75:
   → Use existing data, increment usage_count
   → Skip WebSearch entirely
3. IF results exist BUT older than 7 days:
   → Use as baseline, fetch ONLY updates
4. IF no results:
   → Full research (current behavior)
```

**Where to implement:**
- Add `check_existing_research()` function to DB
- Update deep-research command with dedup step
- Update platform agents with "check DB first" logic

### Recommendation 6: Per-Recommendation Confidence Tags

**What to build:** Inline confidence markers on each recommendation.

**Example:**

```markdown
## Recommendations

1. **Focus LinkedIn content on AI productivity tips** [CONFIDENCE: HIGH]
   - Based on: LinkedIn trending data (2,400 posts/week), 3 competitor analyses
   - Sources: WebSearch results from linkedin.com, competitor audit

2. **Launch TikTok short-form video series** [CONFIDENCE: MEDIUM]
   - Based on: TikTok trending data (general AI content trending)
   - Note: No direct competitor data for this specific niche [UNVERIFIED]

3. **Allocate 40% budget to Google Ads** [CONFIDENCE: LOW]
   - Based on: General industry benchmarks [UNVERIFIED]
   - Financial risk: HIGH ($2K-5K/month)
   - Recommendation: Run small test ($200) before full allocation
```

**Where to implement:**
- Update agent output format templates
- Update quality-judge to check for inline confidence tags
- Add deduction for missing per-item confidence

---

## PART 6: PRIORITIZED IMPLEMENTATION ROADMAP

| Priority | Change | Impact | Effort | Files to Modify |
|----------|--------|--------|--------|-----------------|
| **P1** | KB-first data strategy | Saves tokens + prevents stale data | Medium | execution-protocol, 13 platform agents, knowledge_base.py |
| **P1** | Per-recommendation confidence | Prevents blind trust in LOW confidence items | Medium | 12 department agents, quality-judge |
| **P1** | Financial risk scoring | Prevents money loss on unverified recommendations | Medium | quality-judge, output templates |
| **P2** | Hypothesis validation | Makes strategies testable and measurable | High | 12 department agents, quality-judge, DB schema |
| **P2** | Data deduplication | Saves tokens + time on repeated research | Medium | deep-research command, platform agents, DB function |
| **P3** | Schema safety enforcement | Prevents data loss from rogue DDL | Low | DB migration, database.md |

---

## PART 7: DATA FLOW — KNOWLEDGE BASE STRATEGY

### Current Flow (Web-First):

```
Agent receives task
    │
    ▼
Check output/ for previous work ─── (sometimes skipped)
    │
    ▼
WebSearch for data ◄─────────────── ALWAYS goes to web
    │
    ▼
WebFetch specific URLs
    │
    ▼
Create deliverable
    │
    ▼
Save to output/
    │
    ▼
Log to knowledge base ──────────── AFTER the fact (too late for dedup)
```

### Proposed Flow (KB-First):

```
Agent receives task
    │
    ▼
Step A: CHECK ===INJECTED CONTEXT=== ─── Use if present, skip B-C
    │
    ▼
Step B: SEARCH KNOWLEDGE BASE ────────── python knowledge_base.py search
    │                                     SELECT FROM knowledge_entries
    ├── Found (< 7 days old)?
    │   → Use existing data
    │   → INCREMENT usage_count
    │   → SKIP WebSearch
    │
    ├── Found (7-30 days old)?
    │   → Use as baseline
    │   → WebSearch for UPDATES ONLY
    │   → MERGE new + old
    │
    └── Not found?
        → Continue to Step C
    │
    ▼
Step C: CHECK PREVIOUS RESEARCH ──────── Read output/research/{platform}/
    │                                     Check platform_research_results
    ├── Found recent?
    │   → Use existing
    │
    └── Not found?
        → Continue to Step D
    │
    ▼
Step D: WEB RESEARCH ─────────────────── WebSearch + WebFetch (fresh data)
    │
    ▼
Step E: CREATE DELIVERABLE ───────────── With hypothesis structure
    │                                     With per-item confidence
    │                                     With financial risk tags
    │
    ▼
Step F: SAVE + INDEX ─────────────────── output/ files
    │                                     knowledge/ JSONL
    │                                     DB tables (if available)
    │                                     Dedup: update existing OR create new
    │
    ▼
Step G: QUALITY GATE ─────────────────── Quality Judge evaluation
    │                                     Hypothesis validation
    │                                     Financial risk check
    │                                     Confidence scoring
    │
    ▼
Step H: DELIVER + LEARN ──────────────── User gets deliverable
                                          System learns from outcome
```

---

## PART 8: SCHEMA MANAGEMENT BY AGENTS

### Current State (Safe but Trust-Based)

```
Agent needs new column
    │
    ▼
CREATE DOLT_BRANCH('schema/agent-description')
    │
    ▼
DOLT_CHECKOUT to branch
    │
    ▼
ALTER TABLE ... (on branch, NOT main)
    │
    ▼
DOLT_ADD + DOLT_COMMIT
    │
    ▼
DOLT_CHECKOUT back to main
    │
    ▼
INSERT INTO schema_proposals (branch, agent, DDL, reason)
    │
    ▼
User runs /schema → Reviews proposal
    │
    ├── APPROVE → DOLT_MERGE to main
    ├── REJECT → DOLT_BRANCH -d (delete branch)
    ├── VIEW DIFF → Show changes before deciding
    └── SKIP → Leave pending
```

### Dual-Purpose Database Strategy

```
PURPOSE 1: REFERENCE DATA
├── brand_profiles      ← Static brand identity
├── brand_voice         ← Communication guidelines
├── personas            ← Audience definitions
├── marketing_tactics   ← 216+ proven tactics (Scrapbook)
├── design_templates    ← 300+ Canva/Figma templates
└── campaigns           ← Campaign tracking

PURPOSE 2: KNOWLEDGE INDEX
├── knowledge_entries   ← JSONL mirror (dedup via entry_id UNIQUE)
├── learnings           ← What works / doesn't (searchable)
├── platform_research_results ← Already-fetched platform data
├── platform_scraped_assets   ← Already-downloaded URLs
├── activity_log        ← Full history of agent actions
└── content_library     ← Registry of all outputs (prevent re-creation)
```

### Protection Rules (Current + Recommended)

| Rule | Status | Description |
|------|--------|-------------|
| Never DDL on main | DOCUMENTED | In database.md, agents told to use branches |
| Proposal-based changes | IMPLEMENTED | schema_proposals table + /schema command |
| Dolt branching | IMPLEMENTED | Git-like branch → change → commit → merge |
| View diff before approve | IMPLEMENTED | /schema has "View Diff" option |
| Read-only agent role | NOT IMPLEMENTED | All agents use postgres superuser |
| Pre-DDL validation | NOT IMPLEMENTED | No automated check for destructive DDL |
| Automatic backup | NOT IMPLEMENTED | Dolt has history, but no explicit backup step |

---

## APPENDIX A: COMPLETE FILE INVENTORY

### Source of Truth (.claude/)
- 26 agent files in `.claude/agents/`
- 27 command files in `.claude/commands/`
- 5 skill directories in `.claude/skills/`
- 12 domain guides in `.claude/skills/10x-orchestrator/references/domains/`
- 12 reference files in `.claude/skills/10x-orchestrator/references/`

### Generated Files
- 26 OpenCode agents in `.opencode/agents/`
- 27 OpenCode commands in `.opencode/commands/`
- 26 Codex skills in `.agents/skills/`
- `.codex/config.toml`, `AGENTS.md`, `opencode.json`

### Database
- 3 init scripts in `db/init/`
- 1 migration in `db/migrations/`
- 2 import scripts in `db/import/`
- Helper scripts in `db/helpers/`

### Research Scripts
- `scripts/research/web_scraper.py`
- `scripts/research/image_generator.py`
- `scripts/research/knowledge_base.py`
- `scripts/research/config.py`

### Sync Scripts
- `scripts/sync-opencode.js`
- `scripts/sync-codex.js`

---

*Analysis completed: 2026-02-07*
*Developed by 10x.in*
