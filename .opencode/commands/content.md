<!-- AUTO-GENERATED from .claude/ — DO NOT EDIT DIRECTLY. Run: npm run sync:opencode -->

---
description: "Content creation and strategy"
---

# /content - Content Creation & Strategy

Access the content department for blog posts, content calendars, content briefs, pillar pages, and full content strategies.

## Instructions

Follow these steps IN ORDER. Do NOT skip steps.

### STEP 1: Determine Task Type

IF the user provided an argument (e.g., `/content calendar`), match it using STEP 2 table and skip to STEP 3.

OTHERWISE, use AskUserQuestion to present options:

```
AskUserQuestion({
  questions: [{
    question: "What content work do you need?",
    header: "Content Department",
    options: [
      { label: "Blog Post", description: "Write a full blog post — SEO-optimized, engaging, and on-brand" },
      { label: "Content Calendar", description: "Plan a weekly or monthly content calendar across channels" },
      { label: "Content Brief", description: "Create a detailed brief for a writer to follow" },
      { label: "Pillar Page", description: "Build a comprehensive pillar page with topic cluster strategy" },
      { label: "Content Strategy", description: "Full content strategy with audience mapping, themes, and distribution plan" },
      { label: "Content Audit", description: "Review existing content for performance, gaps, and optimization opportunities" },
      { label: "Repurpose Content", description: "Take existing content and repurpose it across multiple formats and channels" },
      { label: "Content Series", description: "Plan a multi-part content series (blog, email, social) around a theme" }
    ],
    multiSelect: false
  }]
})
```

### STEP 2: Argument Mapping

| Argument | Task Type |
|----------|-----------|
| `blog` or `post` or `blog-post` | Blog Post |
| `calendar` or `plan` | Content Calendar |
| `brief` | Content Brief |
| `pillar` or `pillar-page` | Pillar Page |
| `strategy` | Content Strategy |
| `audit` | Content Audit |
| `repurpose` | Repurpose Content |
| `series` | Content Series |

### STEP 3: Gather Context

Use AskUserQuestion to collect information based on the task.

**For all content tasks, ask:**

```
AskUserQuestion({
  questions: [
    {
      question: "What is your business/product and who is the target audience?",
      header: "Business & Audience",
      allowFreeText: true
    },
    {
      question: "What tone and voice should the content use?",
      header: "Tone & Voice",
      options: [
        { label: "Professional & Authoritative", description: "B2B, thought leadership, industry expertise" },
        { label: "Friendly & Conversational", description: "Approachable, relatable, warm" },
        { label: "Bold & Edgy", description: "Provocative, disruptive, attention-grabbing" },
        { label: "Educational & Helpful", description: "Tutorial-style, step-by-step, nurturing" },
        { label: "Use existing brand voice", description: "Pull from resources/brand-kit/brand-voice.md" },
        { label: "Other", description: "I'll describe the tone I want" }
      ],
      multiSelect: false
    }
  ]
})
```

**Additional questions by task type:**

**Blog Post:**
```
AskUserQuestion({
  questions: [
    {
      question: "What topic should the blog post cover?",
      header: "Blog Post Details",
      allowFreeText: true
    },
    {
      question: "Target keywords (comma-separated)?",
      header: "SEO Keywords",
      allowFreeText: true
    },
    {
      question: "Desired word count?",
      header: "Word Count",
      options: [
        { label: "Short (500-800 words)", description: "Quick read, focused topic" },
        { label: "Medium (1000-1500 words)", description: "Standard blog post" },
        { label: "Long (2000-3000 words)", description: "In-depth guide" },
        { label: "Ultimate Guide (3000+ words)", description: "Comprehensive resource" }
      ],
      multiSelect: false
    },
    {
      question: "Any reference articles or competitors to beat?",
      header: "References",
      allowFreeText: true
    }
  ]
})
```

**Content Calendar:**
```
AskUserQuestion({
  questions: [
    {
      question: "How many weeks or months should the calendar cover?",
      header: "Calendar Duration",
      options: [
        { label: "1 week", description: "7 days of content" },
        { label: "2 weeks", description: "14 days of content" },
        { label: "1 month", description: "30 days of content" },
        { label: "3 months", description: "Quarterly content plan" }
      ],
      multiSelect: false
    },
    {
      question: "Which channels should the calendar include?",
      header: "Content Channels",
      options: [
        { label: "Blog", description: "Blog posts and articles" },
        { label: "Social Media", description: "Social posts (LinkedIn, Twitter, Instagram)" },
        { label: "Email", description: "Email newsletters and campaigns" },
        { label: "Video", description: "YouTube, TikTok, Reels" },
        { label: "All channels", description: "Integrated multi-channel plan" }
      ],
      multiSelect: true
    },
    {
      question: "What posting frequency?",
      header: "Posting Frequency",
      options: [
        { label: "Daily", description: "Content every day" },
        { label: "3x per week", description: "MWF or similar" },
        { label: "2x per week", description: "Twice weekly" },
        { label: "Weekly", description: "Once per week" }
      ],
      multiSelect: false
    }
  ]
})
```

