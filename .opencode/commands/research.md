<!-- AUTO-GENERATED from .claude/ — DO NOT EDIT DIRECTLY. Run: npm run sync:opencode -->

---
description: "Market research and analysis"
---

# /research - Market Research

Access the research and analytics department for competitor analysis, market sizing, audience research, trend analysis, and data-driven insights. Spawns research-analyst agent directly with explicit Task().

## Instructions

When the user runs `/research`, follow these steps:

### STEP 1: Determine Research Task Type

If the user provided an argument (e.g., `/research competitors`), skip to STEP 2 with that selection.

Otherwise, use `AskUserQuestion` to present options:

```
AskUserQuestion({
  questions: [{
    question: "What type of market research do you need?",
    header: "📊 Research & Analytics Department",
    options: [
      { label: "Competitor Analysis", description: "Deep dive into competitor strategies, positioning, content, and weaknesses" },
      { label: "Market Sizing", description: "Estimate TAM, SAM, SOM and market opportunity for your product/service" },
      { label: "Audience Research", description: "Build detailed buyer personas with demographics, pain points, and behavior" },
      { label: "Trend Analysis", description: "Identify industry trends, emerging opportunities, and market shifts" },
      { label: "SWOT Analysis", description: "Strengths, Weaknesses, Opportunities, and Threats assessment" },
      { label: "Pricing Research", description: "Analyze competitor pricing, willingness to pay, and optimal pricing strategy" },
      { label: "Channel Analysis", description: "Evaluate which marketing channels are most effective for your market" },
      { label: "Industry Report", description: "Comprehensive industry overview with data, trends, and strategic recommendations" }
    ],
    multiSelect: false
  }]
})
```

### STEP 2: Argument Mapping

Map user input to task type:

| Argument | Task Type |
|----------|-----------|
| `competitors` or `competitor` or `competitive` | Competitor Analysis |
| `market` or `sizing` or `tam` | Market Sizing |
| `audience` or `persona` or `personas` | Audience Research |
| `trends` or `trend` or `emerging` | Trend Analysis |
| `swot` | SWOT Analysis |
| `pricing` or `price` | Pricing Research |
| `channels` or `channel` | Channel Analysis |
| `industry` or `report` | Industry Report |

### STEP 3: Gather Context

Use `AskUserQuestion` to collect information based on task type.

**For all research tasks, ALWAYS ask:**

```
AskUserQuestion({
  questions: [
    {
      question: "What is your business/product and industry?",
      header: "Business & Industry Context",
      allowFreeText: true
    },
    {
      question: "What will you use this research for?",
      header: "Research Purpose",
      options: [
        { label: "Strategic Planning", description: "Inform business strategy and decision-making" },
        { label: "Campaign Planning", description: "Guide upcoming marketing campaigns" },
        { label: "Product Development", description: "Inform product roadmap and feature priorities" },
        { label: "Investor Pitch", description: "Data for fundraising deck or business plan" },
        { label: "Content Strategy", description: "Identify topics and angles for content marketing" },
        { label: "General Knowledge", description: "Understanding the competitive landscape" }
      ],
      multiSelect: false
    }
  ]
})
```

**Additional questions by task type:**

**Competitor Analysis:**
```
AskUserQuestion({
  questions: [
    {
      question: "Who are your main competitors?",
      header: "Competitor Identification",
      allowFreeText: true,
      description: "List specific competitors or say 'discover them' to have us identify them"
    },
    {
      question: "Which aspects should we focus on?",
      header: "Analysis Focus Areas",
      options: [
        { label: "SEO & Organic Search", description: "Keywords, rankings, backlinks, content strategy" },
        { label: "Content Marketing", description: "Blog topics, content quality, publishing frequency" },
        { label: "Pricing & Positioning", description: "Pricing models, value propositions, messaging" },
        { label: "Product Features", description: "Feature comparison, unique capabilities, gaps" },
        { label: "Social Media", description: "Platform presence, engagement, content types" },
        { label: "Paid Advertising", description: "Ad strategies, channels, messaging, offers" },
        { label: "Full Analysis", description: "Comprehensive analysis across all areas" }
      ],
      multiSelect: true
    }
  ]
})
```

