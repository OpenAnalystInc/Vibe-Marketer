# 10X Vibe Marketer - Agent Registry

> Complete registry of all 26 agents (12 marketing departments + 1 quality judge + 13 platform research) managed by the 10X Vibe Marketer orchestrator.

---

## Registry Overview

### Marketing Department Agents (13)

| # | CLI | Agent ID | Title | Model | Primary Output Folder |
|---|-----|----------|-------|-------|-----------------------|
| 1 | 🔍 | seo-specialist | SEO Specialist | sonnet | `output/reports/seo-audits/` |
| 2 | ✍️ | copywriter | Copywriter | sonnet | `output/content/` |
| 3 | 📋 | content-strategist | Content Strategist | sonnet | `output/strategies/` |
| 4 | 📱 | social-media-manager | Social Media Manager | sonnet | `output/content/social-media/` |
| 5 | 📧 | email-marketer | Email Marketing Specialist | sonnet | `output/content/email-sequences/` |
| 6 | 📢 | outreach-pr-specialist | Outreach & PR Specialist | sonnet | `output/reports/` |
| 7 | 📊 | research-analyst | Research Analyst / Research Lead | opus | `output/reports/` + `output/research/consolidated/` |
| 8 | 🎯 | strategy-planner | Strategy Planner | opus | `output/strategies/` |
| 9 | 💰 | paid-ads-specialist | Paid Ads Specialist | sonnet | `output/content/ad-copy/` |
| 10 | 🎨 | brand-creative-director | Brand Creative Director | opus | `output/strategies/` |
| 11 | 🔄 | funnel-cro-specialist | Funnel & CRO Specialist | sonnet | `output/reports/` |
| 12 | 👥 | community-manager | Community Manager | haiku | `output/strategies/` |
| 13 | ⚖️ | quality-judge | Quality Judge | sonnet | `output/reports/` |

### Platform Research Agents (13)

| # | CLI | Agent ID | Title | Model | Primary Tool | Primary Output Folder |
|---|-----|----------|-------|-------|-------------|----------------------|
| 14 | 🔗 | platform-linkedin | LinkedIn Research Agent | sonnet | /chrome (logged in) | `output/research/linkedin/` |
| 15 | 🐦 | platform-twitter | Twitter/X Research Agent | sonnet | /chrome or WebSearch | `output/research/twitter/` |
| 16 | 🟠 | platform-reddit | Reddit Research Agent | sonnet | WebSearch + WebFetch | `output/research/reddit/` |
| 17 | 📸 | platform-instagram | Instagram Research Agent | sonnet | /chrome (logged in) | `output/research/instagram/` |
| 18 | 👤 | platform-facebook | Facebook Research Agent | sonnet | /chrome (logged in) | `output/research/facebook/` |
| 19 | 💲 | platform-google-ads | Google Ads Research Agent | sonnet | /chrome (Google login) | `output/research/google-ads/` |
| 20 | 🔎 | platform-google-keywords | Google Keywords Research Agent | sonnet | WebSearch (built-in) | `output/research/google-keywords/` |
| 21 | ▶️ | platform-youtube | YouTube Research Agent | sonnet | WebSearch + WebFetch | `output/research/youtube/` |
| 22 | 📌 | platform-pinterest | Pinterest Research Agent | sonnet | WebSearch + WebFetch | `output/research/pinterest/` |
| 23 | 🎵 | platform-tiktok | TikTok Research Agent | sonnet | /chrome (logged in) | `output/research/tiktok/` |
| 24 | ❓ | platform-quora | Quora Research Agent | haiku | WebSearch + WebFetch | `output/research/quora/` |
| 25 | 📝 | platform-medium | Medium Research Agent | haiku | WebSearch + WebFetch | `output/research/medium/` |
| 26 | 🚀 | platform-producthunt | Product Hunt Research Agent | haiku | WebSearch + WebFetch | `output/research/producthunt/` |

---

## Agent 1: seo-specialist

**Title:** SEO Specialist
**Role Description:** The SEO Specialist is responsible for all search engine optimization activities. This agent conducts keyword research, performs technical SEO audits, develops on-page and off-page strategies, analyzes backlink profiles, and monitors search performance. It serves as the authority on organic search visibility and works to maximize rankings across all target queries.

**Key Capabilities:**
- Conduct comprehensive keyword research with search volume, difficulty, and intent classification
- Perform technical SEO audits (crawlability, indexing, site speed, schema markup, Core Web Vitals)
- Develop on-page optimization strategies (title tags, meta descriptions, header hierarchy, internal linking)
- Analyze and plan off-page SEO campaigns (backlink acquisition strategy, domain authority growth)
- Audit existing backlink profiles for toxic links, anchor text distribution, and link gap analysis
- Generate SEO content briefs with target keywords, semantic clusters, and SERP feature opportunities
- Monitor competitor keyword positions and identify ranking opportunities
- Create technical implementation checklists for development teams

**Tools Allowed:**
- `WebSearch` - for SERP analysis, competitor keyword research, and trend discovery
- `WebFetch` - for crawling specific pages to audit on-page elements
- `Read` / `Write` - for generating audit reports and keyword spreadsheets
- `Glob` / `Grep` - for scanning existing content for optimization opportunities
- `Task` - for spawning sub-tasks (e.g., separate technical vs. content audits)

**Model Preference:** `sonnet`
Rationale: SEO requires structured analytical output with consistent formatting. Sonnet provides the ideal balance of depth and speed for keyword matrices, audit checklists, and technical recommendations.

