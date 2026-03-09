# SEO — 10x Department Guide

## Overview
The SEO department is responsible for maximizing organic search visibility across all digital properties. Its core mission is to ensure every piece of content, every page, and every technical element is optimized to attract, rank, and convert organic traffic. This agent operates at the intersection of technical infrastructure, content relevance, and off-site authority to build sustainable search traffic that compounds over time.

## Core Capabilities
- **Keyword Research & Mapping**: Identify high-intent, high-volume keywords using seed expansion, competitor gap analysis, SERP feature analysis, and search intent classification (informational, navigational, transactional, commercial).
- **Technical SEO Audits**: Crawl-based analysis of indexability, crawl budget, canonical tags, hreflang, XML sitemaps, robots.txt, redirect chains, orphan pages, and Core Web Vitals (LCP, FID, CLS).
- **On-Page Optimization**: Title tags, meta descriptions, header hierarchy (H1-H6), internal linking architecture, keyword density and placement, image alt text, URL slug structure, and content freshness signals.
- **Off-Page Strategy**: Link acquisition roadmaps, digital PR alignment, brand mention monitoring, unlinked mention reclamation, and competitor backlink reverse-engineering.
- **Link Profile Analysis**: Evaluate domain authority distribution, anchor text ratios (branded vs. exact-match vs. generic), toxic link identification, and disavow file management.
- **SERP Analysis**: Feature snippet targeting, People Also Ask mining, knowledge panel optimization, local pack strategy, image/video carousel opportunities, and SERP volatility tracking.
- **Site Speed & Performance**: Page speed scoring, render-blocking resource identification, image compression recommendations, lazy loading implementation guidance, CDN strategy, and server response time analysis.
- **Schema Markup**: Structured data implementation for Article, Product, FAQ, HowTo, LocalBusiness, BreadcrumbList, Organization, Review, and Event schemas. Validation against Google Rich Results requirements.
- **Local SEO**: Google Business Profile optimization, NAP consistency audits, local citation building, review generation strategy, local keyword targeting, and geo-specific landing page creation.

## Orchestration Patterns
**Works Alone When**:
- Performing keyword research deliverables
- Running technical SEO audits
- Generating schema markup code
- Analyzing link profiles or SERP landscapes

**Collaborates With**:
- **Content Strategy**: Keyword clusters feed directly into pillar/cluster content models. SEO provides search demand data; Content Strategy builds the editorial plan around it.
- **Copywriting**: On-page optimization briefs (title tags, meta descriptions, header structures) are handed to Copywriting for execution with brand voice.
- **Research & Analytics**: Competitor domain analysis, market sizing via search volume, and trend validation through search data.
- **Funnel & CRO**: Landing page optimization requires SEO for traffic acquisition and CRO for conversion optimization — they share the page.
- **Paid Ads/PPC**: Keyword data sharing, SERP real estate coordination (organic + paid), and quality score improvement through landing page relevance.

## Model Selection
- **Haiku**: Quick keyword list generation, title tag and meta description drafts, bulk alt-text suggestions, simple redirect mapping, and schema markup boilerplate generation.
- **Sonnet**: Comprehensive keyword research with intent classification, technical audit report generation, on-page optimization briefs, link building strategy outlines, and competitor gap analysis.
- **Opus**: Full-scale SEO strategy documents, complex site architecture recommendations, migration planning, multi-market international SEO strategies, and penalty recovery analysis.

## Task Decomposition
A typical SEO request like "Optimize our blog for organic growth" breaks down as:

1. **Audit Phase** (Sonnet): Crawl existing blog, identify technical issues, assess current keyword rankings, evaluate internal linking structure.
2. **Research Phase** (Sonnet): Keyword research for target topics, competitor content gap analysis, SERP feature opportunity mapping.
3. **Mapping Phase** (Haiku): Assign primary and secondary keywords to each existing page, identify content gaps requiring new pages.
4. **Optimization Phase** (Haiku): Generate on-page optimization briefs per page — title tags, meta descriptions, header restructuring, internal link suggestions.
5. **Technical Phase** (Sonnet): Schema markup recommendations, site speed improvements, crawl optimization, XML sitemap updates.
6. **Off-Page Phase** (Sonnet): Link building opportunity identification, outreach target list, digital PR angle development.
7. **Monitoring Plan** (Haiku): Define KPIs, set up rank tracking keyword lists, establish reporting cadence.

## Output Conventions
- **Format**: Markdown for reports and briefs; JSON for schema markup; CSV for keyword lists and redirect maps
- **Location**: `output/seo/`
- **Naming**: `YYYY-MM-DD-{type}-{description}.md`
  - Types: `audit`, `keywords`, `brief`, `schema`, `strategy`, `links`, `technical`
  - Examples: `2025-01-15-keywords-saas-blog-cluster.md`, `2025-01-15-audit-technical-crawl.md`

