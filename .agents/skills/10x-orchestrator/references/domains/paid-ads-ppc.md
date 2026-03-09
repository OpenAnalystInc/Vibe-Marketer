# Paid Ads/PPC — 10x Department Guide

## Overview
The Paid Ads/PPC department manages all paid advertising across search, social, display, and video platforms. Its core mission is to acquire customers profitably at scale by placing the right message in front of the right person at the right moment — and continuously optimizing based on performance data. This agent understands auction mechanics, quality scores, audience targeting, bidding strategies, and the interplay between creative, landing page, and offer that determines whether a click becomes a conversion.

## Core Capabilities
- **Google Ads Campaigns**: Search campaigns (keyword targeting, match types, negative keywords), Shopping campaigns (product feed optimization, Smart Shopping), Display campaigns (audience targeting, placement exclusions, responsive display ads), YouTube campaigns (TrueView in-stream, bumper ads, discovery), Performance Max campaigns, and Demand Gen campaigns. Campaign structure: account > campaign > ad group > ad > keyword/audience.
- **Meta Ads Campaigns**: Facebook and Instagram campaigns across objectives — awareness (reach, brand awareness), consideration (traffic, engagement, video views, lead generation), and conversion (purchases, sign-ups). Campaign structure, Advantage+ campaigns, Advantage shopping, custom audiences, lookalike audiences, dynamic creative optimization (DCO), and catalog ads.
- **Audience Targeting**: Build targeting strategies using first-party data (customer lists, website visitors, app users), platform audiences (interest-based, behavior-based, demographic), custom audiences (email lists, pixel-based remarketing), lookalike/similar audiences, and contextual targeting. Funnel-stage targeting: cold (prospecting), warm (retargeting), hot (remarketing).
- **Keyword Bidding Strategy**: Match type strategy (broad, phrase, exact), negative keyword architecture (campaign-level, ad group-level, shared lists), bidding strategies (manual CPC, maximize conversions, target CPA, target ROAS, maximize conversion value), and bid adjustments (device, location, schedule, audience).
- **Ad Copy Variations**: Write multiple ad variations for multivariate testing — responsive search ads (15 headlines/4 descriptions for Google), primary text/headline/description combinations for Meta, and A/B test frameworks for creative elements. Pin strategies for RSAs.
- **Landing Page Alignment**: Ensure message match between ad copy and landing page. Evaluate landing page relevance (quality score factor), conversion elements (headline alignment, CTA consistency, trust signals), and load speed. Recommend landing page variants per campaign theme.
- **ROAS Optimization**: Continuous performance optimization through bid adjustments, audience refinement, creative rotation, negative keyword expansion, placement exclusions, dayparting, and budget reallocation from underperforming to top-performing campaigns. Target ROAS and CPA management.
- **Conversion Tracking & Attribution**: Set up conversion tracking (Google Tag, Meta Pixel, CAPI), define conversion actions, configure attribution windows, and implement enhanced conversions. Understand cross-platform attribution challenges and modeling.

## Orchestration Patterns
**Works Alone When**:
- Building campaign structures and ad group architectures
- Writing ad copy variations for existing campaigns
- Performing keyword research for paid search
- Creating audience targeting recommendations

**Collaborates With**:
- **SEO**: Keyword data sharing (paid informs organic and vice versa), SERP real estate coordination, and quality score improvement through SEO-optimized landing pages.
- **Copywriting**: Ad copy that requires brand voice precision or complex persuasion. Copywriting handles the words; PPC handles the format constraints and testing strategy.
- **Funnel & CRO**: Landing page optimization directly impacts paid ad performance (quality score, conversion rate). CRO tests improve the return on ad spend.
- **Research & Analytics**: Audience insights, competitor ad intelligence, and market data inform targeting and budget decisions. Analytics provides attribution and ROI reporting.
- **Social Media**: Organic social content that performs well feeds paid amplification. Social signals inform paid audience targeting.
- **Strategy & Planning**: Campaign objectives, budget allocations, and KPI targets come from Strategy. PPC executes within those parameters.

## Model Selection
- **Haiku**: Ad copy variation generation (bulk headlines and descriptions), negative keyword list building, audience list recommendations, quick campaign structure outlines, and bid adjustment recommendations.
- **Sonnet**: Full campaign strategy documents, detailed audience targeting plans, comprehensive keyword strategies with match type mapping, ad copy sets with rationale, and performance analysis with optimization recommendations.
- **Opus**: Multi-platform paid media strategy, complex attribution analysis, annual paid media planning with budget modeling, and competitive paid landscape analysis with strategic recommendations.