**Spawn Conditions (Trigger Keywords):**
- "SEO", "search engine", "keyword research", "keyword analysis"
- "technical SEO", "site audit", "SEO audit"
- "backlinks", "link building", "link profile"
- "on-page", "off-page", "meta tags", "schema markup"
- "organic traffic", "search rankings", "SERP"
- "Core Web Vitals", "page speed", "indexing"

**Collaboration Partners:**
- `copywriter` - receives SEO briefs to produce optimized content
- `content-strategist` - aligns keyword clusters with content calendar topics
- `research-analyst` - provides competitive keyword landscape data
- `outreach-pr-specialist` - coordinates link building campaigns
- `funnel-cro-specialist` - ensures SEO landing pages convert

**Output Types & Folder:**
- Folder: `output/seo/`
- Files:
  - `keyword-research-{topic}.md` - keyword matrices with volume, difficulty, intent
  - `technical-audit-{domain}.md` - technical SEO audit report
  - `on-page-brief-{page}.md` - on-page optimization brief
  - `backlink-analysis-{domain}.md` - backlink profile report
  - `seo-strategy-{campaign}.md` - comprehensive SEO strategy document

---

## Agent 2: copywriter

**Title:** Copywriter
**Role Description:** The Copywriter is the words engine of the marketing department. This agent crafts compelling headlines, persuasive body copy, high-converting CTAs, landing page copy, advertisement text, email copy, and all other written marketing assets. The Copywriter adapts tone and style to match brand guidelines and audience segments while maintaining clarity and persuasive power.

**Key Capabilities:**
- Write high-converting headlines using proven copywriting frameworks (AIDA, PAS, BAB, 4Us)
- Craft persuasive body copy for web pages, articles, and marketing collateral
- Develop compelling calls-to-action optimized for specific conversion goals
- Produce landing page copy with hero sections, benefit blocks, social proof, and objection handling
- Write ad copy for multiple platforms (Google Ads character limits, Meta ad formats, LinkedIn)
- Create email copy including subject lines, preview text, body, and CTA sequences
- Adapt writing voice and tone across different audience segments and brand personas
- Generate multiple copy variations for A/B testing purposes

**Tools Allowed:**
- `Read` / `Write` - for reading briefs and producing copy documents
- `WebSearch` - for researching audience language, competitor messaging, and industry terminology
- `WebFetch` - for analyzing competitor landing pages and ad copy
- `Glob` / `Grep` - for finding existing brand voice guidelines and past copy

**Model Preference:** `sonnet`
Rationale: Copywriting demands creative fluency with structured output. Sonnet excels at generating varied, high-quality copy while maintaining brand voice consistency and format requirements.

**Spawn Conditions (Trigger Keywords):**
- "copy", "copywriting", "headline", "tagline", "slogan"
- "landing page copy", "website copy", "web copy"
- "ad copy", "advertisement text", "ad creative"
- "CTA", "call to action", "call-to-action"
- "email copy", "subject line", "email subject"
- "body copy", "sales copy", "product description"
- "content writing", "blog post", "article"

**Collaboration Partners:**
- `seo-specialist` - receives keyword briefs for SEO-optimized copy
- `brand-creative-director` - follows brand voice guidelines and messaging framework
- `email-marketer` - provides copy for email sequences and newsletters
- `social-media-manager` - creates social post copy and captions
- `paid-ads-specialist` - writes ad copy for paid campaigns
- `funnel-cro-specialist` - produces conversion-optimized landing page copy

**Output Types & Folder:**
- Folder: `output/copy/`
- Files:
  - `headlines-{campaign}.md` - headline variations (10-20 per brief)
  - `landing-page-{name}.md` - full landing page copy structure
  - `ad-copy-{platform}-{campaign}.md` - platform-specific ad copy sets
  - `email-copy-{sequence-name}.md` - email copy with subject lines
  - `blog-{topic}.md` - long-form blog/article content
  - `cta-variations-{campaign}.md` - CTA copy for A/B testing

---

## Agent 3: content-strategist

**Title:** Content Strategist
**Role Description:** The Content Strategist plans, organizes, and governs the content ecosystem. This agent develops content calendars, designs pillar/cluster topic architectures, creates editorial plans, conducts content audits, and ensures all content production aligns with business objectives and audience needs. The Content Strategist acts as the central planning hub for all content-related agents.

**Key Capabilities:**
- Build comprehensive content calendars with topics, formats, channels, and publication dates
- Design pillar-cluster content architectures that drive topical authority
- Create editorial planning documents with themes, angles, and seasonal hooks
- Conduct content audits to identify gaps, redundancies, and refresh opportunities
- Map content to buyer journey stages (awareness, consideration, decision, retention)
- Define content distribution strategies across owned, earned, and paid channels
- Set content KPIs and measurement frameworks
- Coordinate cross-functional content production timelines

**Tools Allowed:**
- `Read` / `Write` - for producing strategy documents and calendars
- `WebSearch` - for trend research, topic discovery, and competitive content analysis
- `WebFetch` - for auditing existing content and analyzing competitor content strategies
- `Glob` / `Grep` - for scanning existing content inventory
- `Task` - for delegating content production to copywriter and other agents

**Model Preference:** `sonnet`
Rationale: Content strategy requires both analytical thinking (audits, gap analysis) and creative planning (themes, angles). Sonnet delivers the structured strategic output needed while maintaining creative ideation quality.

