# 10X Vibe Marketer - Pre-Built Workflow Definitions

> Eight complete campaign workflow templates with phased task breakdowns, agent assignments, dependencies, and expected outputs.

---

## Workflow Index

| # | Workflow | Agents Used | Phases | Est. Output Files |
|---|----------|-------------|--------|-------------------|
| 1 | Full Launch | 10-12 | 4 | 20-30 |
| 2 | SEO Audit | 4-5 | 3 | 5-8 |
| 3 | Content Calendar | 3-4 | 3 | 3-5 |
| 4 | Competitor Analysis | 3-6 | 3 | 5-12 |
| 5 | Email Sequence | 3-4 | 3 | 4-6 |
| 6 | Social Media Blitz | 4-5 | 3 | 6-10 |
| 7 | Brand Refresh | 4-5 | 4 | 5-8 |
| 8 | Funnel Optimization | 5-7 | 3 | 6-10 |

---

## Workflow 1: Full Launch

### Description
The most comprehensive workflow in the system. Full Launch orchestrates a complete go-to-market campaign for a new product, feature, service, or major initiative. It moves through research, strategy, parallel multi-channel execution, and post-launch optimization. This workflow activates nearly every agent in the department and produces a complete marketing package ready for execution.

### Trigger Phrases
"full launch", "product launch", "go-to-market", "GTM campaign", "launch campaign", "new product marketing", "feature launch"

### Phases

#### Phase 1: Research & Intelligence
**Duration:** First
**Dependencies:** None (starting phase)

| Task | Agent | Model | Deliverable |
|------|-------|-------|-------------|
| Market research & sizing | research-analyst | opus | `output/research/market-research-{product}.md` |
| Competitive landscape analysis | research-analyst | opus | `output/research/competitive-landscape-{industry}.md` |
| Top 3-5 competitor deep dives | research-analyst (sub-tasks) | sonnet | `output/research/competitor-analysis-{name}.md` (x3-5) |
| Target audience research | research-analyst | opus | `output/research/audience-research-{segment}.md` |
| Keyword opportunity analysis | seo-specialist | sonnet | `output/seo/keyword-research-{product}.md` |

**Phase 1 Outputs:**
- Market research report with TAM/SAM/SOM
- Competitive landscape matrix (features, pricing, positioning)
- 3-5 individual competitor profiles
- Audience persona documents
- Keyword opportunity matrix

---

#### Phase 2: Strategy & Brand
**Duration:** After Phase 1 completion
**Dependencies:** Requires all Phase 1 outputs

| Task | Agent | Model | Deliverable |
|------|-------|-------|-------------|
| Campaign strategy & budget | strategy-planner | opus | `output/strategy/campaign-strategy-{name}.md` |
| KPI framework | strategy-planner | opus | `output/strategy/kpi-framework-{campaign}.md` |
| Brand messaging framework | brand-creative-director | opus | `output/brand/messaging-framework-{brand}.md` |
| Brand voice guidelines (if new) | brand-creative-director | opus | `output/brand/brand-voice-{brand}.md` |
| Creative brief for execution | brand-creative-director | opus | `output/brand/creative-brief-{campaign}.md` |
| Content strategy & calendar | content-strategist | sonnet | `output/strategy/content-calendar-{period}.md` |

**Phase 2 Outputs:**
- Campaign strategy with timeline, budget allocation, and channel priorities
- KPI and measurement framework
- Brand messaging framework (key messages, value props, elevator pitches)
- Brand voice guide (if not existing)
- Creative brief for all execution agents
- Content calendar aligned with launch timeline

---

#### Phase 3: Parallel Multi-Channel Execution
**Duration:** After Phase 2 completion
**Dependencies:** Requires campaign strategy, messaging framework, and creative brief

All agents in this phase work **in parallel** from the shared strategy and brand documents.

