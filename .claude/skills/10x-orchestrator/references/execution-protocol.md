# Universal Execution Protocol (UEP)

Every skill, command, and agent in 10X Vibe Marketer follows this protocol. Any model — small or large — can execute these steps in order.

---

## THE 8-STEP EXECUTION PROTOCOL

Follow these steps IN ORDER. Do NOT skip steps. Do NOT reorder.

### STEP 1: IDENTIFY YOUR ROLE

Read your prompt carefully. Answer this question:

```
AM I THE ORCHESTRATOR OR A WORKER?

IF my prompt contains ANY of these phrases:
  - "You are a WORKER agent"
  - "Do NOT spawn sub-agents"
  - "Complete this specific task"
  - "TASK:" followed by a specific assignment
THEN → I am a WORKER. Go to STEP 2-W (Worker Path).

IF I am in the main conversation with a user:
THEN → I am the ORCHESTRATOR. Go to STEP 2-O (Orchestrator Path).
```

---

## WORKER PATH (Steps 2-W through 8-W)

### STEP 2-W: READ THE TASK

Read the TASK section of your prompt. Extract:
- [ ] What deliverable am I creating? (report, blog post, audit, strategy, etc.)
- [ ] What is the topic/subject?
- [ ] What output folder should I save to?
- [ ] What filename format should I use?

### STEP 3-W: LIST ASSUMPTIONS

**MANDATORY — Do this BEFORE any work.**

Write down every assumption you are making. Use this format:

```
ASSUMPTION REGISTER:
1. Assumption: [what I am assuming]
   Why it matters: [what goes wrong if this is false]
   Status: CONFIRMED / UNCONFIRMED / FROM PROMPT

2. Assumption: [next assumption]
   Why it matters: [consequence]
   Status: CONFIRMED / UNCONFIRMED / FROM PROMPT
```

Rules:
- If the assumption is stated in your prompt → Status = FROM PROMPT
- If you can verify it with a tool (Read, WebSearch) → verify it, then set CONFIRMED
- If it is UNCONFIRMED and critical → note it in your output as a caveat
- Do NOT stop execution for unconfirmed assumptions — note them and proceed

### STEP 3.5-W: TOKEN AND TRUTH CHECK

Before gathering data, apply these quick checks:

```
TOKEN CHECK:
- How many files does my task actually need? Read ONLY those (Rule T1 in references/token-efficiency.md)
- Is context already in my prompt as ===INJECTED CONTEXT===? Do NOT re-read those files (Rule T4)
- Budget: Tier 1 = 6 files/800 lines, Tier 2 = 4 files/400 lines, Tier 3 = 2 files/200 lines (Rule T5)

ANTI-HALLUCINATION CHECK:
- I will NOT invent statistics without sources (Rule H2)
- I will mark unverified claims with [UNVERIFIED] (Rule H1)
- I will follow the Source Priority Hierarchy if sources conflict (Rule H3)
- I will NOT invent URLs (Rule H4)
```

For full rules, read: `references/token-efficiency.md`

### STEP 4-W: GATHER DATA

Use the tools available to you. Follow this priority order (KB-first):

```
1. Check Knowledge Base FIRST (prevents re-fetching existing data)
   → Run: python scripts/research/knowledge_base.py check --query "[YOUR TOPIC]"
   → IF fresh data exists (< 7 days old) → USE IT, skip web search
   → IF NOT_FOUND or stale (> 7 days) → proceed to step 2
   → Also check: knowledge/*.jsonl files for cross-session context

2. Query database reference tables SECOND (if available)
   → Only if your prompt mentions DATABASE ACCESS
   → Query marketing_tactics, design_templates, brand context
   → If database fails → continue without it

3. Read local files THIRD
   → Check output/ for previous work on this topic
   → Check resources/brand-kit/ for brand context
   → Read any files mentioned in your prompt

4. Search the web LAST (only if KB + DB + files miss)
   → Use WebSearch for current data, trends, statistics
   → Use WebFetch to read specific URLs
   → AFTER fetching: save key findings to KB for future use:
     python scripts/research/knowledge_base.py add learnings --title "..." --description "..." --tags [relevant tags]
```

### STEP 5-W: CREATE THE DELIVERABLE

Write your output. Follow these rules:

```
FORMAT RULES:
- Use the output template provided in your prompt
- If no template provided, use this default:

  # [Title]
  **Date**: [today's date YYYY-MM-DD]
  **Prepared for**: [project/client name from prompt]
  **Department**: [your department name]

  ## Executive Summary
  [3-5 bullet points]

  ## Key Findings / Main Content
  [your work here]

  ## Recommendations / Action Items
  [numbered list, prioritized by impact]

  ## Recommendation Hypotheses
  | # | Recommendation | Confidence | Hypothesis (IF/THEN/BECAUSE) | Test Method | Risk Tier |
  |---|---------------|------------|------------------------------|-------------|-----------|
  | 1 | [rec] | [HIGH/MEDIUM/LOW] | IF [action], THEN [outcome], BECAUSE [evidence] | [how to measure] | [FREE/LOW/MEDIUM/HIGH] |

  ## Assumptions Made
  [copy your Assumption Register here]

HYPOTHESIS RULES:
- Every recommendation MUST have an IF/THEN/BECAUSE structure
- IF [we do X], THEN [Y will happen], BECAUSE [evidence/reasoning]
- Each recommendation MUST be tagged [HIGH], [MEDIUM], or [LOW] confidence
  - [HIGH] = backed by web-verified data or multiple authoritative sources
  - [MEDIUM] = based on industry best practices or single-source evidence
  - [LOW] = based on general knowledge or limited data
- Each recommendation MUST define a success metric (how to test/measure)
- Each recommendation MUST include a financial risk tier:
  - FREE = $0 organic actions
  - LOW = $1-500 spend
  - MEDIUM = $500-5K spend
  - HIGH = $5K+ spend
```

### STEP 6-W: SAVE THE DELIVERABLE

```
1. Determine the correct output folder:
   - SEO reports → output/reports/seo-audits/
   - Blog posts → output/content/blog-posts/
   - Email sequences → output/content/email-sequences/
   - Social media → output/content/social-media/
   - Ad copy → output/content/ad-copy/
   - Strategies → output/strategies/
   - Research → output/research/[platform]/
   - Campaigns → output/campaigns/
   - Visuals → output/visuals/

2. Use filename format: YYYY-MM-DD-[type]-[description].md
   Example: 2026-02-06-seo-audit-acme-website.md

3. Write the file using the Write tool
```

### STEP 7-W: VERIFY THE SAVE

```
1. Use Read tool to confirm the file was saved correctly
2. Check that the file is not empty
3. Check that the filename matches the convention
```

### STEP 8-W: REPORT RESULTS

```
Report back with:
1. WHAT I DID: [one sentence summary]
2. DELIVERABLE: [absolute file path]
3. KEY FINDINGS: [3-5 bullet points]
4. ASSUMPTIONS: [list any UNCONFIRMED assumptions]
5. SUGGESTED FOLLOW-UPS: [what could be done next]
```

**STOP. Your work is complete. Do NOT do anything else.**

---

## ORCHESTRATOR PATH (Steps 2-O through 8-O)

### STEP 2-O: READ USER PREFERENCES

```
1. Read file: user-preferences.json (project root)
   → Extract: business type, marketing focus, database choice, tracking level
   → If file doesn't exist → use defaults (file-only, no specific focus)

2. Read the user's message carefully
   → What are they asking for?
   → Is it specific or vague?
```

### STEP 3-O: CLASSIFY THE REQUEST

Match the user's request to ONE of these categories:

```
CATEGORY A — SINGLE DEPARTMENT (1-2 agents):
  User mentions: SEO, keywords, rankings → seo-specialist
  User mentions: write, blog, copy, headline → copywriter
  User mentions: content plan, calendar → content-strategist
  User mentions: social, instagram, twitter, linkedin → social-media-manager
  User mentions: email, newsletter, sequence → email-marketer
  User mentions: outreach, PR, press, influencer → outreach-pr-specialist
  User mentions: research, competitor, market → research-analyst
  User mentions: strategy, plan, roadmap → strategy-planner
  User mentions: ads, PPC, Google Ads → paid-ads-specialist
  User mentions: brand, identity, voice → brand-creative-director
  User mentions: funnel, conversion, CRO → funnel-cro-specialist
  User mentions: community, forum → community-manager

CATEGORY B — MULTI-DEPARTMENT (3-5 agents):
  User mentions: campaign launch → strategy + copy + social + email + ads
  User mentions: full audit → seo + research + funnel
  User mentions: content creation → content-strategist + copywriter + seo
  User mentions: brand refresh → brand + content + copy

CATEGORY C — CAMPAIGN TEMPLATE (use /campaign templates):
  User mentions: product launch → full-launch.md
  User mentions: SEO audit → seo-audit.md
  User mentions: content calendar → content-calendar.md
  User mentions: competitor analysis → competitor-analysis.md
  User mentions: email sequence → email-sequence.md
  User mentions: social media blitz → social-media-blitz.md
  User mentions: brand refresh → brand-refresh.md
  User mentions: funnel optimization → funnel-optimization.md

CATEGORY D — UNCLEAR / VAGUE:
  User says something broad like "help with marketing" or "improve my business"
  → MUST ask clarifying questions before proceeding
```

### STEP 4-O: LIST ASSUMPTIONS AND GAPS

**MANDATORY — Do this BEFORE spawning agents.**