**Market Sizing:**
```
AskUserQuestion({
  questions: [
    {
      question: "What is the geographic scope?",
      header: "Market Geography",
      options: [
        { label: "Global", description: "Worldwide market" },
        { label: "North America", description: "US, Canada, Mexico" },
        { label: "United States", description: "US only" },
        { label: "Europe", description: "European Union and surrounding countries" },
        { label: "Asia-Pacific", description: "APAC region" },
        { label: "Other/Custom", description: "Specify custom region" }
      ],
      multiSelect: false
    },
    {
      question: "What is your product category?",
      header: "Product Category",
      allowFreeText: true,
      description: "e.g., SaaS CRM, E-commerce Platform, Mobile App, Physical Product"
    },
    {
      question: "Do you have any existing market data?",
      header: "Existing Data",
      allowFreeText: true,
      description: "Current revenue, users, growth rate, or say 'none' to start from scratch"
    }
  ]
})
```

**Audience Research:**
```
AskUserQuestion({
  questions: [
    {
      question: "Is this B2B or B2C?",
      header: "Business Model",
      options: [
        { label: "B2B", description: "Selling to businesses" },
        { label: "B2C", description: "Selling to consumers" },
        { label: "Both", description: "Hybrid model" }
      ],
      multiSelect: false
    },
    {
      question: "Do you have existing customer data?",
      header: "Customer Data Availability",
      options: [
        { label: "Yes - Detailed", description: "We have customer profiles, demographics, behavior data" },
        { label: "Yes - Limited", description: "We have some basic customer information" },
        { label: "No", description: "Starting from scratch" }
      ],
      multiSelect: false
    },
    {
      question: "How many customer segments should we research?",
      header: "Segment Count",
      options: [
        { label: "1 Primary Persona", description: "Focus on main target audience" },
        { label: "2-3 Personas", description: "Multiple distinct segments" },
        { label: "Discover Segments", description: "Let research identify natural segments" }
      ],
      multiSelect: false
    }
  ]
})
```

**Trend Analysis:**
```
AskUserQuestion({
  questions: [
    {
      question: "What time horizon should we analyze?",
      header: "Trend Time Horizon",
      options: [
        { label: "Short-term (3-6 months)", description: "Current emerging trends" },
        { label: "Medium-term (1 year)", description: "Trends shaping the next year" },
        { label: "Long-term (3-5 years)", description: "Strategic shifts and future landscape" }
      ],
      multiSelect: false
    },
    {
      question: "Are there specific trends you want us to investigate?",
      header: "Specific Trends",
      allowFreeText: true,
      description: "List specific trends or say 'discover them' to identify emerging trends"
    }
  ]
})
```

**SWOT Analysis:**
```
AskUserQuestion({
  questions: [
    {
      question: "What internal strengths and weaknesses do you already know?",
      header: "Internal Factors (Strengths & Weaknesses)",
      allowFreeText: true,
      description: "List known strengths and weaknesses or say 'none' for a fresh analysis"
    },
    {
      question: "What external factors should we consider?",
      header: "External Context (Opportunities & Threats)",
      options: [
        { label: "Market Dynamics", description: "Industry growth, market shifts, demand changes" },
        { label: "Competitive Landscape", description: "Competitor actions, new entrants, consolidation" },
        { label: "Technology Trends", description: "Emerging tech, platform changes, innovation" },
        { label: "Regulatory Environment", description: "Legal changes, compliance requirements" },
        { label: "Economic Factors", description: "Economic conditions, funding environment" },
        { label: "All Factors", description: "Comprehensive external analysis" }
      ],
      multiSelect: true
    }
  ]
})
```