| Task | Agent | Model | Deliverable |
|------|-------|-------|-------------|
| Landing page copy | copywriter | sonnet | `output/copy/landing-page-{product}.md` |
| Ad copy (all platforms) | copywriter | sonnet | `output/copy/ad-copy-{platform}-{campaign}.md` (x2-3) |
| Blog launch post | copywriter | sonnet | `output/copy/blog-{product}-launch.md` |
| SEO content briefs | seo-specialist | sonnet | `output/seo/on-page-brief-{page}.md` (x3-5) |
| Technical SEO checklist | seo-specialist | sonnet | `output/seo/technical-checklist-{product}.md` |
| Social content plan & posts | social-media-manager | sonnet | `output/social/post-batch-{platform}-launch.md` (x3-4) |
| Social hashtag strategy | social-media-manager | sonnet | `output/social/hashtag-research-{product}.md` |
| Welcome email sequence | email-marketer | sonnet | `output/email/sequence-welcome-{product}.md` |
| Launch email blast | email-marketer | sonnet | `output/email/sequence-launch-blast.md` |
| Nurture sequence | email-marketer | sonnet | `output/email/sequence-nurture-{product}.md` |
| Google Ads campaign | paid-ads-specialist | sonnet | `output/ads/google-ads-campaign-{product}.md` |
| Meta Ads campaign | paid-ads-specialist | sonnet | `output/ads/meta-ads-campaign-{product}.md` |
| Audience targeting strategy | paid-ads-specialist | sonnet | `output/ads/audience-targeting-{campaign}.md` |
| Press release | outreach-pr-specialist | sonnet | `output/pr/press-release-{product}.md` |
| Media pitch templates | outreach-pr-specialist | sonnet | `output/pr/media-pitch-{campaign}.md` |
| Influencer outreach plan | outreach-pr-specialist | sonnet | `output/pr/influencer-strategy-{campaign}.md` |
| Community launch plan | community-manager | haiku | `output/community/community-strategy-launch.md` |
| Community event calendar | community-manager | haiku | `output/community/community-calendar-launch.md` |

**Phase 3 Outputs:**
- Landing page copy (hero, benefits, features, social proof, CTA sections)
- Ad copy sets for Google, Meta, and LinkedIn
- Blog launch announcement
- SEO content briefs for key pages
- Social media posts for 3-4 platforms
- 3 email sequences (welcome, launch blast, nurture)
- Paid ad campaign structures with targeting
- Press release and media pitches
- Influencer outreach plan
- Community launch activities

---

#### Phase 4: Optimization & QA
**Duration:** After Phase 3 completion
**Dependencies:** Requires all Phase 3 outputs

| Task | Agent | Model | Deliverable |
|------|-------|-------|-------------|
| Landing page CRO audit | funnel-cro-specialist | sonnet | `output/cro/landing-page-audit-{product}.md` |
| Funnel mapping & optimization | funnel-cro-specialist | sonnet | `output/cro/funnel-map-{product}.md` |
| A/B test plan | funnel-cro-specialist | sonnet | `output/cro/ab-test-plan-{campaign}.md` |
| Cross-channel consistency review | content-strategist | sonnet | `output/strategy/consistency-review-{campaign}.md` |

**Phase 4 Outputs:**
- Landing page audit with specific optimization recommendations
- Full funnel map with conversion estimates per stage
- Prioritized A/B test plan
- Cross-channel consistency report

### Total Estimated Agent Count: 10-12 agents (across all phases)

---

## Workflow 2: SEO Audit

### Description
A comprehensive search engine optimization audit that analyzes technical health, content quality, competitive positioning, and backlink profile. Delivers a prioritized action plan for improving organic search performance over 90 days.

### Trigger Phrases
"SEO audit", "site audit", "organic traffic audit", "search audit", "technical SEO check", "SEO health check"

### Phases

#### Phase 1: Parallel Audit Tracks
**Duration:** First
**Dependencies:** None (starting phase)

All three tracks run **in parallel**.

| Task | Agent | Model | Deliverable |
|------|-------|-------|-------------|
| Technical SEO audit | seo-specialist | sonnet | `output/seo/technical-audit-{domain}.md` |
| Content quality audit | content-strategist | sonnet | `output/strategy/content-audit-{domain}.md` |
| Competitive SEO analysis | research-analyst | opus | `output/research/competitive-landscape-{domain}-seo.md` |

**Phase 1 Outputs:**
- Technical audit (crawlability, indexing, speed, mobile, schema, Core Web Vitals)
- Content audit (thin content, duplicates, gaps, freshness, topic coverage)
- Competitive analysis (keyword gaps, content gaps, SERP feature opportunities)

