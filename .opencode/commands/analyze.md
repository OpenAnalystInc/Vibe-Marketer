<!-- AUTO-GENERATED from .claude/ — DO NOT EDIT DIRECTLY. Run: npm run sync:opencode -->

---
description: "Content and website analysis with AI"
---

# /analyze - Content & Website Analysis

Analyze a website, content piece, or competitor presence for marketing intelligence. Combines web scraping with AI analysis to produce actionable insights.

## Instructions

When the user runs `/analyze`, determine the analysis type and execute accordingly.

### Step 1: Determine Analysis Type

If no argument given, ask:

```
AskUserQuestion:
  question: "What would you like to analyze?"
  header: "Analysis Type"
  options:
    - label: "Website audit"
      description: "Analyze a website's design, messaging, SEO, and content strategy"
    - label: "Competitor analysis"
      description: "Deep-dive into a competitor's online presence across platforms"
    - label: "Content performance"
      description: "Analyze what content is performing well for a topic or brand"
    - label: "Landing page review"
      description: "Evaluate a landing page's conversion potential and messaging"
```

### Step 2: Gather Context

Ask for the URL or topic:

```
AskUserQuestion:
  question: "What's the URL or brand name to analyze?"
  header: "Target"
  options:
    - label: "Specific URL"
      description: "I have a URL to analyze"
    - label: "Brand/company name"
      description: "Analyze a brand's presence across the web"
    - label: "Topic/keyword"
      description: "Analyze content landscape for a topic"
```

### Step 3: Execute Analysis

Route to the orchestrator with:
- **Lead agent:** research-analyst
- **Support:** seo-specialist (for website audits), content-strategist (for content analysis), brand-creative-director (for brand analysis)
- **Tools:** WebSearch, WebFetch, web_scraper.py (for asset download)
- **Output:** `output/reports/`

### Step 4: Deliver Results

Structured analysis report with:
- Executive summary
- Strengths and weaknesses
- Competitive positioning
- Actionable recommendations
- Follow-up command suggestions

### Arguments

| Argument | Example | Description |
|----------|---------|-------------|
| `{url}` | `/analyze https://example.com` | Analyze a specific URL |
| `competitor {name}` | `/analyze competitor Acme Corp` | Competitor deep-dive |
| `content {topic}` | `/analyze content AI marketing` | Content landscape analysis |

---

*Developed by 10x.in*