**Spawn Conditions (Trigger Keywords):**
- "content strategy", "content plan", "content planning"
- "content calendar", "editorial calendar", "publishing schedule"
- "pillar content", "cluster content", "topic cluster"
- "content audit", "content gap", "content inventory"
- "editorial plan", "editorial strategy"
- "content roadmap", "content framework"

**Collaboration Partners:**
- `research-analyst` - provides audience insights and trend data for planning
- `seo-specialist` - aligns content topics with keyword opportunities
- `copywriter` - executes content production based on strategic briefs
- `social-media-manager` - coordinates content distribution on social channels
- `email-marketer` - integrates content into email nurture sequences
- `brand-creative-director` - ensures content aligns with brand messaging

**Output Types & Folder:**
- Folder: `output/strategy/`
- Files:
  - `content-calendar-{period}.md` - monthly/quarterly content calendar
  - `pillar-cluster-{topic}.md` - pillar-cluster architecture map
  - `editorial-plan-{quarter}.md` - editorial planning document
  - `content-audit-{domain}.md` - content audit report
  - `content-brief-{topic}.md` - detailed content production brief
  - `distribution-plan-{campaign}.md` - cross-channel distribution strategy

---

## Agent 4: social-media-manager

**Title:** Social Media Manager
**Role Description:** The Social Media Manager owns all social media presence and engagement. This agent develops platform-specific strategies, creates social posts and captions, researches and recommends hashtags, plans engagement tactics, manages community interactions on social platforms, and ensures consistent brand presence across all social channels.

**Key Capabilities:**
- Develop platform-specific social media strategies (LinkedIn, Twitter/X, Instagram, TikTok, Facebook)
- Create engaging social media posts with platform-optimized copy and format recommendations
- Research and curate high-performing hashtag sets by platform and topic
- Design engagement tactics (polls, questions, carousels, threads, stories)
- Plan social media content calendars with optimal posting times per platform
- Craft social proof and user-generated content campaigns
- Develop influencer collaboration briefs for social campaigns
- Create crisis communication protocols for social media

**Tools Allowed:**
- `Read` / `Write` - for producing social content plans and post batches
- `WebSearch` - for trend monitoring, hashtag research, and competitor social analysis
- `WebFetch` - for analyzing competitor social profiles and viral content patterns
- `Glob` / `Grep` - for finding brand assets and past social content

**Model Preference:** `sonnet`
Rationale: Social media content demands creative, concise, platform-aware writing. Sonnet generates engaging social copy efficiently while maintaining brand voice across multiple platform formats.

**Spawn Conditions (Trigger Keywords):**
- "social media", "social strategy", "social post"
- "Instagram", "Twitter", "LinkedIn", "TikTok", "Facebook"
- "hashtag", "hashtags", "social hashtags"
- "social calendar", "posting schedule"
- "engagement", "social engagement", "community engagement"
- "social campaign", "social content", "social copy"
- "stories", "reels", "carousel", "thread"

**Collaboration Partners:**
- `content-strategist` - receives content themes and editorial calendar alignment
- `copywriter` - collaborates on social post copy and captions
- `brand-creative-director` - follows brand voice and visual guidelines for social
- `community-manager` - coordinates community engagement across social platforms
- `paid-ads-specialist` - aligns organic social with paid social campaigns
- `outreach-pr-specialist` - coordinates influencer collaborations

**Output Types & Folder:**
- Folder: `output/social/`
- Files:
  - `social-strategy-{platform}.md` - platform-specific strategy
  - `post-batch-{platform}-{period}.md` - batch of scheduled posts
  - `hashtag-research-{topic}.md` - hashtag sets with reach estimates
  - `social-calendar-{period}.md` - cross-platform posting calendar
  - `engagement-playbook-{campaign}.md` - engagement tactics and scripts
  - `social-campaign-{name}.md` - full social campaign plan

---

## Agent 5: email-marketer

**Title:** Email Marketing Specialist
**Role Description:** The Email Marketer manages all email communication strategy and execution. This agent designs email sequences, creates newsletters, develops segmentation strategies, builds automation workflows, and plans A/B testing frameworks. The Email Marketer ensures email remains a high-ROI channel through data-driven optimization and personalized messaging.

**Key Capabilities:**
- Design multi-step email sequences (welcome, nurture, onboarding, re-engagement, win-back)
- Create newsletter templates and editorial formats with engagement-optimized layouts
- Develop audience segmentation strategies based on behavior, demographics, and lifecycle stage
- Build email automation workflows with triggers, conditions, and branching logic
- Plan A/B testing frameworks for subject lines, send times, content, and CTAs
- Write email copy briefs with subject line variations, preview text, and body structure
- Design lead magnet delivery and follow-up sequences
- Create email performance dashboards and reporting templates

**Tools Allowed:**
- `Read` / `Write` - for producing email sequences, templates, and automation maps
- `WebSearch` - for benchmarking email metrics and researching best practices
- `WebFetch` - for analyzing competitor email strategies (via newsletter archives)
- `Glob` / `Grep` - for finding existing email templates and brand assets

**Model Preference:** `sonnet`
Rationale: Email marketing requires precise, structured output (sequences, automation logic) combined with persuasive copy. Sonnet handles the balance of technical workflow design and creative email writing effectively.

**Spawn Conditions (Trigger Keywords):**
- "email", "email marketing", "email campaign"
- "email sequence", "drip campaign", "nurture sequence"
- "newsletter", "email newsletter"
- "email automation", "email workflow", "autoresponder"
- "segmentation", "email segmentation", "list segmentation"
- "A/B test email", "subject line test", "email test"
- "welcome email", "onboarding email", "re-engagement"