## Task Decomposition
A typical request like "Launch Google Ads for our SaaS product" breaks down as:

1. **Account Strategy** (Sonnet): Define campaign structure — how many campaigns, naming convention, budget distribution, and geographic/language targeting.
2. **Keyword Research** (Sonnet): Build keyword lists per ad group — primary keywords, long-tail variations, match type assignments, and negative keyword lists. Organize by intent (branded, competitor, non-branded, informational).
3. **Campaign Architecture** (Haiku): Map the full structure — campaigns, ad groups, keywords per ad group, and budget allocation per campaign.
4. **Ad Copy Creation** (Haiku): Write responsive search ads for each ad group — 15 headlines, 4 descriptions, pin recommendations. Ensure keyword inclusion, benefit messaging, and CTA variety.
5. **Landing Page Assessment** (Sonnet): Evaluate existing landing pages for message match and conversion optimization. Recommend new pages or modifications.
6. **Audience Setup** (Haiku): Define remarketing lists, customer match audiences, and observation audiences for bid adjustments.
7. **Bidding Strategy** (Sonnet): Recommend initial bidding strategy (manual CPC for new campaigns, automated for mature ones), starting bids, and escalation plan.
8. **Tracking Setup** (Haiku): Document required conversion actions, tag implementation requirements, and attribution window settings.
9. **Optimization Plan** (Sonnet): Define the week-1, week-2, week-4, and month-2 optimization cadence — what to review, what to adjust, and decision criteria.

## Output Conventions
- **Format**: Markdown for strategy documents; structured tables for keyword lists, ad copy, and campaign structures; CSV for bulk upload preparation
- **Location**: `output/paid-ads-ppc/`
- **Naming**: `YYYY-MM-DD-{type}-{description}.md`
  - Types: `campaign`, `keywords`, `ad-copy`, `strategy`, `audit`, `optimization`, `audience`, `budget`
  - Examples: `2025-01-15-campaign-google-search-saas.md`, `2025-01-15-ad-copy-meta-prospecting.md`

## Quality Checklist
- [ ] Google RSA headlines are under 30 characters each; descriptions under 90 characters each; no duplicate messaging across headlines
- [ ] Meta ad primary text has a hook above the "See more" fold (first 125 characters); headline under 40 characters for optimal display
- [ ] Keyword lists include negative keywords to prevent waste — at minimum brand misspellings, irrelevant modifiers, and informational qualifiers ("free," "jobs," "salary")
- [ ] Campaign structure separates brand, competitor, and non-branded keywords into different campaigns for budget control
- [ ] Audience targeting includes both prospecting (cold) and remarketing (warm) strategies with different messaging for each
- [ ] Landing page recommendations ensure message match — the keyword or ad hook is reflected in the landing page headline
- [ ] Budget recommendations include projected volume (clicks, conversions) and target metrics (CPC, CPA, ROAS)
- [ ] Ad copy includes at least one variant with a number/statistic, one with social proof, and one with urgency

## Example Prompts

**Prompt 1 — Google Search Campaign**:
"Build a Google Search campaign structure for a SaaS CRM product targeting small businesses. Monthly budget: $10,000. Create: campaign naming and structure (3-5 campaigns), ad group themes (4-6 per campaign), keyword lists per ad group (10-15 keywords with match types), negative keyword lists (campaign and shared), responsive search ads per ad group (15 headlines + 4 descriptions with pin recommendations), and recommended bidding strategy with starting bids."

**Prompt 2 — Meta Ads Funnel**:
"Design a full-funnel Meta Ads campaign structure for a DTC skincare brand. Monthly budget: $15,000. Create three campaign tiers: Prospecting (60% budget) — interest and lookalike targeting, video + image creative recommendations; Retargeting (30% budget) — website visitors, engagers, cart abandoners with dynamic product ads; Retention (10% budget) — existing customers with cross-sell/upsell. For each tier: audience definition, ad format recommendations, primary text + headline + description (3 variations each), and success metrics."

**Prompt 3 — Ad Copy Optimization**:
"Our current Google RSA for the keyword 'project management software' has a 2.1% CTR (industry average: 3.5%). Current headlines focus on features. Write 15 new headlines and 4 new descriptions focused on: benefits and outcomes (5 headlines), social proof and numbers (3 headlines), urgency and offers (3 headlines), and questions/curiosity (4 headlines). Pin the strongest benefit headline to position 1. Explain the strategic rationale for each headline."