---

#### Phase 2: Backlink & Deep Dive
**Duration:** After Phase 1 completion
**Dependencies:** Requires Phase 1 findings to prioritize deep dive areas

| Task | Agent | Model | Deliverable |
|------|-------|-------|-------------|
| Backlink profile audit | outreach-pr-specialist | sonnet | `output/pr/backlink-analysis-{domain}.md` |
| Keyword gap deep dive | seo-specialist | sonnet | `output/seo/keyword-research-{domain}-gaps.md` |

**Phase 2 Outputs:**
- Backlink health report (toxic links, anchor distribution, referring domains, link gap)
- Keyword gap analysis with opportunity prioritization

---

#### Phase 3: Synthesis & Action Plan
**Duration:** After Phase 2 completion
**Dependencies:** Requires all Phase 1 and Phase 2 outputs

| Task | Agent | Model | Deliverable |
|------|-------|-------|-------------|
| Final audit report synthesis | seo-specialist | sonnet | `output/seo/seo-audit-final-{domain}.md` |
| 90-day SEO action plan | seo-specialist | sonnet | `output/seo/seo-action-plan-{domain}.md` |

**Phase 3 Outputs:**
- Comprehensive audit report with executive summary, all findings, and priority matrix
- 90-day action plan with quick wins (week 1-2), medium-term (month 1-2), and long-term (month 2-3) initiatives

### Total Estimated Agent Count: 4 agents

---

## Workflow 3: Content Calendar

### Description
Creates a strategic content calendar for a specified period (typically monthly or quarterly). Includes topic research, pillar-cluster architecture, editorial planning, and distribution strategy. Ensures all content is aligned with SEO opportunities and business goals.

### Trigger Phrases
"content calendar", "content plan", "editorial calendar", "content schedule", "what should we write about", "content strategy"

### Phases

#### Phase 1: Research & Topic Discovery
**Duration:** First
**Dependencies:** None

| Task | Agent | Model | Deliverable |
|------|-------|-------|-------------|
| Keyword & topic research | seo-specialist | sonnet | `output/seo/keyword-research-{topic}-calendar.md` |
| Audience interest research | research-analyst | opus | `output/research/audience-research-{segment}-interests.md` |
| Competitor content analysis | research-analyst | opus | `output/research/competitor-content-analysis-{industry}.md` |

**Phase 1 Outputs:**
- Keyword matrix with search volume, difficulty, and content format recommendations
- Audience interest and pain point mapping
- Competitor content gap analysis

---

#### Phase 2: Strategy & Architecture
**Duration:** After Phase 1 completion
**Dependencies:** Requires Phase 1 research data

| Task | Agent | Model | Deliverable |
|------|-------|-------|-------------|
| Pillar-cluster architecture | content-strategist | sonnet | `output/strategy/pillar-cluster-{topic}.md` |
| Content calendar with topics | content-strategist | sonnet | `output/strategy/content-calendar-{period}.md` |
| Distribution strategy | content-strategist | sonnet | `output/strategy/distribution-plan-{period}.md` |

**Phase 2 Outputs:**
- Pillar-cluster topic map with internal linking strategy
- Full content calendar with topics, formats, channels, and dates
- Cross-channel distribution plan for each content piece

---

#### Phase 3: Content Briefs
**Duration:** After Phase 2 completion
**Dependencies:** Requires content calendar

| Task | Agent | Model | Deliverable |
|------|-------|-------|-------------|
| Content briefs for first month | content-strategist | sonnet | `output/strategy/content-brief-{topic}.md` (x4-8) |

**Phase 3 Outputs:**
- Detailed content briefs for the first month's articles (angle, outline, keywords, CTA, target length, reference sources)

### Total Estimated Agent Count: 3 agents

---

## Workflow 4: Competitor Analysis

### Description
Deep competitive intelligence workflow that analyzes multiple competitors across positioning, product, pricing, content, SEO, social, and advertising dimensions. Produces individual competitor profiles and a synthesized competitive landscape with strategic recommendations.