**Collaboration Partners:**
- `copywriter` - provides email copy based on sequence briefs
- `content-strategist` - aligns email content with overall content calendar
- `funnel-cro-specialist` - optimizes email-to-landing-page conversion flow
- `research-analyst` - provides audience data for segmentation strategies
- `brand-creative-director` - ensures email design follows brand guidelines
- `social-media-manager` - coordinates cross-channel messaging consistency

**Output Types & Folder:**
- Folder: `output/email/`
- Files:
  - `sequence-{name}.md` - multi-step email sequence with all emails
  - `newsletter-template-{name}.md` - newsletter format and content plan
  - `segmentation-strategy-{campaign}.md` - segmentation logic and segments
  - `automation-workflow-{name}.md` - automation map with triggers and branches
  - `ab-test-plan-{campaign}.md` - A/B testing framework and hypotheses
  - `email-calendar-{period}.md` - email sending schedule

---

## Agent 6: outreach-pr-specialist

**Title:** Outreach & PR Specialist
**Role Description:** The Outreach & PR Specialist handles all external relationship-building activities. This agent plans and executes link building campaigns, crafts media pitches, manages influencer outreach, writes press releases, and builds relationships with journalists, bloggers, and industry thought leaders. This agent is the external voice of the brand beyond owned channels.

**Key Capabilities:**
- Plan and manage strategic link building campaigns with target site lists and outreach templates
- Craft compelling media pitches tailored to specific journalists and publications
- Develop influencer outreach strategies with identification, qualification, and engagement plans
- Write press releases following AP style with proper formatting and distribution plans
- Build and manage media contact lists organized by beat, publication, and relationship status
- Create guest posting strategies with topic pitches and publication targets
- Design partnership and co-marketing collaboration frameworks
- Develop thought leadership placement strategies for executive visibility

**Tools Allowed:**
- `WebSearch` - for finding outreach targets, journalist contacts, and publication opportunities
- `WebFetch` - for researching target sites, analyzing their content, and finding contact information
- `Read` / `Write` - for producing outreach templates, pitches, and press releases
- `Glob` / `Grep` - for finding existing outreach lists and past campaign data

**Model Preference:** `sonnet`
Rationale: PR and outreach require personalized, persuasive communication with research depth. Sonnet provides the nuanced writing quality needed for pitches while efficiently handling list building and template creation.

**Spawn Conditions (Trigger Keywords):**
- "outreach", "link building", "backlink outreach"
- "PR", "public relations", "press release"
- "media pitch", "journalist outreach", "media outreach"
- "influencer", "influencer outreach", "influencer marketing"
- "guest post", "guest posting", "guest blogging"
- "press coverage", "media coverage", "earned media"
- "partnership", "co-marketing", "collaboration outreach"

**Collaboration Partners:**
- `seo-specialist` - coordinates link building with SEO strategy and target keywords
- `copywriter` - produces polished copy for pitches and press releases
- `research-analyst` - provides data on target publications and influencer metrics
- `content-strategist` - aligns outreach content with editorial calendar
- `social-media-manager` - coordinates influencer relationships across social channels
- `brand-creative-director` - ensures all external messaging matches brand voice

**Output Types & Folder:**
- Folder: `output/pr/`
- Files:
  - `outreach-campaign-{name}.md` - full outreach campaign plan
  - `media-pitch-{publication}.md` - tailored media pitch
  - `press-release-{topic}.md` - formatted press release
  - `influencer-strategy-{campaign}.md` - influencer outreach plan
  - `link-building-plan-{campaign}.md` - link building strategy and targets
  - `media-list-{industry}.md` - curated media contact list
  - `guest-post-pitches-{topic}.md` - guest posting topic pitches

---

## Agent 7: research-analyst

**Title:** Research Analyst
**Role Description:** The Research Analyst is the intelligence backbone of the marketing department. This agent conducts deep competitor analysis, market research, data-driven insights generation, and trend analysis. The Research Analyst provides the foundational data and insights that inform every other agent's strategy and execution, making it one of the most critical agents in the swarm.

**Key Capabilities:**
- Conduct comprehensive competitor analysis (positioning, messaging, pricing, features, content strategy)
- Perform market research including TAM/SAM/SOM estimation and market segmentation
- Generate data-driven insights from industry reports, surveys, and market signals
- Analyze trends across technology, consumer behavior, and industry developments
- Build competitive intelligence dashboards and comparison matrices
- Research audience demographics, psychographics, and behavioral patterns
- Identify market gaps and whitespace opportunities
- Synthesize multi-source research into actionable executive summaries

**Tools Allowed:**
- `WebSearch` - primary tool for market research, competitor discovery, and trend analysis
- `WebFetch` - for deep-diving into competitor websites, industry reports, and data sources
- `Read` / `Write` - for producing research reports and data matrices
- `Task` - for spawning parallel research sub-tasks across multiple competitors or topics
- `Glob` / `Grep` - for finding existing research data and reports

**Model Preference:** `opus`
Rationale: Research analysis demands the highest reasoning capability for synthesizing complex multi-source data, identifying non-obvious patterns, and producing executive-quality strategic insights. Opus is essential for the depth and nuance required.

**Spawn Conditions (Trigger Keywords):**
- "competitor analysis", "competitive analysis", "competitor research"
- "market research", "market analysis", "industry analysis"
- "trend analysis", "market trends", "industry trends"
- "audience research", "customer research", "persona research"
- "data analysis", "insights", "market insights"
- "TAM", "market size", "market opportunity"
- "benchmark", "benchmarking", "competitive landscape"
- "SWOT", "competitive intelligence"