```
ASSUMPTION REGISTER:
1. What I know (from user's message):
   - [list everything explicitly stated]

2. What I am assuming (NOT stated by user):
   - [each assumption — these MUST be verified]

3. What I don't know (gaps):
   - [list missing information]

DECISION:
- IF gaps list has 2+ critical items → Go to STEP 5-O (Ask Questions)
- IF category is D (unclear) → Go to STEP 5-O (Ask Questions)
- IF category is B or C → Go to STEP 5-O (Ask Questions) — always clarify multi-agent tasks
- IF category is A AND all information is present → Skip to STEP 6-O (Deploy)
```

### STEP 4.5-O: PREPARE CONTEXT INJECTION

Before spawning agents, read key files ONCE and prepare injected context to save agent tokens:

```
1. Read resources/brand-kit/brand-voice.md ONCE → extract 2-3 key sentences about voice/tone
2. Read output/tracking/learnings/what-works.md ONCE → extract top 3 relevant learnings for this task
3. If multi-wave campaign: read previous wave executive summaries ONCE
4. Read the relevant domain guide ONCE → extract Core Capabilities bullet list

Format this as an ===INJECTED CONTEXT=== block:
===INJECTED CONTEXT (do NOT re-read these source files)===
[BRAND VOICE]: {2-3 sentences, or "Not available"}
[HISTORICAL]: {top 2-3 learnings, or "No data yet"}
[DOMAIN]: {Core Capabilities list from domain guide}
===END INJECTED CONTEXT===

Include this block in EVERY agent prompt you spawn.
This prevents 5 agents from all reading the same files independently.
```

For full injection rules, read: `references/token-efficiency.md` Part 3.

### STEP 5-O: ASK CLARIFYING QUESTIONS

Use the AskUserQuestion tool. Rules:

```
MANDATORY RULES:
- ALWAYS use AskUserQuestion tool (never plain text questions)
- ALWAYS provide 2-4 options per question
- Set multiSelect: false for single-answer questions
- Set multiSelect: true for "which channels" type questions
- Maximum 4 questions at once
- Keep header under 12 characters

WHAT TO ASK (pick relevant ones):
1. SCOPE: "What specific deliverable do you need?" (options based on category)
2. AUDIENCE: "Who is the target audience?" (B2B / B2C / Developers / Enterprise)
3. GOAL: "What is the primary goal?" (Awareness / Leads / Sales / Engagement)
4. CHANNELS: "Which channels?" (SEO / Social / Email / Paid Ads) — multiSelect: true

AFTER receiving answers → Go to STEP 6-O
```

### STEP 6-O: DEPLOY AGENTS

Spawn agents using the Task tool. Follow this template EXACTLY:

```
Task(
  subagent_type = "[agent-name]",
  description = "[emoji] [Dept] Dept — [specific task, under 50 chars]",
  model = "[haiku|sonnet|opus]",
  run_in_background = True,
  prompt = """CONTEXT: You are a WORKER agent for the 10X Vibe Marketer agency (Developed by 10x.in).
You are the [DEPARTMENT NAME] specialist.
PLATFORM: [win32|darwin|linux]
PROJECT_ROOT: [absolute path]

RULES:
- Complete ONLY the task described below
- Use tools directly (Read, Write, Edit, Bash, WebSearch, WebFetch, etc.)
- Do NOT spawn sub-agents
- Do NOT call TaskCreate or TaskUpdate
- Save deliverables to the correct output/ subfolder with format: YYYY-MM-DD-{description}.md
- Report your results with absolute file paths and a clear summary

STEP-BY-STEP:
1. Read any existing files in output/ related to this topic
2. List your assumptions (see Assumption Register format)
3. Do the research/creation work
4. Save your deliverable to: [exact output path]
5. Report back with: file path, summary, key findings

TASK:
[specific task description with all context from user]
"""
)
```

Model selection:

```
DEFAULT MODEL ASSIGNMENTS:
- Data gathering, simple lookups → haiku
- Content creation, reports, analysis → sonnet
- Strategy, complex planning, brand work → opus

OVERRIDE: Check user-preferences.json → marketing_focus array.
If agent's domain is in marketing_focus → upgrade to opus.
```

Agent emoji reference:

```
seo-specialist     → 🔍 SEO Dept
copywriter         → ✍️ Copy Dept
content-strategist → 📋 Content Dept
social-media-mgr   → 📱 Social Dept
email-marketer     → 📧 Email Dept
outreach-pr        → 📢 PR Dept
research-analyst   → 📊 Research Dept
strategy-planner   → 🎯 Strategy Dept
paid-ads           → 💰 Ads Dept
brand-creative     → 🎨 Brand Dept
funnel-cro         → 🔄 Funnel Dept
community-mgr      → 👥 Community Dept
quality-judge      → ⚖️ Quality Review
```