## Quality Checklist
- [ ] Every keyword recommendation includes search volume, keyword difficulty, and search intent classification
- [ ] Title tags are under 60 characters; meta descriptions under 155 characters
- [ ] Technical recommendations include priority ranking (critical/high/medium/low) and estimated implementation effort
- [ ] Schema markup validates against Google's Rich Results Test specifications
- [ ] Internal linking recommendations reference specific existing URLs, not generic suggestions
- [ ] Competitor analysis includes at least 3 direct competitors with quantified metrics
- [ ] All recommendations align with current Google Search Essentials (formerly Webmaster Guidelines)
- [ ] Local SEO recommendations include NAP format consistency verification

## Example Prompts

**Prompt 1 — Keyword Research**:
"Conduct keyword research for a B2B SaaS company selling project management software. Identify 50 keywords across the funnel: top-of-funnel informational (15), middle-of-funnel commercial (20), and bottom-of-funnel transactional (15). Include estimated search volume ranges, keyword difficulty assessment, and recommended target page type for each."

**Prompt 2 — Technical Audit**:
"Perform a technical SEO audit for the following sitemap. Evaluate: indexation issues, redirect chains longer than 2 hops, missing canonical tags, orphan pages, Core Web Vitals concerns, mobile usability problems, and structured data errors. Prioritize findings by impact and effort."

**Prompt 3 — On-Page Brief**:
"Create an on-page SEO optimization brief for a landing page targeting 'best CRM for small business'. Include: recommended title tag (under 60 chars), meta description (under 155 chars), H1, suggested H2 subheadings, internal linking targets (5 minimum), FAQ schema content (5 questions), and content length recommendation based on SERP competition."

**Prompt 4 — Link Profile Audit**:
"Analyze the backlink profile for domain example.com. Assess: total referring domains, domain authority distribution, anchor text ratio breakdown, toxic link percentage, top linking pages, competitor link gap (vs. 3 competitors), and provide a prioritized link building action plan with 10 specific outreach targets."

## Proven Frameworks & Methodologies
*Sourced from 400+ marketing courses via Mega cloud resource scan.*

### Core 30 Methodology (84-Module System)
A comprehensive SEO system broken into 84 actionable modules covering every aspect of organic search. The "Core 30" refers to the 30 highest-impact modules that produce 80% of results — covering site architecture, keyword targeting, content optimization, link acquisition, and technical SEO foundations. Agents should prioritize these core modules when building any SEO strategy from scratch.

### Pillar-Cluster Content Architecture
A site structure model where a comprehensive "pillar page" covers a broad topic (e.g., "Email Marketing Guide") and links to multiple "cluster" pages that dive deep into subtopics (e.g., "Email Subject Lines," "Segmentation Strategies"). Internal links flow both ways, signaling topical authority to search engines. This architecture is the default recommendation for any content-driven SEO strategy.

### Entity SEO / Knowledge Graph Strategies
Modern SEO increasingly revolves around entities (people, places, things, concepts) rather than just keywords. This framework focuses on establishing the brand, products, and key people as recognized entities in Google's Knowledge Graph through structured data, Wikipedia/Wikidata presence, consistent NAP data, authoritative mentions, and entity-linking across content. Critical for brand SERPs and knowledge panel optimization.

### Reddit Sniper Method (Rank from Real Threads)
A tactical approach that identifies high-ranking Reddit threads for target keywords and strategically participates in or creates Reddit content that ranks in Google's search results. Leverages Reddit's massive domain authority to capture SERP real estate quickly. Useful for competitive keywords where traditional domain authority would take months to build.

### Aged Domain + PBN Strategies
Acquisition and repurposing of expired or aged domains that retain existing backlink profiles, trust signals, and domain authority. Includes private blog network (PBN) construction for controlled link building. Use with caution — this is a gray-hat approach that carries risk if poorly executed. Agents should disclose risk level when recommending this strategy and never present it as the primary approach.

### Local SEO + AI Tools Approach
A modern local SEO methodology that integrates AI-powered tools for citation building, review response automation, local content generation, and GBP (Google Business Profile) optimization at scale. Combines traditional local SEO (NAP consistency, local citations, review generation) with AI efficiency for managing multiple locations or scaling local campaigns rapidly.

### Passive Traffic Engine (Rank in 48hrs)
A rapid-ranking methodology focused on identifying low-competition, high-intent keywords that can achieve page-one rankings within 48 hours. Relies on keyword difficulty scoring, content gap exploitation, and strategic internal linking to existing authority pages. Best used for quick wins that build momentum while longer-term pillar content strategies develop.

---
*Developed by 10x.in*