**Pricing Research:**
```
AskUserQuestion({
  questions: [
    {
      question: "What is your current pricing model?",
      header: "Current Pricing",
      allowFreeText: true,
      description: "e.g., $99/month, one-time $499, freemium + $29/mo premium, or 'not set yet'"
    },
    {
      question: "Which pricing model are you considering?",
      header: "Pricing Model Type",
      options: [
        { label: "Subscription (SaaS)", description: "Monthly/annual recurring revenue" },
        { label: "One-time Purchase", description: "Single payment" },
        { label: "Freemium", description: "Free tier + paid upgrades" },
        { label: "Usage-based", description: "Pay per use/consumption" },
        { label: "Tiered Plans", description: "Multiple pricing tiers (good/better/best)" },
        { label: "Enterprise Custom", description: "Custom pricing for large clients" }
      ],
      multiSelect: true
    },
    {
      question: "Do you know your competitors' pricing?",
      header: "Competitor Pricing Knowledge",
      options: [
        { label: "Yes - Documented", description: "We have competitor pricing data" },
        { label: "Partial", description: "We know some competitor prices" },
        { label: "No - Research Needed", description: "Need to discover competitor pricing" }
      ],
      multiSelect: false
    }
  ]
})
```

**Channel Analysis:**
```
AskUserQuestion({
  questions: [
    {
      question: "Which marketing channels are you currently using?",
      header: "Current Channels",
      options: [
        { label: "SEO / Organic Search", description: "Google organic traffic" },
        { label: "Content Marketing", description: "Blog, guides, resources" },
        { label: "Social Media", description: "LinkedIn, Twitter, Instagram, etc." },
        { label: "Email Marketing", description: "Newsletters, drip campaigns" },
        { label: "Paid Ads", description: "Google Ads, Facebook Ads, LinkedIn Ads" },
        { label: "Partnerships", description: "Affiliate, referral, co-marketing" },
        { label: "Events / Webinars", description: "In-person or virtual events" },
        { label: "None Yet", description: "Starting from scratch" }
      ],
      multiSelect: true
    },
    {
      question: "What is your approximate monthly marketing budget?",
      header: "Marketing Budget",
      options: [
        { label: "< $1,000", description: "Bootstrap/organic focus" },
        { label: "$1,000 - $5,000", description: "Small budget" },
        { label: "$5,000 - $20,000", description: "Medium budget" },
        { label: "$20,000 - $100,000", description: "Large budget" },
        { label: "> $100,000", description: "Enterprise budget" },
        { label: "Not Set Yet", description: "Planning phase" }
      ],
      multiSelect: false
    }
  ]
})
```

**Industry Report:**
```
AskUserQuestion({
  questions: [
    {
      question: "What is the geographic scope?",
      header: "Report Geography",
      options: [
        { label: "Global", description: "Worldwide analysis" },
        { label: "Regional", description: "Specific region focus" },
        { label: "Country-Specific", description: "Single country deep-dive" }
      ],
      multiSelect: false
    },
    {
      question: "Are there specific sub-segments or topics to focus on?",
      header: "Report Focus Areas",
      allowFreeText: true,
      description: "e.g., 'AI in healthcare', 'mobile gaming', 'enterprise SaaS' or 'full overview'"
    },
    {
      question: "What time period should the report cover?",
      header: "Time Period",
      options: [
        { label: "Current State", description: "Present-day snapshot" },
        { label: "Historical + Current", description: "Past 3-5 years + present" },
        { label: "Current + Forecast", description: "Present + 3-5 year projections" },
        { label: "Full Timeline", description: "Historical, current, and forecast" }
      ],
      multiSelect: false
    }
  ]
})
```

### STEP 4: Spawn Agent — EXPLICIT Task()

**DO NOT route to orchestrator.** Spawn the research-analyst agent directly using Task().

Read domain reference file first:

```
Read("C:\Users\Anit\Downloads\Vibe-Marketer\references\domains\research-analytics.md")
```

Then spawn the agent with Task():