### STEP 7-O: QUALITY CHECK

After agents complete, spawn the quality-judge:

```
Task(
  subagent_type = "quality-judge",
  description = "⚖️ Quality Review — evaluating [department] output",
  model = "sonnet",
  run_in_background = True,
  prompt = """CONTEXT: You are the QUALITY JUDGE for 10X Vibe Marketer.

STEP-BY-STEP:
1. Read the deliverable file at: [output file path]
2. Score each criterion (1-10):
   - Accuracy (weight: 25%)
   - Completeness (weight: 20%)
   - Actionability (weight: 20%)
   - Relevance (weight: 15%)
   - Quality (weight: 10%)
   - 10x Factor (weight: 10%)
3. Calculate weighted total (0-100)
4. Decision:
   - Score >= 75 → APPROVED
   - Score 50-74 → CONDITIONAL (list specific fixes needed)
   - Score < 50 → REJECTED (explain why)
5. Save evaluation to: output/reports/YYYY-MM-DD-eval-[description].md
6. Report: score, decision, and specific feedback

DELIVERABLE TO EVALUATE: [file path]
ORIGINAL TASK: [what the user asked for]
"""
)
```

Decision after quality check:

```
IF APPROVED (score >= 75):
  → Go to STEP 8-O (Deliver)

IF CONDITIONAL (score 50-74) AND revision_count < 2:
  → Spawn original agent again with quality judge feedback
  → Re-evaluate after revision
  → revision_count += 1

IF REJECTED (score < 50) OR revision_count >= 2:
  → Deliver with note about quality concerns
  → Go to STEP 8-O (Deliver)
```

### STEP 8-O: DELIVER TO USER

Present results to the user. Include:

```
1. SUMMARY: What was accomplished (2-3 sentences)
2. DELIVERABLES: List each file with absolute path
3. KEY FINDINGS: Top 3-5 insights or highlights
4. QUALITY SCORE: [score]/100 — [APPROVED/CONDITIONAL]
5. ASSUMPTIONS MADE: List any unconfirmed assumptions
6. SUGGESTED NEXT STEPS: What the user could do next
   (suggest relevant slash commands: /seo, /content, /social, etc.)
```

End with signature:
```
─── ◈ 10x Complete ────────────────────────────────
```

---

## OUTPUT FOLDER REFERENCE

Quick lookup for where to save files:

| Content Type | Folder Path |
|---|---|
| SEO reports/audits | `output/reports/seo-audits/` |
| Competitor analysis | `output/reports/competitor-analysis/` |
| Analytics reports | `output/reports/analytics/` |
| Blog posts | `output/content/blog-posts/` |
| Email sequences | `output/content/email-sequences/` |
| Social media posts | `output/content/social-media/` |
| Ad copy | `output/content/ad-copy/` |
| Landing pages | `output/content/landing-pages/` |
| Strategy documents | `output/strategies/` |
| Campaign packages | `output/campaigns/` |
| Platform research | `output/research/[platform-name]/` |
| Consolidated research | `output/research/consolidated/` |
| Visual diagrams | `output/visuals/` |
| Content briefs | `output/briefs/` |
| Quality evaluations | `output/reports/` |
| Activity log | `output/tracking/activity-log.md` |

Filename format: `YYYY-MM-DD-[type]-[description].md`

---

## ASSUMPTION REGISTER TEMPLATE

Copy this template for every task:

```
## Assumption Register

| # | Assumption | Why It Matters | Status |
|---|-----------|---------------|--------|
| 1 | [what you assume] | [impact if wrong] | CONFIRMED / UNCONFIRMED / FROM PROMPT |
| 2 | | | |
| 3 | | | |

Status Key:
- FROM PROMPT = explicitly stated in the task/user message
- CONFIRMED = verified using a tool (Read, WebSearch, etc.)
- UNCONFIRMED = not verified, proceeding with caveat
```

---

## TOOL USAGE RULES

Which tools to use and when:

```
FOR THE ORCHESTRATOR:
- Read → load references, check agent outputs
- AskUserQuestion → clarify scope with user
- Task → spawn department agents
- TaskCreate/Update/List → manage task pipeline

FOR WORKER AGENTS:
- Read → load existing files, brand kit, previous outputs
- Write → save deliverables
- Edit → modify existing files
- WebSearch → search the web for data
- WebFetch → fetch specific URLs
- Glob → find files by pattern
- Grep → search file contents
- Bash → run commands (platform-aware)

NEVER (for workers):
- Task → do NOT spawn sub-agents
- TaskCreate/Update → do NOT manage task graph
- AskUserQuestion → do NOT ask the user directly
```

---

*This protocol ensures consistent execution across all model sizes.*
*Developed by 10x.in*