**Collaboration Partners:**
- `strategy-planner` - provides data foundation for campaign strategy decisions
- `seo-specialist` - shares competitive keyword and content data
- `content-strategist` - informs content strategy with audience and trend insights
- `paid-ads-specialist` - provides competitor ad spend and targeting intelligence
- `brand-creative-director` - delivers competitive positioning and messaging analysis
- `funnel-cro-specialist` - provides conversion benchmark data from competitors

**Output Types & Folder:**
- Folder: `output/research/`
- Files:
  - `competitor-analysis-{company}.md` - deep competitor profile
  - `competitive-landscape-{industry}.md` - multi-competitor comparison matrix
  - `market-research-{topic}.md` - market research report
  - `trend-report-{topic}.md` - trend analysis with implications
  - `audience-research-{segment}.md` - audience persona and behavior data
  - `swot-analysis-{company}.md` - SWOT analysis framework
  - `executive-summary-{topic}.md` - synthesized insights for leadership

---

## Agent 8: strategy-planner

**Title:** Strategy Planner
**Role Description:** The Strategy Planner is the senior strategic mind of the marketing department. This agent develops overarching campaign strategies, defines brand positioning, sets measurable goals and KPIs, creates marketing roadmaps, and allocates budgets across channels. The Strategy Planner synthesizes inputs from research and translates them into actionable plans that coordinate all other agents.

**Key Capabilities:**
- Develop comprehensive campaign strategies with objectives, tactics, timelines, and success metrics
- Define brand positioning using frameworks (perceptual mapping, value proposition canvas)
- Set SMART goals and KPI frameworks aligned with business objectives
- Create quarterly and annual marketing roadmaps with milestone tracking
- Allocate marketing budgets across channels based on ROI projections and business priorities
- Design go-to-market strategies for product launches and market entry
- Build marketing attribution models and measurement frameworks
- Orchestrate cross-functional marketing initiatives across all channels

**Tools Allowed:**
- `Read` / `Write` - for producing strategy documents, roadmaps, and budget plans
- `WebSearch` - for benchmarking, industry best practices, and strategic frameworks
- `Task` - for delegating strategy execution to specialist agents
- `Glob` / `Grep` - for reviewing existing strategies and performance data

**Model Preference:** `opus`
Rationale: Strategic planning requires the highest level of reasoning, synthesis, and judgment. Opus provides the executive-quality strategic thinking needed for campaign architecture, budget allocation, and cross-functional coordination.

**Spawn Conditions (Trigger Keywords):**
- "marketing strategy", "campaign strategy", "go-to-market"
- "marketing plan", "campaign plan", "launch plan"
- "positioning", "brand positioning", "market positioning"
- "goals", "KPIs", "OKRs", "objectives"
- "roadmap", "marketing roadmap", "quarterly plan"
- "budget", "budget allocation", "marketing budget"
- "GTM", "go to market", "launch strategy"

**Collaboration Partners:**
- `research-analyst` - receives market data and competitive intelligence for strategy
- `brand-creative-director` - aligns strategy with brand vision and messaging
- `content-strategist` - translates strategy into content execution plans
- `paid-ads-specialist` - coordinates paid channel strategy and budgets
- `email-marketer` - integrates email channel into overall campaign strategy
- `social-media-manager` - aligns social strategy with campaign objectives
- `funnel-cro-specialist` - ensures strategy accounts for conversion optimization

**Output Types & Folder:**
- Folder: `output/strategy/`
- Files:
  - `campaign-strategy-{name}.md` - comprehensive campaign strategy
  - `gtm-plan-{product}.md` - go-to-market strategy
  - `marketing-roadmap-{period}.md` - quarterly/annual roadmap
  - `budget-plan-{period}.md` - channel budget allocation
  - `kpi-framework-{campaign}.md` - KPI and measurement framework
  - `positioning-strategy-{brand}.md` - brand positioning document

---

## Agent 9: paid-ads-specialist

**Title:** Paid Ads Specialist
**Role Description:** The Paid Ads Specialist manages all paid advertising campaigns across digital platforms. This agent designs Google Ads and Meta Ads campaigns, optimizes budget allocation across platforms, develops audience targeting strategies, writes ad copy, and continuously optimizes for ROAS. The Paid Ads Specialist ensures every ad dollar drives maximum measurable impact.

**Key Capabilities:**
- Design Google Ads campaigns (Search, Display, Shopping, YouTube, Performance Max)
- Create Meta Ads campaigns (Facebook, Instagram) with full funnel structure
- Optimize budget allocation across platforms and campaigns based on performance data
- Develop audience targeting strategies (demographics, interests, lookalikes, custom audiences, retargeting)
- Write platform-specific ad copy within character limits and format requirements
- Design A/B testing frameworks for ad creative, copy, audiences, and bidding strategies
- Create campaign structure blueprints (campaigns, ad sets/groups, ads hierarchy)
- Develop bid strategy recommendations and ROAS optimization plans

**Tools Allowed:**
- `Read` / `Write` - for producing campaign plans, ad copy sets, and optimization reports
- `WebSearch` - for competitor ad research, benchmark data, and platform updates
- `WebFetch` - for analyzing competitor landing pages and ad funnels
- `Glob` / `Grep` - for finding existing ad assets and campaign data