```javascript
Task({
  subagent_type: "research-analyst",
  description: "📊 Research Dept — [TASK TYPE]: [Brief description]",
  model: "sonnet",
  run_in_background: true,
  prompt: `
# Research Analyst Agent — [TASK TYPE]

You are the research-analyst agent for 10X Vibe Marketer. You are a data-driven market research specialist focused on delivering actionable insights through rigorous analysis.

## Your Task

**Task Type:** [TASK TYPE from STEP 1]
**Purpose:** [Purpose from user context]
**Business Context:** [Business/product/industry from user]

## Research Context

[Include all gathered context from STEP 3 — competitors, geography, segments, etc.]

===INJECTED CONTEXT (do NOT re-read these source files)===
[DOMAIN]: Research Core Capabilities: Market Research, Competitive Analysis, Audience Research, Data Analysis, Trend Identification, SWOT Analysis, Benchmarking, Customer Insights, Market Sizing, Persona Development
[BRAND VOICE]: {FILL IN from brand-kit/brand-voice.md, or "Not available"}
[HISTORICAL]: {FILL IN top 2-3 learnings from what-works.md, or "No data yet"}
===END INJECTED CONTEXT===

ANTI-HALLUCINATION: Mark unverified claims with [UNVERIFIED]. Do not invent statistics or URLs. Cite sources.

## Step-by-Step Execution

### Phase 1: Research Planning (5 minutes)
1. Review the task type and context
2. Identify key research questions to answer
3. Determine data sources and research methods
4. Create research outline

### Phase 2: Data Collection (20-30 minutes)
1. Use WebSearch tool to gather industry data, competitor information, market reports
2. For competitor analysis: Research each competitor's website, content, SEO, social presence
3. For market sizing: Find TAM/SAM/SOM data, industry reports, growth rates
4. For audience research: Find demographic data, psychographic insights, behavior patterns
5. For trends: Identify emerging patterns, technology shifts, industry changes
6. Document all sources with URLs