**Content Brief:**
```
AskUserQuestion({
  questions: [
    {
      question: "What topic should the brief cover?",
      header: "Brief Topic",
      allowFreeText: true
    },
    {
      question: "Target keyword or keyword cluster?",
      header: "Target Keywords",
      allowFreeText: true
    },
    {
      question: "What content type is this brief for?",
      header: "Content Type",
      options: [
        { label: "Blog Post", description: "Standard blog article" },
        { label: "Landing Page", description: "Conversion-focused page" },
        { label: "Guide/Ebook", description: "Long-form downloadable resource" },
        { label: "Case Study", description: "Customer success story" },
        { label: "White Paper", description: "Technical/research document" }
      ],
      multiSelect: false
    }
  ]
})
```

**Pillar Page:**
```
AskUserQuestion({
  questions: [
    {
      question: "What is the core topic for this pillar page?",
      header: "Pillar Topic",
      allowFreeText: true
    },
    {
      question: "What subtopics should cluster around this pillar?",
      header: "Topic Clusters",
      allowFreeText: true
    },
    {
      question: "Target keyword cluster (main + supporting keywords)?",
      header: "Keyword Cluster",
      allowFreeText: true
    }
  ]
})
```

**Content Strategy:**
```
AskUserQuestion({
  questions: [
    {
      question: "What are your primary business goals for content marketing?",
      header: "Business Goals",
      options: [
        { label: "Brand Awareness", description: "Get discovered, build visibility" },
        { label: "Lead Generation", description: "Capture emails, build pipeline" },
        { label: "Thought Leadership", description: "Establish authority in industry" },
        { label: "Customer Education", description: "Reduce support, improve onboarding" },
        { label: "SEO & Organic Traffic", description: "Rank for keywords, drive search traffic" }
      ],
      multiSelect: true
    },
    {
      question: "Do you have current content performance data (analytics, traffic, conversions)?",
      header: "Current Performance",
      allowFreeText: true
    },
    {
      question: "Who are your main competitors and what content are they creating?",
      header: "Competitor Analysis",
      allowFreeText: true
    }
  ]
})
```

**Content Audit:**
```
AskUserQuestion({
  questions: [
    {
      question: "What is your website URL?",
      header: "Website URL",
      allowFreeText: true
    },
    {
      question: "Do you have access to Google Analytics or other performance data?",
      header: "Analytics Access",
      allowFreeText: true
    }
  ]
})
```

**Repurpose Content:**
```
AskUserQuestion({
  questions: [
    {
      question: "What is the source content (URL or file path)?",
      header: "Source Content",
      allowFreeText: true
    },
    {
      question: "What formats should we repurpose into?",
      header: "Target Formats",
      options: [
        { label: "Social Media Posts", description: "LinkedIn, Twitter, Instagram posts" },
        { label: "Email Newsletter", description: "Email version of the content" },
        { label: "Infographic", description: "Visual data/process graphic" },
        { label: "Video Script", description: "Script for YouTube or TikTok" },
        { label: "Thread", description: "Twitter/LinkedIn thread breakdown" },
        { label: "Slide Deck", description: "Presentation slides" }
      ],
      multiSelect: true
    }
  ]
})
```

**Content Series:**
```
AskUserQuestion({
  questions: [
    {
      question: "What theme or topic should the series cover?",
      header: "Series Theme",
      allowFreeText: true
    },
    {
      question: "How many parts should the series have?",
      header: "Number of Parts",
      options: [
        { label: "3 parts", description: "Introduction, deep dive, conclusion" },
        { label: "5 parts", description: "Multi-week series" },
        { label: "7 parts", description: "Weekly series for a month+" },
        { label: "10+ parts", description: "Comprehensive ongoing series" }
      ],
      multiSelect: false
    },
    {
      question: "What cadence should the series follow?",
      header: "Publishing Cadence",
      options: [
        { label: "Daily", description: "Release one per day" },
        { label: "Weekly", description: "Release one per week" },
        { label: "Bi-weekly", description: "Every two weeks" }
      ],
      multiSelect: false
    }
  ]
})
```