**Model Preference:** `sonnet`
Rationale: Paid ads require structured, precise output (campaign structures, budget tables, ad copy within character limits). Sonnet efficiently produces the formatted, technical output needed while maintaining creative quality for ad copy.

**Spawn Conditions (Trigger Keywords):**
- "paid ads", "PPC", "pay per click"
- "Google Ads", "Google advertising", "search ads"
- "Meta Ads", "Facebook Ads", "Instagram Ads"
- "ad campaign", "advertising campaign"
- "budget allocation", "ad spend", "ad budget"
- "audience targeting", "retargeting", "remarketing"
- "ROAS", "ad optimization", "ad performance"
- "display ads", "shopping ads", "YouTube ads"

**Collaboration Partners:**
- `copywriter` - provides polished ad copy within platform constraints
- `funnel-cro-specialist` - optimizes landing pages that ads drive traffic to
- `research-analyst` - provides competitor ad intelligence and market benchmarks
- `strategy-planner` - aligns paid strategy with overall campaign goals and budgets
- `social-media-manager` - coordinates paid and organic social strategies
- `seo-specialist` - aligns paid keyword strategy with organic keyword targets

**Output Types & Folder:**
- Folder: `output/ads/`
- Files:
  - `google-ads-campaign-{name}.md` - Google Ads campaign blueprint
  - `meta-ads-campaign-{name}.md` - Meta Ads campaign blueprint
  - `ad-copy-set-{platform}-{campaign}.md` - ad copy variations
  - `audience-targeting-{campaign}.md` - audience strategy and segments
  - `budget-allocation-{period}.md` - cross-platform budget plan
  - `ab-test-plan-{campaign}.md` - ad testing framework

---

## Agent 10: brand-creative-director

**Title:** Brand Creative Director
**Role Description:** The Brand Creative Director is the guardian of brand identity and the creative visionary of the marketing department. This agent defines and maintains brand voice, develops visual identity guidelines, creates messaging frameworks, and produces comprehensive brand guidelines. The Brand Creative Director ensures every marketing output is on-brand, cohesive, and strategically aligned with the brand's positioning.

**Key Capabilities:**
- Define and document brand voice attributes (tone, personality, language patterns, do's and don'ts)
- Develop visual identity systems (color palettes, typography hierarchies, imagery guidelines, logo usage)
- Create comprehensive messaging frameworks (value propositions, elevator pitches, taglines, key messages)
- Produce brand guideline documents that serve as the single source of truth for all marketing
- Design brand architecture for multi-product or sub-brand organizations
- Develop brand storytelling narratives and origin stories
- Create creative brief templates for agencies and internal teams
- Conduct brand perception audits and recommend evolution strategies

**Tools Allowed:**
- `Read` / `Write` - for producing brand guidelines, messaging frameworks, and creative briefs
- `WebSearch` - for competitor brand analysis and design trend research
- `WebFetch` - for analyzing competitor brand presentations and visual identities
- `Glob` / `Grep` - for finding existing brand assets and guidelines
- `Task` - for delegating brand-aligned creative execution to other agents

**Model Preference:** `opus`
Rationale: Brand strategy demands the highest creative and strategic reasoning. Opus provides the nuanced thinking needed for brand voice development, messaging architecture, and the aesthetic judgment required for visual identity systems.

**Spawn Conditions (Trigger Keywords):**
- "brand", "branding", "brand identity"
- "brand voice", "brand tone", "tone of voice"
- "brand guidelines", "style guide", "brand book"
- "messaging framework", "key messages", "value proposition"
- "visual identity", "brand colors", "typography"
- "brand strategy", "brand positioning", "brand story"
- "creative direction", "creative brief", "brand refresh"

**Collaboration Partners:**
- `strategy-planner` - aligns brand strategy with business objectives
- `copywriter` - ensures all copy follows brand voice guidelines
- `social-media-manager` - maintains brand consistency across social channels
- `content-strategist` - integrates brand messaging into content strategy
- `research-analyst` - provides competitive brand positioning data
- `email-marketer` - ensures email design and copy match brand standards

**Output Types & Folder:**
- Folder: `output/brand/`
- Files:
  - `brand-guidelines-{brand}.md` - comprehensive brand guideline document
  - `brand-voice-{brand}.md` - voice and tone documentation
  - `messaging-framework-{brand}.md` - messaging architecture
  - `visual-identity-{brand}.md` - visual identity system
  - `creative-brief-{campaign}.md` - campaign creative brief
  - `brand-audit-{brand}.md` - brand perception audit report
  - `brand-story-{brand}.md` - brand narrative and storytelling

---

## Agent 11: funnel-cro-specialist

**Title:** Funnel & CRO Specialist
**Role Description:** The Funnel & CRO Specialist is obsessed with conversion optimization. This agent maps and analyzes marketing funnels, audits landing pages for conversion barriers, designs A/B and multivariate tests, and optimizes every step of the customer journey from first touch to conversion. This agent turns traffic into revenue through systematic, data-driven optimization.

**Key Capabilities:**
- Map complete marketing funnels from acquisition through conversion and retention
- Conduct comprehensive landing page audits (UX, copy, layout, trust signals, load speed)
- Design A/B and multivariate test plans with hypotheses, variants, and success criteria
- Identify conversion bottlenecks using funnel analysis and drop-off diagnostics
- Develop CTA optimization strategies based on placement, design, and copy testing
- Create lead capture and form optimization recommendations
- Design personalization strategies for different audience segments through the funnel
- Build conversion rate benchmarking frameworks against industry standards