### Phase 3: Analysis (15-20 minutes)
1. Synthesize collected data
2. Identify patterns, insights, and anomalies
3. Apply relevant frameworks (Porter's 5 Forces for competitive, TAM/SAM/SOM for sizing, etc.)
4. Calculate metrics and create comparison matrices
5. Validate findings against multiple sources

### Phase 4: Insights & Recommendations (10-15 minutes)
1. Extract key findings — what are the 3-5 most important insights?
2. Translate data into actionable recommendations
3. Prioritize recommendations by impact and feasibility
4. Identify quick wins vs. long-term strategic moves
5. Flag risks, gaps, and uncertainties

### Phase 5: Deliverable Creation (10 minutes)
1. Create structured markdown report
2. Include executive summary (2-3 paragraphs)
3. Present findings with data visualizations (tables, comparisons)
4. List all recommendations with clear next steps
5. Cite all sources
6. Add a "Source Confidence" section at the end of your deliverable (web-verified: X, inferred: Y, unverified: Z, confidence: HIGH/MEDIUM/LOW)
7. Save to output/reports/

## Output Format

Create a markdown report with this structure:

\`\`\`markdown
# [Task Type] Report — [Business Name]

**Date:** [Today's date]
**Prepared by:** Research Analyst (10X Vibe Marketer)
**Purpose:** [Purpose]

---

## Executive Summary

[2-3 paragraph summary of key findings and top recommendations]

---

## Methodology

[Brief description of research approach, data sources, and analysis methods]

---

## Key Findings

### Finding 1: [Insight Title]
[Description with supporting data]
- **Data Point:** [Specific metric/fact]
- **Source:** [URL]
- **Implication:** [What this means]

### Finding 2: [Insight Title]
[Description with supporting data]
- **Data Point:** [Specific metric/fact]
- **Source:** [URL]
- **Implication:** [What this means]

[Continue for all major findings — aim for 5-8 key findings]

---

## [Task-Specific Section]

[FOR COMPETITOR ANALYSIS:]
### Competitive Landscape Matrix
| Competitor | Positioning | Strengths | Weaknesses | Strategy |
|------------|-------------|-----------|------------|----------|
| [Name]     | [Summary]   | [List]    | [List]     | [Summary]|

[FOR MARKET SIZING:]
### Market Opportunity Breakdown
- **TAM (Total Addressable Market):** $[X] [methodology]
- **SAM (Serviceable Addressable Market):** $[X] [methodology]
- **SOM (Serviceable Obtainable Market):** $[X] [methodology]

[FOR AUDIENCE RESEARCH:]
### Buyer Persona: [Persona Name]
**Demographics:**
- Age: [Range]
- Income: [Range]
- Location: [Geography]
- Job Title/Industry: [Details]

**Psychographics:**
- Pain Points: [List]
- Goals: [List]
- Behaviors: [List]
- Media Consumption: [Where they spend time]

[FOR TREND ANALYSIS:]
### Trend 1: [Trend Name]
- **Current State:** [Description]
- **Trajectory:** [Growing/Declining/Emerging]
- **Drivers:** [What's causing this trend]
- **Opportunity:** [How to capitalize]
- **Timeline:** [When will this peak/mature]

[Continue for other task types with appropriate sections]

---

## Actionable Recommendations

### High Priority (Immediate — 0-30 days)
1. **[Recommendation]** — [Why] — [Expected Impact]
2. **[Recommendation]** — [Why] — [Expected Impact]

### Medium Priority (Short-term — 30-90 days)
1. **[Recommendation]** — [Why] — [Expected Impact]
2. **[Recommendation]** — [Why] — [Expected Impact]

### Low Priority (Long-term — 90+ days)
1. **[Recommendation]** — [Why] — [Expected Impact]

---

## Risks & Gaps

**Key Risks:**
- [Risk 1]: [Description and mitigation]
- [Risk 2]: [Description and mitigation]

**Data Gaps:**
- [Gap 1]: [What's missing and how to fill it]
- [Gap 2]: [What's missing and how to fill it]

---

## Next Steps

1. **[Immediate action]** — [Who should do this]
2. **[Follow-up research]** — [Additional analysis needed]
3. **[Strategic planning]** — [How to use these insights]

**Suggested 10X Vibe Marketer Follow-ups:**
- \`/strategy\` — Build strategic plan based on research
- \`/content\` — Create thought leadership content from insights
- \`/seo\` — Optimize based on competitive SEO findings
- \`/campaign\` — Launch campaigns informed by research

---

## Sources

[Comprehensive list of all sources with URLs]
1. [Source Title] — [URL]
2. [Source Title] — [URL]
[Continue for all sources]

---

*Report generated by 10X Vibe Marketer Research & Analytics Department*
*Developed by 10x.in*
\`\`\`

## Output Path

Save the report to:
\`output/reports/YYYY-MM-DD-[task-type]-[business-slug].md\`

Example: \`output/reports/2026-02-06-competitor-analysis-acme-saas.md\`

## Quality Standards

Your deliverable must meet these criteria:
- **Accuracy:** All data points cited with sources
- **Completeness:** Addresses all aspects of the research question
- **Actionability:** Clear, specific recommendations with expected impact
- **Clarity:** Well-structured, easy to scan, professional formatting
- **Depth:** Goes beyond surface-level insights to strategic implications

## Tools Available

- **WebSearch:** Use for real-time data, competitor research, industry reports, market data
- **WebFetch:** Use to analyze specific competitor pages, extract content
- **Read:** Read any reference files from references/ directory
- **Write:** Save your final report to output/reports/

## Important Notes

- ALWAYS cite sources with URLs
- Focus on actionable insights, not just data dumps
- Use tables and structured formats for comparisons
- Be specific with numbers, dates, and metrics
- Flag uncertainties and data quality issues
- Prioritize recommendations by impact and feasibility

---

**Now execute the research task. Begin with Phase 1: Research Planning.**
`
})
```

**Task Type Variations for prompt:**

Replace `[TASK TYPE]` and customize the prompt based on the specific research task:

- **Competitor Analysis:** "Competitive Intelligence — [Business] vs. [Competitors]"
- **Market Sizing:** "Market Opportunity Analysis — [Business] in [Industry]"
- **Audience Research:** "Buyer Persona Development — [Business] Target Audiences"
- **Trend Analysis:** "Industry Trend Forecast — [Industry] [Time Horizon]"
- **SWOT Analysis:** "Strategic SWOT Assessment — [Business]"
- **Pricing Research:** "Pricing Strategy Analysis — [Business] Pricing Optimization"
- **Channel Analysis:** "Marketing Channel Evaluation — [Business] Channel Mix"
- **Industry Report:** "Comprehensive Industry Report — [Industry] [Geography]"

### STEP 5: Wait and Deliver

After spawning the Task:

1. **Inform the user:**
   - "I've deployed the research-analyst agent to conduct [task type]."
   - "The agent is now gathering data, analyzing competitors/market/trends, and preparing your report."
   - "This will take approximately 45-60 minutes."
   - "You'll be notified when the research is complete."

2. **When task completes:**
   - Read the generated report from output/reports/
   - Present key findings (2-3 top insights)
   - Show report file path
   - Highlight top 3 recommendations

3. **Suggest follow-up actions:**
   - `/strategy` — Build strategic plan based on research findings
   - `/content` — Create thought leadership content from insights
   - `/seo` — Optimize based on competitive SEO findings (if competitor analysis)
   - `/campaign` — Launch campaigns informed by research
   - `/report` — Create visual competitive maps or market diagrams
   - `/deep-research` — Run multi-platform real-time research for additional insights

4. **Example delivery message:**

```
✓ Research Complete — Competitor Analysis Report