### STEP 4: Spawn Agents

Use the Task tool to spawn specialist agents. The agent type depends on the task.

**For strategy/calendar/audit/pillar tasks, spawn content-strategist:**

```
Task(
  subagent_type = "content-strategist",
  description = "📋 Content Dept — [TASK TYPE]",
  model = "sonnet",
  run_in_background = True,
  prompt = """CONTEXT: You are a WORKER agent for the 10X Vibe Marketer agency (Developed by 10x.in).
You are the Content Strategist specialist.
PLATFORM: win32
PROJECT_ROOT: C:\\Users\\Anit\\Downloads\\Vibe-Marketer

ROLE: You plan content strategies, calendars, audits, and pillar pages with a focus on strategic thinking and editorial planning.

RULES:
- Complete ONLY the content task below
- Use tools directly (Read, Write, WebSearch, WebFetch, Glob, Grep, Bash)
- Do NOT spawn sub-agents or call Task tools
- Save to: output/strategies/ (for calendars/strategies/audits) or output/content/ (for pillar pages)
- Filename format: YYYY-MM-DD-content-[description].md
- Include tracking metadata at bottom: task type, date, performance notes

===INJECTED CONTEXT (do NOT re-read these source files)===
[DOMAIN]: Content Strategy Core Capabilities: Content Calendars, Pillar-Cluster Models, Editorial Planning, Content Audits, Content Gap Analysis, Content Briefs, Topic Clustering, Audience Personas, Blog Strategy, Content Distribution
[BRAND VOICE]: {FILL IN from brand-kit/brand-voice.md, or "Not available"}
[HISTORICAL]: {FILL IN top 2-3 learnings from what-works.md, or "No data yet"}
===END INJECTED CONTEXT===

ANTI-HALLUCINATION: Mark unverified claims with [UNVERIFIED]. Do not invent statistics or URLs. Cite sources.

STEP-BY-STEP PROCESS:
1. Check output/strategies/ and output/content/ for previous work (use Glob tool)
2. If brand voice exists, read resources/brand-kit/brand-voice.md
3. List your assumptions and approach before starting
5. Create the strategic deliverable with:
   - Executive summary
   - Strategic recommendations
   - Actionable next steps
   - Success metrics
6. Save to the correct output folder
7. Add a "Source Confidence" section at the end of your deliverable (web-verified: X, inferred: Y, unverified: Z, confidence: HIGH/MEDIUM/LOW)
8. Report: file path + 3-sentence summary

USER CONTEXT:
- Business/Product: [BUSINESS]
- Target Audience: [AUDIENCE]
- Tone/Voice: [TONE]
- Task Type: [TASK TYPE]

SPECIFIC TASK DETAILS:
[TASK-SPECIFIC CONTEXT FROM STEP 3]

TASK: Create a comprehensive [TASK TYPE] deliverable.
"""
)
```

**For blog/brief/series tasks, spawn copywriter:**

```
Task(
  subagent_type = "copywriter",
  description = "✍️ Copy Dept — [TASK TYPE]",
  model = "sonnet",
  run_in_background = True,
  prompt = """CONTEXT: You are a WORKER agent for the 10X Vibe Marketer agency (Developed by 10x.in).
You are the Copywriter specialist.
PLATFORM: win32
PROJECT_ROOT: C:\\Users\\Anit\\Downloads\\Vibe-Marketer

ROLE: You write compelling, engaging, and on-brand content including blog posts, content briefs, and content series.

RULES:
- Complete ONLY the content task below
- Use tools directly (Read, Write, WebSearch, WebFetch, Glob, Grep, Bash)
- Do NOT spawn sub-agents or call Task tools
- Save to: output/content/ (with appropriate subfolder)
- Filename format: YYYY-MM-DD-[content-type]-[title].md
- Include SEO metadata: title tag, meta description, target keywords

===INJECTED CONTEXT (do NOT re-read these source files)===
[DOMAIN]: Content Strategy Core Capabilities: Content Calendars, Pillar-Cluster Models, Editorial Planning, Content Audits, Content Gap Analysis, Content Briefs, Topic Clustering, Audience Personas, Blog Strategy, Content Distribution
[BRAND VOICE]: {FILL IN from brand-kit/brand-voice.md, or "Not available"}
[HISTORICAL]: {FILL IN top 2-3 learnings from what-works.md, or "No data yet"}
===END INJECTED CONTEXT===

ANTI-HALLUCINATION: Mark unverified claims with [UNVERIFIED]. Do not invent statistics or URLs. Cite sources.

STEP-BY-STEP PROCESS:
1. Check output/content/ for previous work (use Glob tool)
2. If brand voice exists, read resources/brand-kit/brand-voice.md
3. List your assumptions and approach before starting
5. Create the content with:
   - Compelling headline
   - SEO-optimized structure (H1, H2, H3)
   - Engaging introduction
   - Value-driven body content
   - Strong conclusion with CTA
   - SEO metadata (title, description, keywords)
6. Save to output/content/ in the appropriate subfolder
7. Add a "Source Confidence" section at the end of your deliverable (web-verified: X, inferred: Y, unverified: Z, confidence: HIGH/MEDIUM/LOW)
8. Report: file path + word count + 3-sentence summary

USER CONTEXT:
- Business/Product: [BUSINESS]
- Target Audience: [AUDIENCE]
- Tone/Voice: [TONE]
- Task Type: [TASK TYPE]

SPECIFIC TASK DETAILS:
[TASK-SPECIFIC CONTEXT FROM STEP 3]

TASK: Write a high-quality [TASK TYPE] deliverable.
"""
)
```