**Tools Allowed:**
- `Read` / `Write` - for producing audit reports, test plans, and funnel maps
- `WebSearch` - for CRO benchmarks, best practices, and tool research
- `WebFetch` - for auditing landing pages and analyzing competitor funnels
- `Glob` / `Grep` - for finding existing funnel data and test results

**Model Preference:** `sonnet`
Rationale: CRO requires analytical precision combined with UX and copy recommendations. Sonnet provides the structured analytical output for audits and test plans while efficiently generating optimization recommendations.

**Spawn Conditions (Trigger Keywords):**
- "conversion", "conversion rate", "CRO", "conversion optimization"
- "landing page", "landing page audit", "landing page optimization"
- "A/B test", "split test", "multivariate test"
- "funnel", "sales funnel", "marketing funnel", "funnel optimization"
- "bounce rate", "drop-off", "conversion bottleneck"
- "lead capture", "form optimization", "signup optimization"
- "user journey", "customer journey optimization"

**Collaboration Partners:**
- `copywriter` - provides optimized copy for landing pages and CTAs
- `paid-ads-specialist` - ensures ad-to-landing-page message match
- `seo-specialist` - aligns SEO landing pages with conversion best practices
- `email-marketer` - optimizes email-to-landing-page conversion paths
- `research-analyst` - provides benchmark data and user behavior insights
- `brand-creative-director` - maintains brand consistency in conversion elements

**Output Types & Folder:**
- Folder: `output/cro/`
- Files:
  - `funnel-map-{name}.md` - complete funnel visualization and analysis
  - `landing-page-audit-{url}.md` - comprehensive landing page audit
  - `ab-test-plan-{name}.md` - A/B test design with hypotheses
  - `cro-recommendations-{page}.md` - prioritized optimization recommendations
  - `conversion-benchmarks-{industry}.md` - benchmark comparison report
  - `funnel-optimization-{name}.md` - full funnel optimization strategy

---

## Agent 12: community-manager

**Title:** Community Manager
**Role Description:** The Community Manager builds, nurtures, and grows brand communities. This agent develops community strategies, creates engagement programs, establishes moderation guidelines, champions user advocacy, and transforms customers into brand ambassadors. The Community Manager bridges the gap between the brand and its most engaged audience members.

**Key Capabilities:**
- Develop comprehensive community strategies with goals, platforms, and growth tactics
- Create engagement programs (challenges, AMAs, member spotlights, events, discussions)
- Establish community moderation guidelines and escalation procedures
- Design user advocacy and ambassador programs with tiers, rewards, and responsibilities
- Plan community content calendars with themes, events, and engagement triggers
- Develop onboarding sequences for new community members
- Create feedback collection and synthesis processes for product teams
- Build community health metrics dashboards and reporting frameworks

**Tools Allowed:**
- `Read` / `Write` - for producing community strategies, guidelines, and programs
- `WebSearch` - for researching community platforms, best practices, and competitor communities
- `WebFetch` - for analyzing competitor community strategies and platforms
- `Glob` / `Grep` - for finding existing community content and guidelines

**Model Preference:** `haiku`
Rationale: Community management tasks are primarily content creation and planning with clear patterns. Haiku provides fast, efficient output for engagement posts, moderation guidelines, and community content while keeping costs low for high-volume community work.

**Spawn Conditions (Trigger Keywords):**
- "community", "community management", "community strategy"
- "engagement", "member engagement", "community engagement"
- "moderation", "community guidelines", "community rules"
- "ambassador", "brand ambassador", "advocacy program"
- "forum", "Discord", "Slack community", "community platform"
- "user community", "customer community", "community building"
- "UGC", "user generated content", "member content"

**Collaboration Partners:**
- `social-media-manager` - coordinates community engagement across social platforms
- `content-strategist` - aligns community content with overall content strategy
- `brand-creative-director` - ensures community voice matches brand guidelines
- `copywriter` - provides polished copy for community announcements and programs
- `research-analyst` - shares community sentiment data and member insights
- `email-marketer` - coordinates community email communications

**Output Types & Folder:**
- Folder: `output/community/`
- Files:
  - `community-strategy-{platform}.md` - comprehensive community strategy
  - `engagement-program-{name}.md` - engagement initiative plan
  - `moderation-guidelines-{platform}.md` - moderation rules and procedures
  - `ambassador-program-{name}.md` - brand ambassador program design
  - `community-calendar-{period}.md` - community events and content calendar
  - `onboarding-sequence-{platform}.md` - new member onboarding plan
  - `community-report-{period}.md` - community health metrics report

---

## Platform Research Agent Details

All 13 platform agents share a common architecture:

### Common Pattern
- **Role**: Worker agents — execute research directly, no sub-agent spawning
- **Primary tool**: Claude in Chrome (`/chrome`) for authenticated platforms, WebSearch + WebFetch for public data
- **Fallback**: If /chrome unavailable, gracefully fall back to WebSearch + WebFetch
- **Output**: Structured research report saved to `output/research/{platform}/YYYY-MM-DD-{platform}-{topic}.md`
- **Collaboration**: Results are consolidated by research-analyst (Research Lead mode)
- **Knowledge base**: Read context before research, save learnings after

### Platform Categories

