<!-- AUTO-GENERATED from .claude/ — DO NOT EDIT DIRECTLY. Run: npm run sync:opencode -->

---
description: "Run marketing audits — SEO, content, competitor, full"
---

# /audit - Run Marketing Audits

Run focused marketing audits to assess performance and identify improvements.

## Instructions

Follow these steps IN ORDER. Do NOT skip steps.

### STEP 1: Select Audit Type

IF the user provided an argument (e.g., `/audit seo`), match it below and skip to STEP 2.

OTHERWISE, use AskUserQuestion:

```
AskUserQuestion({
  questions: [{
    question: "What type of marketing audit do you want to run?",
    header: "Audit Type",
    options: [
      { label: "SEO Audit", description: "Technical SEO, on-page, content, backlinks, keyword analysis" },
      { label: "Content Audit", description: "Content inventory, performance scoring, gap analysis" },
      { label: "Competitor Audit", description: "Competitive landscape, positioning, channel comparison" },
      { label: "Full Marketing Audit", description: "All three audits combined into one assessment" }
    ],
    multiSelect: false
  }]
})
```

### Argument Mapping

| Argument | Audit Type |
|---|---|
| `seo` or `technical` | SEO Audit |
| `content` | Content Audit |
| `competitor` or `competitive` | Competitor Audit |
| `full` or `all` | Full Marketing Audit |

### STEP 2: Gather Context

```
AskUserQuestion({
  questions: [
    {
      question: "What is the website or business to audit?",
      header: "Target",
      options: [
        { label: "I have a URL", description: "I'll provide the website URL" },
        { label: "Describe business", description: "I'll describe the business" }
      ],
      multiSelect: false
    },
    {
      question: "What industry or niche is this in?",
      header: "Industry",
      options: [
        { label: "SaaS / Tech", description: "Software and technology" },
        { label: "E-commerce", description: "Online retail" },
        { label: "Professional Services", description: "Agency, consulting, etc." },
        { label: "Other", description: "I'll specify" }
      ],
      multiSelect: false
    }
  ]
})
```

### STEP 3: Spawn Audit Agents

Based on audit type, spawn the right agents:

#### For SEO Audit:

```
Task(
  subagent_type = "seo-specialist",
  description = "🔍 SEO Dept — full SEO audit",
  model = "sonnet",
  run_in_background = True,
  prompt = """CONTEXT: You are a WORKER agent for the 10X Vibe Marketer agency (Developed by 10x.in).
You are the SEO specialist.
PLATFORM: win32
PROJECT_ROOT: C:\\Users\\Anit\\Downloads\\Vibe-Marketer

RULES:
- Complete ONLY the SEO audit task below
- Use tools directly (Read, Write, WebSearch, WebFetch)
- Do NOT spawn sub-agents or call TaskCreate/TaskUpdate
- Save to: output/reports/seo-audits/

===INJECTED CONTEXT (do NOT re-read these source files)===
[DOMAIN]: Audit Core Capabilities: SEO Audit, Content Audit, Competitor Audit, Full Marketing Audit, Technical Analysis, Gap Analysis, Performance Assessment, Recommendations Prioritization
[BRAND VOICE]: {FILL IN from brand-kit/brand-voice.md, or "Not available"}
[HISTORICAL]: {FILL IN top 2-3 learnings from what-works.md, or "No data yet"}
===END INJECTED CONTEXT===

ANTI-HALLUCINATION: Mark unverified claims with [UNVERIFIED]. Do not invent statistics or URLs. Cite sources.

STEP-BY-STEP:
1. Check output/reports/seo-audits/ for previous audits
2. Use WebSearch to analyze the target website
3. Assess: technical SEO, on-page optimization, content quality, backlink profile
4. Prioritize findings by impact (high/medium/low) and effort
5. Save to: output/reports/seo-audits/YYYY-MM-DD-seo-audit.md
6. Add a "Source Confidence" section at the end of your deliverable (web-verified: X, inferred: Y, unverified: Z, confidence: HIGH/MEDIUM/LOW)
7. Report: file path + top 5 findings

TARGET: [website/business from Step 2]
INDUSTRY: [industry from Step 2]

TASK: Conduct a comprehensive SEO audit covering technical health, on-page optimization, content analysis, keyword opportunities, and backlink profile. Prioritize all recommendations by impact and effort.
"""
)
```

#### For Content Audit:

```
Task(
  subagent_type = "content-strategist",
  description = "📋 Content Dept — content audit",
  model = "sonnet",
  run_in_background = True,
  prompt = """CONTEXT: You are a WORKER agent for the 10X Vibe Marketer agency (Developed by 10x.in).
You are the Content Strategist.
PLATFORM: win32
PROJECT_ROOT: C:\\Users\\Anit\\Downloads\\Vibe-Marketer

RULES:
- Complete ONLY the content audit task below
- Save to: output/reports/

===INJECTED CONTEXT (do NOT re-read these source files)===
[DOMAIN]: Audit Core Capabilities: SEO Audit, Content Audit, Competitor Audit, Full Marketing Audit, Technical Analysis, Gap Analysis, Performance Assessment, Recommendations Prioritization
[BRAND VOICE]: {FILL IN from brand-kit/brand-voice.md, or "Not available"}
[HISTORICAL]: {FILL IN top 2-3 learnings from what-works.md, or "No data yet"}
===END INJECTED CONTEXT===

ANTI-HALLUCINATION: Mark unverified claims with [UNVERIFIED]. Do not invent statistics or URLs. Cite sources.

STEP-BY-STEP:
1. Research the target website's existing content
2. Inventory content types, topics, and formats
3. Assess content quality and gaps
4. Identify improvement opportunities
5. Save to: output/reports/YYYY-MM-DD-content-audit.md
6. Add a "Source Confidence" section at the end of your deliverable (web-verified: X, inferred: Y, unverified: Z, confidence: HIGH/MEDIUM/LOW)
7. Report: file path + key findings

TARGET: [website/business]
TASK: Audit existing content. Inventory by type, assess quality, identify gaps, recommend actions.
"""
)
```

#### For Competitor Audit:

```
Task(
  subagent_type = "research-analyst",
  description = "📊 Research Dept — competitor audit",
  model = "sonnet",
  run_in_background = True,
  prompt = """CONTEXT: You are a WORKER agent for the 10X Vibe Marketer agency (Developed by 10x.in).
You are the Research Analyst.
PLATFORM: win32
PROJECT_ROOT: C:\\Users\\Anit\\Downloads\\Vibe-Marketer

RULES:
- Complete ONLY the competitor audit task below
- Save to: output/reports/competitor-analysis/

===INJECTED CONTEXT (do NOT re-read these source files)===
[DOMAIN]: Audit Core Capabilities: SEO Audit, Content Audit, Competitor Audit, Full Marketing Audit, Technical Analysis, Gap Analysis, Performance Assessment, Recommendations Prioritization
[BRAND VOICE]: {FILL IN from brand-kit/brand-voice.md, or "Not available"}
[HISTORICAL]: {FILL IN top 2-3 learnings from what-works.md, or "No data yet"}
===END INJECTED CONTEXT===

ANTI-HALLUCINATION: Mark unverified claims with [UNVERIFIED]. Do not invent statistics or URLs. Cite sources.

STEP-BY-STEP:
1. Identify 3-5 main competitors via WebSearch
2. Analyze each: positioning, messaging, channels, content, SEO
3. Create SWOT analysis
4. Identify competitive advantages and gaps
5. Save to: output/reports/competitor-analysis/YYYY-MM-DD-competitor-audit.md
6. Add a "Source Confidence" section at the end of your deliverable (web-verified: X, inferred: Y, unverified: Z, confidence: HIGH/MEDIUM/LOW)
7. Report: file path + key findings

TARGET: [website/business]
INDUSTRY: [industry]
TASK: Deep competitor analysis. Identify competitors, analyze positioning, compare channels, produce SWOT and strategic recommendations.
"""
)
```

#### For Full Marketing Audit:
Spawn ALL THREE agents above in parallel. After all complete, spawn a strategy-planner to synthesize:

```
Task(
  subagent_type = "strategy-planner",
  description = "🎯 Strategy Dept — synthesize audit findings",
  model = "opus",
  run_in_background = True,
  prompt = """CONTEXT: You are a WORKER agent for the 10X Vibe Marketer agency (Developed by 10x.in).

===INJECTED CONTEXT (do NOT re-read these source files)===
[DOMAIN]: Audit Core Capabilities: SEO Audit, Content Audit, Competitor Audit, Full Marketing Audit, Technical Analysis, Gap Analysis, Performance Assessment, Recommendations Prioritization
[BRAND VOICE]: {FILL IN from brand-kit/brand-voice.md, or "Not available"}
[HISTORICAL]: {FILL IN top 2-3 learnings from what-works.md, or "No data yet"}
===END INJECTED CONTEXT===

ANTI-HALLUCINATION: Mark unverified claims with [UNVERIFIED]. Do not invent statistics or URLs. Cite sources.

STEP-BY-STEP:
1. Read ALL audit reports:
   - output/reports/seo-audits/[latest SEO audit file]
   - output/reports/[latest content audit file]
   - output/reports/competitor-analysis/[latest competitor audit file]
2. Synthesize into unified marketing assessment
3. Identify top 10 priorities across all areas
4. Create action plan with timeline
5. Save to: output/reports/YYYY-MM-DD-full-marketing-audit.md
6. Add a "Source Confidence" section at the end of your deliverable (web-verified: X, inferred: Y, unverified: Z, confidence: HIGH/MEDIUM/LOW)

TASK: Synthesize all audit findings into a unified marketing assessment with prioritized action plan.
"""
)
```

### STEP 4: Deliver Results

1. Present summary of key findings
2. Highlight top 5 quick wins (highest impact, lowest effort)
3. Provide file paths to all reports
4. Suggest follow-up commands:
   - `/campaign` to launch a campaign addressing findings
   - `/report` to generate a visual audit dashboard
   - `/strategy` to build a strategy from audit insights

### Examples

- `/audit` — Show audit menu
- `/audit seo` — Jump to SEO Audit
- `/audit content` — Jump to Content Audit
- `/audit competitor` — Jump to Competitor Audit
- `/audit full` — Jump to Full Marketing Audit

---

*Developed by 10x.in*