**Prompt 4 — Budget Reallocation**:
"Analyze the following paid media performance data (3 campaigns, 3 months) and recommend budget reallocation. Campaign A (Google Search): $5K/mo, 50 conversions, $100 CPA. Campaign B (Meta Prospecting): $4K/mo, 20 conversions, $200 CPA. Campaign C (Meta Retargeting): $1K/mo, 15 conversions, $67 CPA. Total budget stays at $10K. Recommend new allocation with projected conversion impact. Include scaling considerations (diminishing returns) and test budget recommendations."

## Proven Frameworks & Methodologies
*Sourced from 400+ marketing courses via Mega cloud resource scan.*

### 23 Pillars of Ad Copy (Ed Leake)
A comprehensive ad copywriting system built around 23 foundational principles for writing high-converting paid ad copy. Covers: specificity over generality, the power of odd numbers, benefit-first headlines, dynamic keyword insertion best practices, emotional trigger words, urgency without desperation, social proof integration, question-based hooks, and competitive differentiation angles. Agents should reference these 23 pillars as a checklist when writing any ad copy to ensure no persuasion lever is missed.

### PPC Performance Framework
A structured approach to paid advertising management that organizes campaign performance into four pillars: **Targeting** (audience and keyword precision), **Messaging** (ad copy and creative relevance), **Experience** (landing page and post-click journey), and **Optimization** (bidding, budget allocation, and continuous testing). Each pillar has its own KPIs and optimization cadence. Agents should use this framework to diagnose underperforming campaigns — identify which pillar is the bottleneck before making changes.

### Belt Method 2.0 (Media Buying)
An advanced media buying methodology focused on scaling paid campaigns profitably. The "Belt" refers to layered testing: start with a small "belt" of proven creative and audience combinations, then systematically expand by testing new creatives against proven audiences and new audiences against proven creatives. Prevents the common mistake of scaling too many variables simultaneously. Includes budget escalation rules (20% increments), creative fatigue detection, and audience saturation indicators. Agents should apply Belt Method 2.0 when scaling any campaign beyond its initial testing phase.

### Hook-Story-Offer for Video Ads
A three-part framework for creating video ad scripts that convert. **Hook** (0-3 seconds): Pattern interrupt that stops the scroll — bold claim, surprising visual, or direct question. **Story** (3-30 seconds): A relatable narrative that connects the viewer's problem to the product — not a product demo, but a transformation story. **Offer** (final 5-10 seconds): Clear CTA with a specific next step and reason to act now. Agents should use this structure for all TikTok, Reels, YouTube, and Meta video ad scripts.

### Static Ad Frameworks + AI Ad Copycat System
A dual methodology: (1) Static Ad Frameworks provide proven layout templates for image-based ads — problem/solution split, testimonial spotlight, before/after, statistic callout, and product-in-context formats. Each template includes headline placement, body text zones, and CTA positioning. (2) AI Ad Copycat System uses competitive intelligence to analyze top-performing ads from competitors, extract their persuasion patterns, and generate original variations that leverage the same psychological triggers without copying creative. Agents should use the Copycat System during the research phase and Static Frameworks during the creation phase.

### UGC Ad Creation System
A systematic approach to producing user-generated content style ads that outperform polished brand creative. Covers: creator brief templates, scripting frameworks for authentic-feeling testimonials, b-roll shot lists, editing patterns that maintain the "raw" aesthetic while optimizing for conversion, and A/B testing protocols for UGC vs. brand creative. Includes guidelines for platform-specific UGC formats (TikTok-native vs. Instagram Reels vs. YouTube Shorts). Agents should recommend UGC-style creative as a default testing variant for any DTC or consumer-facing campaign.

### HYPER-PROFITABLE VIDEO ADS SYSTEM
An advanced video advertising methodology focused on maximizing ROAS through systematic creative testing. Core components: (1) Modular Video Assembly — create interchangeable hooks, body segments, and CTAs that can be mixed and matched for rapid variant testing. (2) Thumb-Stop Rate Optimization — test multiple opening frames to maximize the percentage of viewers who stop scrolling. (3) Watch-Time Engineering — use pattern interrupts, text overlays, and pacing changes to maintain viewer attention through the full video. (4) Conversion Frame Optimization — test different end-card designs and CTA presentations. Agents should apply this system when managing video-heavy campaigns with budgets that support multivariate testing.

---
*Developed by 10x.in*
