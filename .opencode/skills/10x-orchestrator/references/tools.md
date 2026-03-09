# 10X Vibe Marketer - Tool Reference

> Comprehensive reference for all tools used by the 10X Vibe Marketer orchestrator and its department agents. Includes patterns, examples, and best practices.

---

## Table of Contents

1. [AskUserQuestion - Scope Clarification](#1-askuserquestion---scope-clarification)
2. [Task Tool - Agent Spawning](#2-task-tool---agent-spawning)
3. [File Output Conventions](#3-file-output-conventions)
4. [WebSearch - Market Research](#4-websearch---market-research)
5. [WebFetch - Page Analysis](#5-webfetch---page-analysis)
6. [TLDraw - Visual Reports](#6-tldraw---visual-reports)
7. [Universal MCP Integration](#7-universal-mcp-integration)
8. [Claude in Chrome - Browser Research](#8-claude-in-chrome---browser-research)
9. [Python Research Tools](#9-python-research-tools)
10. [JSONL Knowledge Base](#10-jsonl-knowledge-base)

---

## 1. AskUserQuestion - Scope Clarification

The AskUserQuestion tool is the orchestrator's primary method for gathering project context before deploying agents. It should be used at the start of every campaign to ensure agent work is targeted and relevant.

### Core Principles

- Ask a **maximum of 4 questions** per interaction (respect user time)
- Provide **4 options per question** (plus an open-ended option when appropriate)
- Make options **rich and descriptive** so users can pick quickly without overthinking
- Structure questions from **broad to specific** (scope -> audience -> tone -> deliverables)
- Always include enough context in options that a user can make an informed choice

### Question Framework

```
Question 1: SCOPE - What area/focus should we prioritize?
Question 2: AUDIENCE - Who are we targeting?
Question 3: TONE/STYLE - What brand personality and approach?
Question 4: DELIVERABLES - What specific outputs matter most?
```

### Full Example: Product Launch Campaign

```
I'd like to make sure we build the right campaign for you. Let me ask 4 quick questions:

**Question 1: Campaign Focus**
What should be the primary focus of this launch campaign?

  A) **Market Education** - Focus on educating the market about why this product
     category matters. Best when you're creating a new category or the audience
     doesn't yet know they have the problem you solve. Heavy on content, thought
     leadership, and PR.

  B) **Competitive Displacement** - Focus on winning customers from existing
     competitors. Best when entering an established market. Heavy on comparison
     content, feature differentiation, and targeted ads against competitor keywords.

  C) **Community-Led Growth** - Focus on building a community of early adopters
     who become advocates. Best for products with network effects or strong word-
     of-mouth potential. Heavy on community building, user-generated content, and
     referral programs.

  D) **Direct Response / Lead Generation** - Focus on driving immediate signups,
     demos, or purchases. Best when you need fast revenue impact. Heavy on paid
     ads, landing pages, email sequences, and conversion optimization.

---

**Question 2: Target Audience**
Who is the primary audience for this launch?

  A) **Technical Decision Makers** - CTOs, engineering leads, developers. They
     evaluate based on technical specs, integrations, security, and scalability.
     They respond to documentation, technical blog posts, and peer reviews.

  B) **Business Decision Makers** - CEOs, VPs, Directors. They evaluate based on
     ROI, competitive advantage, and strategic fit. They respond to case studies,
     executive summaries, and business outcome data.

  C) **End Users / Practitioners** - Individual contributors who will use the
     product daily. They evaluate based on ease of use, time savings, and daily
     workflow improvement. They respond to tutorials, demos, and free trials.

  D) **SMB Owners / Solopreneurs** - Small business owners wearing many hats.
     They evaluate based on price, simplicity, and immediate value. They respond
     to ROI calculators, quick-start guides, and affordable pricing.

---

**Question 3: Brand Voice & Tone**
What tone should we use across all campaign materials?

  A) **Bold & Disruptive** - Confident, provocative, challenges the status quo.
     Uses strong statements, isn't afraid to call out industry problems directly.
     Example: "Your current CRM is costing you $50K/year in lost deals. We fixed
     that." Good for startups disrupting established markets.

  B) **Professional & Authoritative** - Polished, expert, trust-building. Uses
     data-backed claims, industry expertise, and measured confidence. Example:
     "Trusted by 500+ enterprise teams to manage $2B in pipeline." Good for B2B
     enterprise and regulated industries.

  C) **Friendly & Approachable** - Warm, conversational, helpful. Uses simple
     language, empathy, and a sense of partnership. Example: "We built this
     because we were tired of the same problem. Maybe you are too." Good for SMB
     and consumer-facing products.

  D) **Innovative & Visionary** - Forward-thinking, inspiring, future-focused.
     Uses aspirational language and paints a picture of what's possible. Example:
     "The future of marketing isn't more tools. It's one intelligent system that
     thinks like your best strategist." Good for AI/tech products.

---

**Question 4: Priority Deliverables**
Which outputs are most important to you right now?

  A) **Content & SEO Package** - Blog posts, SEO strategy, content calendar,
     pillar pages. Best if organic growth is your primary channel and you want
     sustainable traffic. Agents deployed: research-analyst, content-strategist,
     copywriter, seo-specialist.

  B) **Paid Ads & Landing Pages** - Ad campaigns (Google + Meta), landing page
     copy, audience targeting, budget plan. Best if you have ad budget and want
     immediate traffic. Agents: paid-ads-specialist, copywriter, funnel-cro-
     specialist.

  C) **Full Multi-Channel Campaign** - Everything: social, email, ads, content,
     PR, community. Best for maximum launch impact across all touchpoints.
     Agents: all 12 department agents activated.

  D) **Strategy & Research Foundation** - Competitive analysis, market research,
     campaign strategy, brand positioning. Best if you need strategic clarity
     before execution. Agents: research-analyst, strategy-planner, brand-
     creative-director.
```

### Full Example: SEO Audit Scope

```
Let me scope this SEO audit properly. 4 quick questions:

**Question 1: Audit Depth**
How comprehensive should this SEO audit be?

  A) **Quick Health Check** - High-level scan of the top 10-15 critical SEO
     factors. Ideal for a fast temperature check when you suspect issues but
     don't need exhaustive detail. Deliverable: 2-3 page summary with top
     priority fixes. Timeline: fastest.

  B) **Standard Audit** - Covers technical SEO, on-page optimization, and
     content quality across the site. Includes prioritized recommendations.
     Deliverable: 8-12 page audit report with 90-day action plan. This is the
     most common choice.

  C) **Comprehensive Audit with Competitive Analysis** - Full technical,
     content, and off-page audit PLUS competitive keyword and backlink gap
     analysis against 3-5 competitors. Deliverable: 15-20 page report with
     competitive intelligence. Most thorough option.

  D) **Technical-Only Audit** - Deep dive exclusively into technical SEO:
     crawlability, indexing, site speed, Core Web Vitals, schema markup, mobile
     usability. Deliverable: Technical audit with developer-ready fix list. Best
     when content is strong but technical foundation needs work.

---

**Question 2: Primary SEO Goal**
What is the most important outcome from improving SEO?

  A) **Increase organic traffic volume** - More visitors across all pages. We'll
     focus on keyword expansion, content gaps, and improving rankings for high-
     volume terms.

  B) **Improve conversion from organic traffic** - Better quality traffic that
     converts. We'll focus on commercial intent keywords, landing page alignment,
     and search-to-conversion paths.

  C) **Recover from a traffic drop** - Traffic has declined and we need to
     diagnose why. We'll focus on penalty detection, algorithm impact analysis,
     technical issues, and content quality problems.

  D) **Build topical authority in our niche** - Become the go-to resource. We'll
     focus on pillar-cluster architecture, content depth, E-E-A-T signals, and
     comprehensive topic coverage.

---

**Question 3: Website Type**
What type of website are we auditing?

  A) **SaaS / Software Product** - Product pages, pricing, documentation, blog.
     Key SEO considerations: feature pages, comparison pages, integration pages,
     technical documentation indexing.

  B) **E-commerce / Marketplace** - Product listings, categories, reviews. Key
     SEO considerations: product schema, faceted navigation, duplicate content,
     category page optimization.

  C) **Content / Media / Blog** - Primarily article-based. Key SEO
     considerations: content freshness, author authority, internal linking depth,
     topic clustering, pagination.

  D) **Services / Agency / Consulting** - Service pages, case studies, team
     pages. Key SEO considerations: local SEO, service area pages, case study
     schema, expertise signals.

---

**Question 4: Competitors for Benchmarking**
Should we include competitive SEO analysis?

  A) **Yes - I'll provide 3-5 competitor URLs** - We'll run a full competitive
     analysis including keyword gap, backlink gap, content gap, and SERP feature
     comparison.

  B) **Yes - please identify our top competitors** - The research-analyst will
     identify your top organic competitors based on your keyword footprint and
     then run the competitive analysis.

  C) **No - focus only on our site** - We'll do an internal-only audit without
     competitive benchmarking. Faster and more focused.

  D) **Light comparison only** - Brief competitive check on domain authority,
     estimated traffic, and top keyword overlap. Not a full competitive audit.
```

### Full Example: Email Campaign Scope

```
Let me tailor this email campaign perfectly. 4 questions:

**Question 1: Email Campaign Type**
What type of email campaign are we building?

  A) **Welcome / Onboarding Sequence** - Automated emails triggered when someone
     signs up. Goal: activate new users, deliver value quickly, build the habit.
     Typically 5-8 emails over 2-3 weeks with progressive product education.

  B) **Lead Nurture Sequence** - Automated emails for leads who aren't ready to
     buy. Goal: build trust, educate, and move leads toward a purchase decision.
     Typically 6-12 emails over 4-8 weeks with value-first content.

  C) **Promotional / Launch Blast** - One-time or short sequence for a specific
     offer or announcement. Goal: drive immediate action (purchases, signups,
     registrations). Typically 3-5 emails over 1-2 weeks with urgency drivers.

  D) **Re-engagement / Win-back** - Targeting inactive subscribers or churned
     users. Goal: reactivate dormant contacts. Typically 3-5 emails with
     increasing incentives, ending with a final "should we remove you?" email.

---

**Question 2: Audience Sophistication**
How familiar is your email audience with your product/brand?

  A) **Brand new - never heard of us** - Cold leads from content, ads, or
     partnerships. Need heavy education and trust-building. Start with problem
     awareness, not product features.

  B) **Aware but haven't tried** - Know the brand, maybe visited the site, but
     haven't signed up or purchased. Need social proof, differentiation, and a
     compelling reason to act now.

  C) **Tried but not converted** - Free trial users, freemium users, or
     abandoned carts. Need activation help, feature highlights, and conversion
     nudges.

  D) **Existing customers** - Already paying. Need expansion, upsell, cross-
     sell, or retention messaging. Focus on getting more value from the product.

---

**Question 3: Email Volume & Cadence**
How many emails and how frequently?

  A) **Short & punchy (3-5 emails, 2-3 per week)** - Fast sequence for time-
     sensitive campaigns. Higher frequency, shorter content, strong CTAs.

  B) **Standard (5-8 emails, 2 per week)** - Balanced sequence for most use
     cases. Mix of educational and promotional content.

  C) **Extended nurture (8-12 emails, 1-2 per week)** - Long-form nurture for
     complex purchase decisions. Heavy on education, case studies, and gradual
     trust building.

  D) **Ongoing newsletter + triggered automations** - Continuous engagement with
     weekly/biweekly newsletter plus behavioral triggers. Best for long-term
     relationship building.

---

**Question 4: Primary Email Goal Metric**
What's the #1 metric we're optimizing for?

  A) **Open rate** - Priority is getting emails opened. We'll focus heavily on
     subject line optimization, preview text, send time testing, and sender name
     testing.

  B) **Click-through rate** - Priority is driving clicks to your site/product.
     We'll focus on CTA optimization, content value, and link placement strategy.

  C) **Conversion rate** - Priority is driving purchases/signups from email.
     We'll focus on offer presentation, urgency, landing page alignment, and
     segmentation.

  D) **Engagement / retention** - Priority is keeping subscribers active and
     engaged long-term. We'll focus on content quality, personalization, and
     reducing unsubscribes.
```

---

## 2. Task Tool - Agent Spawning

The Task tool is used by the orchestrator to spawn specialized department agents. Each Task call creates an independent agent with its own context, instructions, and tools.

### Spawning Syntax

When the orchestrator spawns an agent via the Task tool, it provides:

1. **Agent identity** - name, role, and capabilities
2. **Specific brief** - what this agent needs to accomplish
3. **Input context** - relevant data from upstream agents or user input
4. **Output instructions** - where and how to write deliverables
5. **Collaboration notes** - what other agents are working on (for consistency)

### Agent Spawning Template

```
You are the {agent-name} agent for the 10X Vibe Marketer system by 10x.in.

**Your Role:** {role-description}

**Your Assignment:**
{specific-task-description}

**Context:**
- Campaign: {campaign-name}
- Brand: {brand-name}
- Target Audience: {audience-description}
- Key Messages: {messaging-framework}

**Input Data:**
{any-upstream-agent-output-or-research-data}

**Output Requirements:**
- Write your deliverables to: output/{agent-folder}/
- File naming: {specific-file-naming}
- Format: Markdown with clear headers, bullet points, and tables where appropriate
- Include actionable recommendations, not just analysis

**Collaboration Notes:**
The following agents are working in parallel on this campaign:
{list-of-other-active-agents-and-their-tasks}
Ensure your output is consistent with the shared messaging framework and brand voice.
```

### Parallel vs Sequential Spawning

**Parallel spawning** (agents work simultaneously):
```
Use parallel spawning when agents are independent:
- Task 1: social-media-manager -> social content plan
- Task 2: email-marketer -> email sequence
- Task 3: paid-ads-specialist -> ad campaign structure

These agents can all work from the same strategy brief without needing
each other's outputs.
```

**Sequential spawning** (agents depend on previous agent output):
```
Use sequential spawning when output feeds input:
- Task 1: research-analyst -> competitive analysis
  (wait for completion)
- Task 2: strategy-planner -> campaign strategy (reads research output)
  (wait for completion)
- Task 3: copywriter -> campaign copy (reads strategy output)
```

### Model Selection in Task Spawning

The Task tool should specify the appropriate model for each agent:

| Agent Type | Model | Rationale |
|-----------|-------|-----------|
| Strategic / Research | opus | Deep reasoning, synthesis, judgment calls |
| Execution / Creation | sonnet | Fast, high-quality structured output |
| High-Volume / Simple | haiku | Efficient for pattern-based repetitive tasks |

### Error Handling in Agent Spawning

If an agent task fails or produces incomplete output:
1. Check if the failure was due to missing input (upstream dependency)
2. Retry with additional context or a more specific brief
3. Fall back to a higher-capability model if the task is too complex
4. Split the task into smaller sub-tasks if scope was too broad

---

## 3. File Output Conventions

### Folder Structure

```
output/
+-- seo/            # seo-specialist outputs
+-- copy/           # copywriter outputs
+-- strategy/       # content-strategist + strategy-planner outputs
+-- social/         # social-media-manager outputs
+-- email/          # email-marketer outputs
+-- pr/             # outreach-pr-specialist outputs
+-- research/       # research-analyst outputs
+-- ads/            # paid-ads-specialist outputs
+-- brand/          # brand-creative-director outputs
+-- cro/            # funnel-cro-specialist outputs
+-- community/      # community-manager outputs
```

### File Naming Rules

1. **Use kebab-case** for all file names: `keyword-research-saas-crm.md`
2. **Prefix with content type:** `audit-`, `strategy-`, `brief-`, `plan-`, `copy-`, `report-`
3. **Include topic/campaign identifier:** `keyword-research-{topic}.md`
4. **Always use `.md` extension** for all marketing deliverables
5. **No spaces, no special characters** other than hyphens
6. **Lowercase only**

### File Header Template

Every output file should begin with a standard header:

```markdown
# {Document Title}

> {One-line description of this document's purpose}

**Campaign:** {campaign-name}
**Agent:** {agent-id}
**Date:** {creation-date}
**Status:** Draft | Review | Final

---
```

### Content Formatting Standards

- Use `#` headers for main sections, `##` for subsections, `###` for details
- Use tables for comparative data, matrices, and structured lists
- Use bullet points for actionable recommendations
- Use `>` blockquotes for key insights or callouts
- Use code blocks for technical implementations (schema markup, tracking codes, etc.)
- Include a "Next Steps" or "Action Items" section at the end of every document
- Bold key metrics, deadlines, and critical recommendations

### Cross-Reference Format

When one agent's output references another agent's deliverable:
```markdown
See also: [Competitive Analysis](../research/competitive-landscape-saas-crm.md)
See also: [Brand Voice Guide](../brand/brand-voice-acme.md)
```

---

## 4. WebSearch - Market Research

The WebSearch tool is the primary research tool for market intelligence, competitor analysis, trend discovery, and content research.

### When to Use WebSearch

- Competitor research (pricing, features, positioning)
- Keyword and topic trend analysis
- Industry benchmarking data
- Current market news and developments
- Content gap research (what's ranking, what's missing)
- Social media trend monitoring
- Ad creative research (competitor ad copy patterns)

### Search Query Patterns for Marketing

**Competitor Research:**
```
"{competitor name} pricing 2026"
"{competitor name} vs {competitor name} comparison"
"{competitor name} features review"
"{competitor name} customer reviews G2 Capterra"
"site:{competitor-domain.com} blog"
"{industry} market leader analysis 2026"
```

**Keyword & Content Research:**
```
"best {product category} for {audience} 2026"
"{topic} guide comprehensive"
"{industry} trends 2026"
"{keyword} search volume difficulty"
"people also ask {topic}"
"{topic} statistics data 2026"
```

**Market Intelligence:**
```
"{industry} market size TAM 2026"
"{industry} growth rate forecast"
"{product category} adoption trends"
"{industry} benchmark report"
"{audience segment} pain points survey"
```

**Ad & Social Research:**
```
"{competitor} Facebook ads library"
"{competitor} Google ads keywords"
"{industry} best performing social posts"
"{topic} viral content examples"
"{industry} email marketing benchmarks"
```

### Best Practices

1. **Use specific, targeted queries** - broad queries waste tokens on irrelevant results
2. **Include the current year** (2026) in queries for fresh data
3. **Search multiple angles** for the same topic (at least 3 queries per research question)
4. **Combine brand + generic queries** for balanced perspective
5. **Use site-specific queries** when you know the source (e.g., `site:g2.com {product} reviews`)
6. **Document all sources** in the output file for credibility

---

## 5. WebFetch - Page Analysis

The WebFetch tool retrieves and analyzes specific web pages. It's used for deep analysis of specific URLs rather than broad discovery.

### When to Use WebFetch

- Auditing a specific landing page (own or competitor)
- Analyzing competitor homepage messaging and positioning
- Reviewing specific blog posts or content pieces
- Checking meta tags, headers, and on-page SEO elements
- Analyzing pricing page structure and copy
- Reviewing competitor email signup flows

### WebFetch Patterns for Marketing

**Landing Page Audit:**
```
URL: {landing-page-url}
Prompt: "Analyze this landing page for: 1) headline effectiveness,
2) value proposition clarity, 3) CTA placement and copy, 4) social
proof elements, 5) objection handling, 6) overall conversion optimization
opportunities. Provide specific improvement recommendations."
```

**Competitor Homepage Analysis:**
```
URL: {competitor-homepage}
Prompt: "Analyze this competitor's homepage for: 1) primary value
proposition, 2) target audience signals, 3) key messaging themes,
4) CTA strategy, 5) social proof approach, 6) content structure
and information hierarchy. Summarize their positioning strategy."
```

**Blog Post Analysis:**
```
URL: {blog-post-url}
Prompt: "Analyze this blog post for: 1) SEO optimization (title,
headers, keyword usage), 2) content structure and readability,
3) internal/external linking, 4) CTA placement, 5) content depth
and comprehensiveness, 6) engagement elements. Rate it on a 1-10
scale for SEO quality."
```

**Pricing Page Analysis:**
```
URL: {pricing-page-url}
Prompt: "Analyze this pricing page for: 1) pricing model structure
(tiers, features per tier), 2) pricing psychology tactics used,
3) CTA copy and placement, 4) comparison table effectiveness,
5) FAQ/objection handling, 6) free trial or freemium strategy.
Extract all pricing data points."
```

**SEO Element Extraction:**
```
URL: {page-url}
Prompt: "Extract the following SEO elements from this page: 1) title
tag, 2) meta description, 3) H1 tag, 4) all H2 tags, 5) canonical
URL, 6) schema markup types present, 7) internal links count,
8) external links count, 9) estimated word count, 10) image alt
text quality."
```

### Best Practices

1. **Write specific, structured prompts** -- vague prompts get vague analysis
2. **Request numbered findings** for easy reference in reports
3. **Ask for both observations AND recommendations** in the same prompt
4. **Batch related pages** when analyzing a competitor's full site
5. **Save raw analysis to research files** for other agents to reference

---

## 6. TLDraw SDK — Visual Reports

TLDraw SDK (installed locally via `package.json`) is used to create visual diagrams and reports. Agents create `.tldr` JSON files and export them via `npx @kitschpatrol/tldraw-cli export`. When TLDraw is not available, agents fall back to Mermaid diagrams in Markdown.

### When to Use TLDraw

- Funnel visualizations (showing stages, conversion rates, drop-off points)
- Campaign architecture diagrams (channel map, touchpoint flow)
- Competitive positioning maps (2x2 matrices, perceptual maps)
- Content pillar-cluster diagrams (hub-and-spoke topic maps)
- Customer journey maps (touchpoints across stages)
- Brand architecture diagrams (brand hierarchy, sub-brands)

### Visual Report Types

**Funnel Diagram:**
```
Purpose: Visualize conversion funnel stages with metrics
Elements:
- Funnel shape narrowing from top to bottom
- Stage labels (Awareness -> Interest -> Consideration -> Decision -> Action)
- Conversion rates between stages
- Drop-off indicators at each stage
- Color coding: green (healthy) / yellow (needs attention) / red (critical)
```

**Campaign Architecture Map:**
```
Purpose: Show how all channels connect in a campaign
Elements:
- Central campaign hub (core message/offer)
- Spokes to each channel (social, email, ads, content, PR, community)
- Flow arrows showing user journey between channels
- Touchpoint indicators at each channel
- Retargeting loops between channels
```

**Competitive Positioning Map:**
```
Purpose: Plot competitors on a 2x2 matrix
Elements:
- X-axis: one differentiating dimension (e.g., Price: Low -> High)
- Y-axis: another dimension (e.g., Features: Basic -> Advanced)
- Competitor logos/names plotted as points
- Quadrant labels
- "Opportunity zone" highlighting gaps in the map
```

**Content Pillar-Cluster Diagram:**
```
Purpose: Visualize topic architecture for SEO
Elements:
- Central pillar topic (large circle)
- Cluster topics radiating outward (smaller circles)
- Internal linking arrows between pillar and clusters
- Color coding by content status (existing, planned, gap)
- Search volume indicators on each node
```

### Best Practices for Visual Reports

1. **Keep diagrams simple** -- each visual should communicate one key insight
2. **Use consistent color coding** across all campaign visuals
3. **Include a legend** for any color/symbol coding
4. **Add data labels** to make visuals self-explanatory
5. **Create both the visual AND a markdown text version** for accessibility
6. **Reference visuals in strategy documents** with clear figure numbers

---

## Tool Usage by Agent

| Agent | Primary Tools | Secondary Tools |
|-------|--------------|-----------------|
| seo-specialist | WebSearch, WebFetch, Write | Grep, Glob, Task |
| copywriter | Write, Read, WebSearch | WebFetch |
| content-strategist | Write, WebSearch, Task | Read, Glob, Grep |
| social-media-manager | Write, WebSearch, Read | WebFetch |
| email-marketer | Write, Read, WebSearch | Glob |
| outreach-pr-specialist | WebSearch, WebFetch, Write | Read |
| research-analyst | WebSearch, WebFetch, Write, Task | Read, Glob |
| strategy-planner | Write, Read, Task | WebSearch |
| paid-ads-specialist | Write, WebSearch, WebFetch | Read |
| brand-creative-director | Write, Read, WebSearch, Task | WebFetch |
| funnel-cro-specialist | WebFetch, Write, WebSearch | Read |
| community-manager | Write, WebSearch, Read | Glob |
| quality-judge | Read, Write | Glob, Grep |

---

## 7. Universal MCP Integration

When users configure MCP servers in `.mcp.json`, the orchestrator auto-discovers them and routes to relevant agents.

### MCP Discovery Protocol

1. Read `.mcp.json` at startup
2. Identify all active (non-prefixed with `_example_`) MCP servers
3. Check each server's `_category` field to determine type
4. Route MCP tools to the appropriate agent based on category:

| MCP Category | Routes To |
|-------------|-----------|
| database | research-analyst, strategy-planner, funnel-cro-specialist |
| vector-search | content-strategist, seo-specialist, research-analyst |
| cms | content-strategist, copywriter, social-media-manager |
| analytics | research-analyst, seo-specialist, funnel-cro-specialist |
| social-media | social-media-manager, community-manager |
| email-crm | email-marketer, outreach-pr-specialist |
| design | brand-creative-director |
| ai | any agent (as needed) |
| file-storage | any agent (as needed) |
| custom | determined by task context |

### Agent MCP Prompt Injection

When spawning an agent that has relevant MCP tools:
```
MCP TOOLS AVAILABLE:
You have access to the following MCP server: {server-name}
Category: {category}
Available tools: {tool-list}
Use these tools when they can provide real data instead of generating synthetic data.
```

---

## 8. Claude in Chrome — Browser Research

Claude in Chrome is Anthropic's official Chrome extension that connects Claude Code to the user's real Chrome browser. It enables platform agents to browse authenticated platforms with the user's logged-in sessions.

### Prerequisites
- Chrome extension: [Claude in Chrome](https://chromewebstore.google.com/detail/claude/fcoeoabgfenejglbffodgkkbkcdhcgfn)
- Claude Code v2.0.73+
- Direct Anthropic plan

### Invocation
```bash
/chrome    # or claude --chrome
```

### When to Use
- Platform requires authentication (LinkedIn, Instagram, Facebook, Google Ads)
- WebSearch/WebFetch returns insufficient or blocked data
- Need to extract data from dynamic/JavaScript-rendered pages
- Need screenshots of competitor content or platform dashboards

### When NOT to Use
- Public data readily available via WebSearch (use WebSearch instead — faster)
- User hasn't installed the Chrome extension (fall back gracefully)
- Simple keyword research (WebSearch is sufficient)

### Fallback Chain
```
/chrome → WebSearch + WebFetch → Note limitation in output
```

---

## 9. Python Research Tools

### Web Scraper
Downloads complete website assets (HTML, images, CSS, JS, videos) for offline analysis.

```bash
# Basic scrape
python scripts/research/web_scraper.py --url https://example.com

# Images only
python scripts/research/web_scraper.py --url https://example.com --images-only --max-images 20

# Full scrape with JS
python scripts/research/web_scraper.py --url https://example.com --include-js
```

**Output:** `output/research/scraped/{domain}/`
**Prerequisite:** `pip install -r scripts/research/requirements.txt`

### Gemini Image Generator
Generates marketing images using Google Gemini AI. Supports 10 visual styles and 11 platform-optimized dimensions.

```bash
# Basic generation
python scripts/research/image_generator.py --prompt "modern SaaS dashboard" --style photorealistic --platform linkedin

# Available styles: photorealistic, illustration, minimalist, 3d_render, flat_design, abstract, corporate, playful, luxury, tech
# Available platforms: linkedin, linkedin_carousel, twitter, instagram, instagram_portrait, instagram_story, tiktok, facebook, pinterest, youtube_thumbnail
```

**Output:** `output/images/generated/`
**Prerequisite:** Add `GEMINI_API_KEY="your-key"` to `scripts/research/.env`

---

## 10. JSONL Knowledge Base

Persistent intelligence system that stores research learnings, strategies, and patterns across sessions.

### CLI Commands

```bash
# Initialize knowledge base
python scripts/research/knowledge_base.py init

# Add a learning
python scripts/research/knowledge_base.py add learnings --title "Short subject lines work" --description "Subject lines under 40 chars get 23% higher open rate" --tags "email,subject_lines"

# Search knowledge
python scripts/research/knowledge_base.py search "email open rate"

# Get context for a task type (injects relevant knowledge)
python scripts/research/knowledge_base.py context research

# List entries in a category
python scripts/research/knowledge_base.py list strategies

# Show stats
python scripts/research/knowledge_base.py stats
```

### Knowledge Files
| File | Purpose |
|------|---------|
| `knowledge/strategies.jsonl` | Research strategies that work |
| `knowledge/plans.jsonl` | Research workflow plans |
| `knowledge/learnings.jsonl` | Platform-specific learnings |
| `knowledge/prompts.jsonl` | Effective research prompts |
| `knowledge/errors.jsonl` | Error patterns and solutions |
| `knowledge/templates.jsonl` | Research output templates |

### Agent Integration
- **Before research:** `python scripts/research/knowledge_base.py context {task_type}`
- **After research:** `python scripts/research/knowledge_base.py add learnings --title "..." --description "..." --tags "..."`

---

*Developed by 10x.in*