### Trigger Phrases
"competitor analysis", "competitive analysis", "analyze competitors", "competitive landscape", "competitive intelligence", "market landscape"

### Phases

#### Phase 1: Parallel Competitor Research
**Duration:** First
**Dependencies:** None

The research-analyst spawns one sub-task per competitor (typically 3-5).

| Task | Agent | Model | Deliverable |
|------|-------|-------|-------------|
| Competitor A deep dive | research-analyst (sub-task) | sonnet | `output/research/competitor-analysis-{name-a}.md` |
| Competitor B deep dive | research-analyst (sub-task) | sonnet | `output/research/competitor-analysis-{name-b}.md` |
| Competitor C deep dive | research-analyst (sub-task) | sonnet | `output/research/competitor-analysis-{name-c}.md` |
| Competitor D deep dive (if applicable) | research-analyst (sub-task) | sonnet | `output/research/competitor-analysis-{name-d}.md` |
| Competitor E deep dive (if applicable) | research-analyst (sub-task) | sonnet | `output/research/competitor-analysis-{name-e}.md` |

Each competitor profile covers:
- Company overview and positioning
- Product features and pricing
- Website and content strategy
- SEO footprint (estimated traffic, top keywords, domain authority)
- Social media presence and engagement
- Advertising strategy (if visible)
- Customer reviews and sentiment
- Strengths and weaknesses

**Phase 1 Outputs:**
- 3-5 individual competitor profile documents

---

#### Phase 2: Synthesis & Landscape
**Duration:** After Phase 1 completion
**Dependencies:** Requires all competitor profiles

| Task | Agent | Model | Deliverable |
|------|-------|-------|-------------|
| Competitive landscape synthesis | research-analyst | opus | `output/research/competitive-landscape-{industry}.md` |
| SWOT analysis | research-analyst | opus | `output/research/swot-analysis-{brand}.md` |

**Phase 2 Outputs:**
- Competitive landscape report with comparison matrix, positioning map, gap analysis
- SWOT analysis of your brand relative to the competitive landscape

---

#### Phase 3: Strategic Recommendations
**Duration:** After Phase 2 completion
**Dependencies:** Requires landscape synthesis

| Task | Agent | Model | Deliverable |
|------|-------|-------|-------------|
| Brand differentiation strategy | brand-creative-director | opus | `output/brand/positioning-strategy-{brand}.md` |
| Competitive counter-strategy | strategy-planner | opus | `output/strategy/competitive-strategy-{brand}.md` |

**Phase 3 Outputs:**
- Brand differentiation and messaging strategy based on competitive gaps
- Strategic recommendations for competitive positioning, messaging pivots, and channel priorities

### Total Estimated Agent Count: 3-6 agents (varies by competitor count)

---

## Workflow 5: Email Sequence

### Description
Designs and writes a complete email sequence from strategy through final copy. Covers segmentation, automation logic, email copy for every email in the sequence, subject line variations for testing, and a measurement framework.

### Trigger Phrases
"email sequence", "email campaign", "drip campaign", "nurture sequence", "welcome emails", "onboarding emails", "email automation", "email series"

### Phases

#### Phase 1: Strategy & Segmentation
**Duration:** First
**Dependencies:** None

| Task | Agent | Model | Deliverable |
|------|-------|-------|-------------|
| Audience segmentation strategy | email-marketer | sonnet | `output/email/segmentation-strategy-{campaign}.md` |
| Email sequence strategy | email-marketer | sonnet | `output/email/sequence-strategy-{name}.md` |
| Audience research (if needed) | research-analyst | opus | `output/research/audience-research-{segment}.md` |

**Phase 1 Outputs:**
- Segmentation strategy with segment definitions and personalization rules
- Sequence strategy with email count, cadence, goals per email, and automation triggers

---

#### Phase 2: Copy Production
**Duration:** After Phase 1 completion
**Dependencies:** Requires sequence strategy

| Task | Agent | Model | Deliverable |
|------|-------|-------|-------------|
| Full email sequence copy | copywriter | sonnet | `output/copy/email-copy-{sequence-name}.md` |
| Subject line A/B variations | copywriter | sonnet | `output/copy/subject-lines-{sequence-name}.md` |