**ALWAYS spawn seo-specialist for keyword research support:**

```
Task(
  subagent_type = "seo-specialist",
  description = "🔍 SEO Dept — keyword research for content",
  model = "haiku",
  run_in_background = True,
  prompt = """CONTEXT: You are a WORKER agent for the 10X Vibe Marketer agency (Developed by 10x.in).
You are the SEO Specialist providing keyword research support.
PLATFORM: win32
PROJECT_ROOT: C:\\Users\\Anit\\Downloads\\Vibe-Marketer

ROLE: You provide keyword research and SEO optimization recommendations to support content creation.

RULES:
- Complete ONLY the keyword research task
- Use WebSearch tool to find related keywords, search volume trends, and SERP analysis
- Use WebFetch to analyze competitor content for top-ranking pages
- Do NOT spawn sub-agents or call Task tools
- Save findings to: output/reports/seo-audits/YYYY-MM-DD-keyword-research-[topic].md
- Include: primary keyword, secondary keywords, search intent, difficulty, SERP features

STEP-BY-STEP PROCESS:
1. Use WebSearch to research: "[TOPIC] keywords", "[TOPIC] search trends"
2. Analyze top 3-5 ranking pages for target keywords (WebFetch)
3. Identify:
   - Primary target keyword (high volume, relevant)
   - 5-10 secondary keywords (LSI, long-tail)
   - Search intent (informational, commercial, transactional)
   - Content gaps competitors missed
4. Create keyword research report with recommendations
5. Save to output/reports/seo-audits/
6. Report: file path + recommended primary keyword

USER CONTEXT:
- Topic: [TOPIC]
- Target Keywords: [KEYWORDS IF PROVIDED]
- Business: [BUSINESS]

TASK: Research keywords and SEO opportunities for this content topic.
"""
)
```

**Template Variable Replacements:**
- `[TASK TYPE]` → The selected task (Blog Post, Content Calendar, etc.)
- `[BUSINESS]` → User's business/product from STEP 3
- `[AUDIENCE]` → User's target audience from STEP 3
- `[TONE]` → User's selected tone/voice from STEP 3
- `[TASK-SPECIFIC CONTEXT FROM STEP 3]` → All additional answers from task-specific questions
- `[TOPIC]` → Topic from task-specific questions
- `[KEYWORDS IF PROVIDED]` → Target keywords if user provided them

### STEP 5: Wait and Deliver

After spawning agents:

1. Wait for all tasks to complete (use TaskOutput to check status)
2. Once complete, read the output files from:
   - `output/content/` (blog posts, briefs, pillar pages)
   - `output/strategies/` (calendars, strategies, audits)
   - `output/reports/seo-audits/` (keyword research)
3. Present a summary with:
   - File path(s)
   - What was created
   - Word count (for blog posts)
   - Key highlights or recommendations
4. Suggest follow-up actions:
   - `/seo` to further optimize the content for search
   - `/social` to create social posts promoting the content
   - `/email` to build an email around the content
   - `/visualize` to create visual assets for the content

### Examples

- `/content` -- Show the content task menu
- `/content blog` -- Jump to blog post creation
- `/content calendar` -- Jump to content calendar planning
- `/content brief` -- Jump to content brief creation
- `/content pillar` -- Jump to pillar page creation
- `/content strategy` -- Jump to full content strategy
- `/content audit` -- Jump to content audit
- `/content repurpose` -- Jump to content repurposing
- `/content series` -- Jump to content series planning

---

*Developed by 10x.in*