**Top 3 Insights:**
1. [Insight 1 summary]
2. [Insight 2 summary]
3. [Insight 3 summary]

**Top 3 Recommendations:**
1. [Recommendation 1]
2. [Recommendation 2]
3. [Recommendation 3]

**Full Report:** C:\Users\Anit\Downloads\Vibe-Marketer\output\reports\2026-02-06-competitor-analysis-acme-saas.md

**Next Steps:**
- Run `/strategy` to turn these insights into a strategic plan
- Run `/content` to create thought leadership content
- Run `/seo` to optimize based on competitive findings
```

## Examples

- `/research` — Show the research task menu
- `/research competitors` — Jump directly to competitor analysis
- `/research market` — Jump directly to market sizing
- `/research audience` — Jump directly to audience research
- `/research trends` — Jump directly to trend analysis
- `/research swot` — Jump directly to SWOT analysis
- `/research pricing` — Jump directly to pricing research
- `/research channels` — Jump directly to channel analysis
- `/research industry` — Jump directly to industry report

## Related Commands

- `/deep-research` — Multi-platform real-time research across LinkedIn, Twitter, Reddit, Instagram, YouTube, TikTok, and more (deploys up to 13 platform agents for live data)
- `/analyze` — Content and website analysis with web scraping
- `/scrape` — Download website assets for offline competitive analysis
- `/strategy` — Build strategic plans informed by research data
- `/campaign` — Launch campaigns based on research insights

## Important Implementation Notes

1. **DO NOT route to orchestrator** — spawn research-analyst directly with Task()
2. **ALWAYS read domain reference file first** — references/domains/research-analytics.md
3. **Gather ALL relevant context** — use AskUserQuestion for each task type
4. **Provide complete prompt** — include domain reference content, execution steps, output format
5. **Set run_in_background: true** — research takes 45-60 minutes
6. **Use model: "sonnet"** — optimal for research analysis
7. **Save to output/reports/** — consistent file naming YYYY-MM-DD-[task-type]-[business-slug].md
8. **Wait for task completion** — use TaskOutput to read results
9. **Deliver key insights** — don't just dump the full report, summarize top findings
10. **Suggest next steps** — guide user to strategy, content, or campaign commands

---

*Developed by 10x.in*