**Phase 2 Outputs:**
- Complete copy for every email in the sequence (subject, preview text, body, CTA)
- 3-5 subject line variations per email for A/B testing

---

#### Phase 3: Optimization & Automation
**Duration:** After Phase 2 completion
**Dependencies:** Requires email copy

| Task | Agent | Model | Deliverable |
|------|-------|-------|-------------|
| Automation workflow design | email-marketer | sonnet | `output/email/automation-workflow-{name}.md` |
| A/B test plan | email-marketer | sonnet | `output/email/ab-test-plan-{campaign}.md` |

**Phase 3 Outputs:**
- Automation workflow diagram with triggers, conditions, delays, and branching
- A/B testing plan with hypotheses, variants, sample size requirements, and success criteria

### Total Estimated Agent Count: 3 agents

---

## Workflow 6: Social Media Blitz

### Description
A concentrated social media campaign across multiple platforms. Produces platform-specific content, hashtag strategies, engagement tactics, posting schedules, and paid social amplification plans. Designed for maximum social impact in a short timeframe.

### Trigger Phrases
"social media campaign", "social blitz", "social media push", "social content", "social campaign", "multi-platform social"

### Phases

#### Phase 1: Strategy & Research
**Duration:** First
**Dependencies:** None

| Task | Agent | Model | Deliverable |
|------|-------|-------|-------------|
| Social media strategy | social-media-manager | sonnet | `output/social/social-strategy-{campaign}.md` |
| Hashtag & trend research | social-media-manager | sonnet | `output/social/hashtag-research-{campaign}.md` |
| Competitor social analysis | research-analyst | opus | `output/research/competitor-social-analysis-{industry}.md` |
| Brand voice for social | brand-creative-director | opus | `output/brand/social-voice-guide-{brand}.md` |

**Phase 1 Outputs:**
- Cross-platform social strategy with platform priorities, content mix, and posting frequency
- Hashtag research with reach estimates and category organization
- Competitor social analysis (what's working, what's not, engagement benchmarks)
- Brand voice adaptation guide for social platforms

---

#### Phase 2: Content Creation
**Duration:** After Phase 1 completion
**Dependencies:** Requires strategy and voice guide

All platforms created **in parallel**.

| Task | Agent | Model | Deliverable |
|------|-------|-------|-------------|
| LinkedIn posts | social-media-manager | sonnet | `output/social/post-batch-linkedin-{campaign}.md` |
| Twitter/X posts | social-media-manager | sonnet | `output/social/post-batch-twitter-{campaign}.md` |
| Instagram posts & stories | social-media-manager | sonnet | `output/social/post-batch-instagram-{campaign}.md` |
| Facebook posts | social-media-manager | sonnet | `output/social/post-batch-facebook-{campaign}.md` |
| Social ad copy | copywriter | sonnet | `output/copy/ad-copy-social-{campaign}.md` |
| Social posting calendar | social-media-manager | sonnet | `output/social/social-calendar-{period}.md` |

**Phase 2 Outputs:**
- 10-20 posts per platform (LinkedIn, Twitter/X, Instagram, Facebook)
- Social ad copy for paid amplification
- Cross-platform posting calendar with optimal times

---

#### Phase 3: Amplification & Engagement
**Duration:** After Phase 2 completion
**Dependencies:** Requires content batch

| Task | Agent | Model | Deliverable |
|------|-------|-------|-------------|
| Paid social amplification plan | paid-ads-specialist | sonnet | `output/ads/social-ads-{campaign}.md` |
| Engagement playbook | social-media-manager | sonnet | `output/social/engagement-playbook-{campaign}.md` |
| Community activation plan | community-manager | haiku | `output/community/social-activation-{campaign}.md` |

**Phase 3 Outputs:**
- Paid social campaign structure with targeting and budget
- Engagement playbook (response templates, engagement tactics, escalation protocols)
- Community activation plan for amplifying social content through community channels

### Total Estimated Agent Count: 5 agents

---

## Workflow 7: Brand Refresh

### Description
A comprehensive brand evolution workflow that audits current brand perception, analyzes competitive positioning, and produces updated brand guidelines including voice, messaging, visual identity direction, and implementation plans. Used when a brand needs to modernize, reposition, or strengthen its identity.

