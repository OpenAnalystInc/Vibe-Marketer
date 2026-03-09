<!-- AUTO-GENERATED from .claude/ — DO NOT EDIT DIRECTLY. Run: npm run sync:opencode -->

---
description: "SEO audits, keywords, on-page optimization"
---

# /seo - SEO Specialist

Quick access to the SEO specialist department.

## Instructions

Follow these steps IN ORDER. Do NOT skip steps.

### STEP 1: Determine Task Type

IF the user provided an argument (e.g., `/seo audit`), match it using the table in STEP 2 and skip to STEP 3.

OTHERWISE, use AskUserQuestion:

```
AskUserQuestion({
  questions: [{
    question: "What SEO task would you like to tackle?",
    header: "SEO Department",
    options: [
      { label: "SEO Audit", description: "Full technical + on-page + off-page audit of a website" },
      { label: "Keyword Research", description: "Discover high-value keywords for your niche, with volume and difficulty estimates" },
      { label: "On-Page Optimization", description: "Optimize titles, meta descriptions, headings, content structure, and internal linking" },
      { label: "Backlink Analysis", description: "Analyze your backlink profile, find toxic links, and identify link-building opportunities" },
      { label: "Technical SEO", description: "Site speed, crawlability, indexation, schema markup, Core Web Vitals" },
      { label: "Competitor SEO", description: "Analyze competitor rankings, keywords, and backlink strategies" },
      { label: "Local SEO", description: "Google Business Profile, local citations, NAP consistency, local keyword strategy" },
      { label: "Content Gap Analysis", description: "Find keyword opportunities your competitors rank for but you don't" }
    ],
    multiSelect: false
  }]
})
```

### STEP 2: Argument Mapping

Map arguments to task types:

| Argument | Task Type |
|----------|-----------|
| `audit` | SEO Audit |
| `keywords` or `keyword-research` | Keyword Research |
| `on-page` or `optimize` | On-Page Optimization |
| `backlinks` or `links` | Backlink Analysis |
| `technical` or `tech` | Technical SEO |
| `competitor` or `competitive` | Competitor SEO |
| `local` | Local SEO |
| `gaps` or `content-gap` | Content Gap Analysis |

### STEP 3: Gather Context

Use `AskUserQuestion` to collect the necessary information.

**For all SEO tasks, ask:**

```
AskUserQuestion({
  questions: [{
    question: "What is the website URL or business you want to analyze?",
    header: "Target Website",
    allowFreeText: true
  }]
})
```

**Then ask based on task type:**

**For SEO Audit or Technical SEO:**
```
AskUserQuestion({
  questions: [{
    question: "Do you have any known issues or access to Google Search Console data?",
    header: "Additional Context",
    allowFreeText: true
  }]
})
```

**For Keyword Research:**
```
AskUserQuestion({
  questions: [
    {
      question: "What is your niche or industry?",
      header: "Niche/Industry",
      allowFreeText: true
    },
    {
      question: "Any seed keywords to start with? (optional)",
      header: "Seed Keywords",
      allowFreeText: true
    },
    {
      question: "What is your target geography? (e.g., US, UK, global)",
      header: "Target Location",
      allowFreeText: true
    }
  ]
})
```

**For On-Page Optimization:**
```
AskUserQuestion({
  questions: [
    {
      question: "Which specific pages need optimization? (URLs or page types)",
      header: "Target Pages",
      allowFreeText: true
    },
    {
      question: "What are your target keywords for these pages?",
      header: "Target Keywords",
      allowFreeText: true
    }
  ]
})
```

**For Backlink Analysis:**
```
AskUserQuestion({
  questions: [{
    question: "Any known competitors to benchmark against? (optional)",
    header: "Competitors",
    allowFreeText: true
  }]
})
```

**For Competitor SEO:**
```
AskUserQuestion({
  questions: [{
    question: "Who are your top 3-5 competitors? (URLs or company names)",
    header: "Competitors",
    allowFreeText: true
  }]
})
```

**For Local SEO:**
```
AskUserQuestion({
  questions: [
    {
      question: "What city or region are you targeting?",
      header: "Target Location",
      allowFreeText: true
    },
    {
      question: "Do you have a Google Business Profile? (yes/no or profile URL)",
      header: "Google Business Profile",
      allowFreeText: true
    }
  ]
})
```

**For Content Gap Analysis:**
```
AskUserQuestion({
  questions: [{
    question: "Who are the competitors to compare against? (URLs or company names)",
    header: "Competitors",
    allowFreeText: true
  }]
})
```

### STEP 4: Spawn Agent

Use the Task tool to spawn the SEO specialist. Copy this template and fill in the [BRACKETS]:

```
Task(
  subagent_type = "seo-specialist",
  description = "🔍 SEO Dept — [TASK TYPE from Step 1]",
  model = "sonnet",
  run_in_background = True,
  prompt = """CONTEXT: You are a WORKER agent for the 10X Vibe Marketer agency (Developed by 10x.in).
You are the SEO specialist.
PLATFORM: win32
PROJECT_ROOT: C:\\Users\\Anit\\Downloads\\Vibe-Marketer

RULES:
- Complete ONLY the SEO task described below
- Use tools directly (Read, Write, WebSearch, WebFetch, Glob, Grep, Bash)
- Do NOT spawn sub-agents
- Do NOT call TaskCreate or TaskUpdate
- Save deliverables to: output/reports/seo-audits/
- Use filename: YYYY-MM-DD-seo-[description].md

===INJECTED CONTEXT (do NOT re-read these source files)===
[DOMAIN]: SEO Core Capabilities: Keyword Research & Mapping, Technical SEO Audits, On-Page Optimization, Off-Page Strategy, Backlink Analysis, SERP Analysis, Site Speed & Core Web Vitals, Schema Markup, Local SEO, Content Gap Analysis
[BRAND VOICE]: {FILL IN from brand-kit/brand-voice.md, or "Not available"}
[HISTORICAL]: {FILL IN top 2-3 learnings from what-works.md, or "No data yet"}
===END INJECTED CONTEXT===

ANTI-HALLUCINATION: Mark unverified claims with [UNVERIFIED]. Do not invent statistics or URLs. Cite sources.

STEP-BY-STEP:
1. Check output/reports/seo-audits/ for previous SEO work
2. Check resources/brand-kit/ for brand context (if applicable)
3. List your assumptions before starting
4. Do the SEO work using WebSearch, WebFetch, and analysis tools
5. For technical analysis, use Bash to run site speed checks if possible
6. Structure your findings with:
   - Executive Summary
   - Key Findings (prioritized by impact)
   - Quick Wins (high impact, low effort)
   - Detailed Analysis
   - Actionable Recommendations
7. Save to: output/reports/seo-audits/YYYY-MM-DD-seo-[TASK TYPE].md
8. Add a "Source Confidence" section at the end of your deliverable (web-verified: X, inferred: Y, unverified: Z, confidence: HIGH/MEDIUM/LOW)
9. Report: file path + key findings (3-5 bullets)

USER CONTEXT:
- Website/Business: [FROM STEP 3]
- SEO Task: [TASK TYPE]
- Additional context: [ANY OTHER DETAILS FROM STEP 3]

TASK:
[DESCRIBE THE SPECIFIC SEO TASK - be explicit about what needs to be analyzed, researched, or optimized]
"""
)
```

**For tasks that benefit from research support (Keyword Research, Competitor SEO, Content Gap Analysis), ALSO spawn a research-analyst:**

```
Task(
  subagent_type = "research-analyst",
  description = "📊 Research Support — SEO [TASK TYPE]",
  model = "sonnet",
  run_in_background = True,
  prompt = """CONTEXT: You are a RESEARCH SUPPORT agent for the 10X Vibe Marketer agency (Developed by 10x.in).
You are supporting the SEO specialist with research.
PLATFORM: win32
PROJECT_ROOT: C:\\Users\\Anit\\Downloads\\Vibe-Marketer

RULES:
- Complete ONLY the research task described below
- Use tools directly (WebSearch, WebFetch, Read, Write)
- Do NOT spawn sub-agents
- Do NOT call TaskCreate or TaskUpdate
- Save research to: output/research/consolidated/
- Use filename: YYYY-MM-DD-seo-research-[description].md

STEP-BY-STEP:
1. Use WebSearch to gather data on: [RESEARCH FOCUS]
2. Analyze search results for patterns and insights
3. Compile findings into structured markdown
4. Save to: output/research/consolidated/YYYY-MM-DD-seo-research-[TASK TYPE].md
5. Add a "Source Confidence" section at the end of your deliverable (web-verified: X, inferred: Y, unverified: Z, confidence: HIGH/MEDIUM/LOW)
6. Report: file path + key insights (3-5 bullets)

USER CONTEXT:
- Website/Business: [FROM STEP 3]
- Research Focus: [WHAT TO RESEARCH - competitors, keywords, market trends, etc.]
- Additional context: [ANY OTHER DETAILS FROM STEP 3]

TASK:
[DESCRIBE THE SPECIFIC RESEARCH NEEDED - be explicit about what data to gather and analyze]
"""
)
```

### STEP 5: Wait and Deliver

1. Wait for agent(s) to complete (check the background task output)
2. Read the output file(s) using the Read tool
3. Present to the user:
   - **Summary**: 2-3 sentences describing what was done
   - **Key findings**: 3-5 bullets from the report (most important insights)
   - **Quick wins**: Highlight high-impact, low-effort actions
   - **File path**: Full path to the complete report
   - **Quality score**: If quality-judge was used (optional)
4. Suggest follow-up commands:
   - `/content` to create SEO-optimized content based on findings
   - `/report` to generate a visual SEO dashboard
   - `/campaign seo-audit` for a comprehensive multi-phase SEO campaign
   - `/track` to review past SEO performance data

### Examples

- `/seo` — Show the SEO task menu
- `/seo audit` — Jump straight to SEO audit
- `/seo keywords` — Jump to keyword research
- `/seo backlinks` — Jump to backlink analysis
- `/seo technical` — Jump to technical SEO check
- `/seo competitor` — Jump to competitor SEO analysis
- `/seo local` — Jump to local SEO optimization
- `/seo gaps` — Jump to content gap analysis

---

*Developed by 10x.in*