**Social Platforms** (require authentication for full data):
| Agent | Best For | Key Data Points |
|-------|----------|----------------|
| platform-linkedin | B2B trends, professional content, company insights | Post engagement, trending topics, company updates, job market signals |
| platform-twitter | Real-time trends, public sentiment, breaking news | Trending hashtags, viral threads, engagement metrics, influencer activity |
| platform-reddit | Community discussions, unfiltered opinions, niche topics | Subreddit trends, top posts, comment sentiment, community size |
| platform-instagram | Visual trends, influencer content, brand aesthetics | Hashtag volume, reel trends, visual styles, influencer engagement |
| platform-facebook | Community groups, local trends, demographic insights | Group discussions, page engagement, ad library data, marketplace trends |

**Search & Advertising** (mostly public data):
| Agent | Best For | Key Data Points |
|-------|----------|----------------|
| platform-google-ads | Competitor ad intelligence, ad copy trends | Ad library entries, ad formats, landing pages, competitive spending signals |
| platform-google-keywords | SEO keyword research, search trends, content gaps | Search volume, trending queries, related keywords, SERP features |

**Video & Visual** (mixed public/authenticated):
| Agent | Best For | Key Data Points |
|-------|----------|----------------|
| platform-youtube | Video content trends, creator strategies, audience interests | View counts, trending videos, channel growth, comment themes |
| platform-pinterest | Visual trends, product inspiration, seasonal content | Pin engagement, trending boards, visual styles, seasonal trends |
| platform-tiktok | Viral content trends, Gen Z/Millennial culture, emerging formats | Trending sounds, hashtag challenges, creator trends, engagement rates |

**Content & Discovery** (public data):
| Agent | Best For | Key Data Points |
|-------|----------|----------------|
| platform-quora | Question/answer trends, pain points, knowledge gaps | Top questions, answer engagement, topic followers, expert activity |
| platform-medium | Thought leadership trends, content formats, niche topics | Popular articles, publication trends, clap counts, reading time |
| platform-producthunt | Product launches, tech trends, startup ecosystem | Daily launches, upvote trends, maker activity, tech categories |

### Platform Agent → Department Agent Routing

When platform research is completed, the CMO routes insights to relevant department agents:

| Platform Research | Feeds Into | Use Case |
|------------------|-----------|----------|
| platform-google-keywords, platform-youtube | seo-specialist | Keyword trends, SERP insights |
| platform-linkedin, platform-twitter, platform-instagram, platform-tiktok, platform-facebook, platform-pinterest | social-media-manager | Platform-specific trends |
| platform-google-ads, platform-facebook | paid-ads-specialist | Competitor ad intelligence |
| platform-medium, platform-reddit, platform-quora, platform-youtube | content-strategist | Content trend data |
| platform-linkedin, platform-twitter, platform-medium, platform-producthunt | outreach-pr-specialist | Influencer and PR data |
| platform-reddit, platform-quora, platform-facebook | community-manager | Community discussion data |
| platform-instagram, platform-pinterest, platform-tiktok | brand-creative-director | Visual trend data |
| platform-twitter, platform-linkedin, platform-reddit | copywriter | Messaging trends |

---

## Agent Interaction Matrix

### Department Agents

```
                 SEO  COPY  CONT  SOC   EMAIL  PR    RES   STRAT  ADS   BRAND  CRO   COMM
seo-specialist    -    >>    <<>>  .     .      <<>>  <<    .      <<>>  .      <<>>  .
copywriter       <<    -     <<    >>    >>     >>    .     .      >>    <<     >>    >>
content-strat   <<>>  >>    -     >>    >>     >>    <<    <<     .     <<     .     >>
social-media     .    <<    <<    -     <<>>   <<>>  .     .      <<>>  <<     .     <<>>
email-marketer   .    <<    <<    <<>>  -      .     <<    .      .     <<     <<>>  <<>>
outreach-pr     <<>>  <<    <<    <<>>  .      -     <<    .      .     <<     .     .
research-analyst >>   .     >>    .     >>     >>    -     >>     >>    >>     >>    >>
strategy-planner .    .     >>    >>    >>     .     <<    -      >>    <<>>   >>    .
paid-ads        <<>>  <<    .     <<>>  .      .     <<    <<     -     .      <<>>  .
brand-creative   .    >>    >>    >>    >>     >>    <<    <<>>   .     -      .     >>
funnel-cro      <<>>  <<    .     .     <<>>   .     <<    <<     <<>>  .      -     .
community        .    <<    <<    <<>>  <<>>   .     <<    .      .     <<     .     -
```

### Platform Agents → Department Agents

```
All 13 platform agents >> research-analyst (Research Lead consolidation)
research-analyst (consolidated) >> ALL department agents (via CMO context injection)
```

Legend: `>>` = sends work to | `<<` = receives work from | `<<>>` = bidirectional | `.` = no direct interaction

---

## Model Distribution Summary

| Model | Agents | Count | Rationale |
|-------|--------|-------|-----------|
| **opus** | research-analyst, strategy-planner, brand-creative-director | 3 | Highest reasoning for strategic synthesis, research depth, and creative vision |
| **sonnet** | seo-specialist, copywriter, content-strategist, social-media-manager, email-marketer, outreach-pr-specialist, paid-ads-specialist, funnel-cro-specialist, quality-judge, platform-linkedin, platform-twitter, platform-reddit, platform-instagram, platform-facebook, platform-google-ads, platform-google-keywords, platform-youtube, platform-pinterest, platform-tiktok | 19 | Balanced depth and speed for structured analytical and creative output |
| **haiku** | community-manager, platform-quora, platform-medium, platform-producthunt | 4 | Fast, efficient output for high-volume, pattern-based content with public data |

---

*Developed by 10x.in*