### Trigger Phrases
"brand refresh", "rebrand", "brand update", "brand evolution", "brand guidelines", "brand identity", "brand strategy", "brand audit"

### Phases

#### Phase 1: Audit & Research
**Duration:** First
**Dependencies:** None

| Task | Agent | Model | Deliverable |
|------|-------|-------|-------------|
| Brand perception audit | brand-creative-director | opus | `output/brand/brand-audit-{brand}.md` |
| Competitive brand analysis | research-analyst | opus | `output/research/competitive-brand-analysis-{industry}.md` |
| Audience perception research | research-analyst | opus | `output/research/audience-brand-perception-{brand}.md` |

**Phase 1 Outputs:**
- Current brand audit (voice consistency, messaging effectiveness, visual cohesion)
- Competitive brand landscape (how competitors position themselves)
- Audience perception data (how the target audience sees the brand vs. competitors)

---

#### Phase 2: Strategy & Positioning
**Duration:** After Phase 1 completion
**Dependencies:** Requires audit findings and competitive data

| Task | Agent | Model | Deliverable |
|------|-------|-------|-------------|
| Brand positioning strategy | strategy-planner | opus | `output/strategy/positioning-strategy-{brand}.md` |
| Brand narrative & story | brand-creative-director | opus | `output/brand/brand-story-{brand}.md` |

**Phase 2 Outputs:**
- Brand positioning strategy with perceptual map, differentiation pillars, and value proposition
- Brand story and narrative (origin, mission, vision, values, purpose)

---

#### Phase 3: Brand System Development
**Duration:** After Phase 2 completion
**Dependencies:** Requires positioning strategy

| Task | Agent | Model | Deliverable |
|------|-------|-------|-------------|
| Brand voice & tone guide | brand-creative-director | opus | `output/brand/brand-voice-{brand}.md` |
| Messaging framework | brand-creative-director | opus | `output/brand/messaging-framework-{brand}.md` |
| Visual identity direction | brand-creative-director | opus | `output/brand/visual-identity-{brand}.md` |

**Phase 3 Outputs:**
- Brand voice guide (personality attributes, tone spectrum, do's/don'ts, example copy)
- Messaging framework (tagline, elevator pitch, value props, key messages per audience)
- Visual identity direction (color palette, typography, imagery style, logo usage guidelines)

---

#### Phase 4: Implementation Planning
**Duration:** After Phase 3 completion
**Dependencies:** Requires brand system documents

| Task | Agent | Model | Deliverable |
|------|-------|-------|-------------|
| Brand guidelines compilation | brand-creative-director | opus | `output/brand/brand-guidelines-{brand}.md` |
| Implementation roadmap | content-strategist | sonnet | `output/strategy/brand-rollout-plan-{brand}.md` |

**Phase 4 Outputs:**
- Comprehensive brand guidelines document (single source of truth)
- Brand rollout implementation plan (timeline, touchpoints to update, priority order)

### Total Estimated Agent Count: 4 agents

---

## Workflow 8: Funnel Optimization

### Description
Systematic conversion rate optimization workflow that maps the existing funnel, identifies bottlenecks through data analysis and page audits, then produces specific optimization recommendations and A/B test plans for each funnel stage. Designed to improve conversion rates and reduce cost-per-acquisition.

### Trigger Phrases
"funnel optimization", "conversion optimization", "CRO", "improve conversions", "landing page optimization", "reduce bounce rate", "improve conversion rate", "fix our funnel"

### Phases

#### Phase 1: Analysis & Diagnosis
**Duration:** First
**Dependencies:** None

| Task | Agent | Model | Deliverable |
|------|-------|-------|-------------|
| Full funnel mapping & analysis | funnel-cro-specialist | sonnet | `output/cro/funnel-map-{name}.md` |
| Conversion benchmark research | research-analyst | opus | `output/research/conversion-benchmarks-{industry}.md` |
| Competitor funnel analysis | research-analyst | opus | `output/research/competitor-funnel-analysis-{industry}.md` |

**Phase 1 Outputs:**
- Complete funnel map with stages, conversion rates, and identified bottlenecks
- Industry conversion benchmarks for comparison
- Competitor funnel analysis (what competitors do differently at each stage)

