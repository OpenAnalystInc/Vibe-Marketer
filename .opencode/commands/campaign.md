<!-- AUTO-GENERATED from .claude/ — DO NOT EDIT DIRECTLY. Run: npm run sync:opencode -->

---
description: "Launch structured marketing campaign templates"
---

# /campaign - Launch Marketing Campaign Templates

Browse and launch pre-built marketing campaign templates.

## Instructions

Follow these steps IN ORDER. Do NOT skip steps.

### STEP 1: Select a Campaign Template

IF the user provided an argument (e.g., `/campaign full-launch` or `/campaign 3`), match it using the table below and skip to STEP 2.

OTHERWISE, use AskUserQuestion:

```
AskUserQuestion({
  questions: [{
    question: "Which campaign template would you like to launch?",
    header: "Campaign",
    options: [
      { label: "Full Product Launch", description: "End-to-end launch: research, strategy, content, distribution, optimization" },
      { label: "SEO Audit", description: "Technical + content + competitor SEO analysis with action plan" },
      { label: "Content Calendar", description: "Monthly content calendar with strategy, planning, and briefs" },
      { label: "Competitor Analysis", description: "Deep competitor research with positioning and counter-strategy" }
    ],
    multiSelect: false
  }]
})
```

If none selected, show second set:

```
AskUserQuestion({
  questions: [{
    question: "Or choose from these campaign types:",
    header: "More Options",
    options: [
      { label: "Email Sequence", description: "Multi-step email campaign: strategy, copy, optimization" },
      { label: "Social Media Blitz", description: "Multi-platform social campaign with scheduling" },
      { label: "Brand Refresh", description: "Brand identity overhaul: audit, voice, messaging, guidelines" },
      { label: "Funnel Optimization", description: "Conversion funnel audit with A/B test recommendations" }
    ],
    multiSelect: false
  }]
})
```

### Template Mapping

| Selection | Template File |
|---|---|
| Full Product Launch / full-launch / 1 | `.claude/skills/10x-campaigns/templates/full-launch.md` |
| SEO Audit / seo-audit / 2 | `.claude/skills/10x-campaigns/templates/seo-audit.md` |
| Content Calendar / content-calendar / 3 | `.claude/skills/10x-campaigns/templates/content-calendar.md` |
| Competitor Analysis / competitor-analysis / 4 | `.claude/skills/10x-campaigns/templates/competitor-analysis.md` |
| Email Sequence / email-sequence / 5 | `.claude/skills/10x-campaigns/templates/email-sequence.md` |
| Social Media Blitz / social-media-blitz / 6 | `.claude/skills/10x-campaigns/templates/social-media-blitz.md` |
| Brand Refresh / brand-refresh / 7 | `.claude/skills/10x-campaigns/templates/brand-refresh.md` |
| Funnel Optimization / funnel-optimization / 8 | `.claude/skills/10x-campaigns/templates/funnel-optimization.md` |

### STEP 2: Gather Campaign Brief

Use AskUserQuestion to collect context:

```
AskUserQuestion({
  questions: [
    {
      question: "What is the product/service/brand this campaign is for?",
      header: "Product",
      options: [
        { label: "SaaS Product", description: "Software as a Service" },
        { label: "E-commerce", description: "Online store or physical products" },
        { label: "Agency/Service", description: "Professional services" },
        { label: "Other", description: "I'll describe it" }
      ],
      multiSelect: false
    },
    {
      question: "Who is the target audience?",
      header: "Audience",
      options: [
        { label: "B2B", description: "Business decision makers" },
        { label: "B2C", description: "End consumers" },
        { label: "Developers", description: "Technical audience" },
        { label: "Enterprise", description: "Large organizations" }
      ],
      multiSelect: false
    }
  ]
})
```

### STEP 3: Load and Execute Template

1. Read the template file using the Read tool:
   `Read: .claude/skills/10x-campaigns/templates/[template-name].md`

2. Parse the template to identify:
   - How many phases
   - Which agents are assigned to each phase
   - What each phase produces
   - Dependencies between phases

3. Execute PHASE BY PHASE:

**Phase 1 — Spawn all Phase 1 agents in parallel:**
```
Task(
  subagent_type = "[agent from template]",
  description = "[emoji] [Dept] Dept — Phase 1: [task]",
  model = "sonnet",
  run_in_background = True,
  prompt = """CONTEXT: You are a WORKER agent for the 10X Vibe Marketer agency (Developed by 10x.in).
You are the [DEPARTMENT] specialist.
PLATFORM: win32
PROJECT_ROOT: C:\\Users\\Anit\\Downloads\\Vibe-Marketer

RULES:
- Complete ONLY the task described below
- Use tools directly (Read, Write, WebSearch, WebFetch, etc.)
- Do NOT spawn sub-agents or call TaskCreate/TaskUpdate
- Save to: output/campaigns/[campaign-name]/
- Filename: YYYY-MM-DD-phase1-[task].md

===INJECTED CONTEXT (do NOT re-read these source files)===
[DOMAIN]: Campaign Core Capabilities: Product Launch, SEO Audit, Content Calendar, Competitor Analysis, Email Sequence, Social Media Blitz, Brand Refresh, Funnel Optimization
[BRAND VOICE]: {FILL IN from brand-kit/brand-voice.md, or "Not available"}
[HISTORICAL]: {FILL IN top 2-3 learnings from what-works.md, or "No data yet"}
===END INJECTED CONTEXT===

ANTI-HALLUCINATION: Mark unverified claims with [UNVERIFIED]. Do not invent statistics or URLs. Cite sources.

STEP-BY-STEP:
1. Read resources/brand-kit/ for brand context
2. List assumptions before starting
3. Do the work
4. Save deliverable
5. Add a "Source Confidence" section at the end of your deliverable (web-verified: X, inferred: Y, unverified: Z, confidence: HIGH/MEDIUM/LOW)
6. Report: file path + summary

CAMPAIGN: [campaign name]
PHASE: 1 of [total]
TASK: [specific task from template]
USER CONTEXT: [product, audience, goals from Step 2]
"""
)
```

4. Wait for Phase 1 agents to complete
5. Read Phase 1 outputs
6. Spawn Phase 2 agents with Phase 1 context injected
7. Repeat for all phases

**Final Phase — Quality Check:**
```
Task(
  subagent_type = "quality-judge",
  description = "⚖️ Quality Review — campaign deliverables",
  model = "sonnet",
  run_in_background = True,
  prompt = """CONTEXT: You are the QUALITY JUDGE for 10X Vibe Marketer.

STEP-BY-STEP:
1. Read ALL deliverable files in output/campaigns/[campaign-name]/
2. Score each criterion (0-10): Accuracy, Completeness, Actionability, Relevance, Quality, 10x Factor
3. Calculate weighted total (0-100)
4. Verdict: APPROVED (>=75), CONDITIONAL (50-74), REJECTED (<50)
5. Save to: output/campaigns/[campaign-name]/evaluation.md
6. Report: score + verdict + top issues

CAMPAIGN FILES: [list all output file paths]
ORIGINAL BRIEF: [user's campaign brief]
"""
)
```

### STEP 4: Deliver Results

Present to user:
1. Campaign summary with all phases completed
2. List all deliverable files with absolute paths
3. Quality score and verdict
4. Suggested next steps

### Examples

- `/campaign` — Browse all templates
- `/campaign full-launch` — Jump to Full Product Launch
- `/campaign seo-audit` — Run an SEO audit campaign
- `/campaign content-calendar` — Plan a month of content
- `/campaign 5` — Jump to Email Sequence

---

*Developed by 10x.in*