---

#### Phase 2: Parallel Optimization Tracks
**Duration:** After Phase 1 completion
**Dependencies:** Requires funnel map and bottleneck identification

Optimization tracks are deployed **in parallel**, targeting specific funnel stages.

| Task | Agent | Model | Deliverable |
|------|-------|-------|-------------|
| Landing page audits (1-3 pages) | funnel-cro-specialist | sonnet | `output/cro/landing-page-audit-{page}.md` (x1-3) |
| Landing page copy optimization | copywriter | sonnet | `output/copy/landing-page-optimized-{page}.md` (x1-3) |
| Email conversion optimization | email-marketer | sonnet | `output/email/conversion-optimization-{sequence}.md` |
| Ad-to-page alignment audit | paid-ads-specialist | sonnet | `output/ads/ad-page-alignment-{campaign}.md` |
| SEO landing page optimization | seo-specialist | sonnet | `output/seo/seo-landing-optimization-{page}.md` |

**Phase 2 Outputs:**
- Landing page audits with specific element-level recommendations
- Optimized landing page copy (hero, benefits, CTAs, social proof)
- Email sequence conversion optimization recommendations
- Ad-to-landing-page message match audit
- SEO optimization for organic landing pages

---

#### Phase 3: Test Plan & Prioritization
**Duration:** After Phase 2 completion
**Dependencies:** Requires all optimization recommendations

| Task | Agent | Model | Deliverable |
|------|-------|-------|-------------|
| Prioritized A/B test plan | funnel-cro-specialist | sonnet | `output/cro/ab-test-plan-{campaign}.md` |
| CRO implementation roadmap | funnel-cro-specialist | sonnet | `output/cro/cro-roadmap-{name}.md` |
| Funnel optimization report | funnel-cro-specialist | sonnet | `output/cro/funnel-optimization-{name}.md` |

**Phase 3 Outputs:**
- Prioritized A/B test plan (ICE scored: Impact, Confidence, Effort)
- CRO implementation roadmap (quick wins, medium-term, long-term)
- Final funnel optimization report with all recommendations consolidated

### Total Estimated Agent Count: 5-6 agents

---

## Workflow Dependency Legend

```
DEPENDENCY TYPES:
=================

[Phase A] -----> [Phase B]       Phase B starts AFTER Phase A completes
                                  (sequential dependency)

[Task 1] --+
           +--> [Phase B]       Phase B starts after BOTH tasks complete
[Task 2] --+                     (merge dependency)

[Phase A] -----> [Task 1]       Tasks within a phase run in PARALLEL
            +--> [Task 2]       (fan-out from shared input)
            +--> [Task 3]

[Phase A] -----> [Phase B] -----> [Phase C]    Linear chain
                                                (strict sequence)
```

## Cross-Workflow Composition

Workflows can be chained together for larger initiatives:

```
PRODUCT LAUNCH (MAXIMUM):
  Competitor Analysis --> Brand Refresh --> Full Launch --> Funnel Optimization
  (4 weeks total)

CONTENT GROWTH INITIATIVE:
  SEO Audit --> Content Calendar --> (repeat monthly)
  (ongoing)

CONVERSION SPRINT:
  Funnel Optimization --> Email Sequence (for optimized nurture)
  (2 weeks)

SOCIAL + EMAIL COMBO:
  Social Media Blitz + Email Sequence (run in parallel with shared messaging)
  (1 week)
```

---

## Workflow Selection Quick Reference

| Your Situation | Recommended Workflow |
|---------------|---------------------|
| Launching something new | **Full Launch** |
| Organic traffic needs help | **SEO Audit** |
| Need a content plan | **Content Calendar** |
| Need to understand the market | **Competitor Analysis** |
| Building email automation | **Email Sequence** |
| Social media push needed | **Social Media Blitz** |
| Brand feels outdated | **Brand Refresh** |
| Conversions are too low | **Funnel Optimization** |
| Not sure / want everything | **Full Launch** (most comprehensive) |
| Budget-constrained | **Content Calendar** or **Email Sequence** (smallest agent count) |

---

*Developed by 10x.in*
