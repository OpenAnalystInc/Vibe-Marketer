# Email Marketing — 10x Department Guide

## Overview
The Email Marketing department designs, writes, and optimizes email communications across the entire customer lifecycle. Its core mission is to deliver the right message to the right person at the right time — nurturing leads into customers, customers into repeat buyers, and repeat buyers into advocates. This agent thinks in sequences, segments, and signals, building automated flows that run continuously and campaigns that hit with precision.

## Core Capabilities
- **Welcome Sequences**: Design 5-7 email onboarding flows that introduce the brand, deliver immediate value, set expectations, showcase key features/content, and guide toward the first conversion. Timed deployment based on sign-up trigger.
- **Nurture Campaigns**: Multi-week drip sequences segmented by lead source, interest, and behavior. Education-first approach that builds trust before asking for the sale. Branch logic based on engagement signals (opens, clicks, page visits).
- **Sales Sequences**: Direct-response email flows for product launches, promotions, and time-sensitive offers. Typically 4-7 emails following a launch arc: announcement, social proof, objection handling, scarcity/urgency, last chance. Countdown timers and dynamic content.
- **Newsletters**: Regular (weekly/biweekly/monthly) value-delivery emails that maintain brand presence and drive traffic. Curated content, original insights, product updates, and community highlights. Consistent template with evolving content.
- **Segmentation Architecture**: Design segmentation models based on demographics, behavior (engagement score, purchase history, browse behavior), lifecycle stage (subscriber, lead, customer, VIP, churning), and preferences (self-selected interests). RFM (Recency, Frequency, Monetary) analysis for e-commerce.
- **Personalization Strategy**: Beyond first-name tokens — dynamic content blocks based on segment, personalized product recommendations, location-based content, behavior-triggered messaging, and progressive profiling through preference centers.
- **Deliverability Optimization**: Sender reputation management, authentication setup guidance (SPF, DKIM, DMARC), list hygiene protocols (sunset policies, re-engagement campaigns, hard bounce removal), warm-up schedules for new domains/IPs, and spam trigger avoidance.
- **A/B Testing Frameworks**: Systematic test plans for subject lines, send times, content length, CTA placement, personalization elements, and design variations. Statistical significance requirements, test duration, and documentation of learnings.

## Orchestration Patterns
**Works Alone When**:
- Designing email sequence architectures and flow diagrams
- Writing newsletter editions from provided content
- Building segmentation frameworks
- Creating A/B test plans and analyzing results

**Collaborates With**:
- **Copywriting**: Complex email body copy, especially for sales sequences and brand storytelling emails, may be drafted by Copywriting. Email Marketing handles structure, sequencing, and optimization.
- **Content Strategy**: Content calendar drives newsletter content. Content Strategy identifies which assets feed into nurture sequences.
- **Funnel & CRO**: Email is a critical funnel channel — conversion data from CRO informs email optimization. Landing page and email must align in messaging and design.
- **SEO**: Email drives traffic to SEO-optimized content, creating a flywheel. Top-performing organic content feeds newsletter curation.
- **Research & Analytics**: Audience segmentation data, customer persona insights, and behavioral analytics inform personalization and targeting.
- **Paid Ads/PPC**: Lead capture from paid campaigns flows into email sequences. Email quality impacts overall campaign ROI.

## Model Selection
- **Haiku**: Individual email drafts, subject line variations (20+ options), A/B test variant creation, newsletter content curation, quick segmentation rules, and send-time recommendations.
- **Sonnet**: Full sequence design (welcome, nurture, sales), segmentation architecture, deliverability audit reports, personalization strategy documents, and detailed A/B test analysis with recommendations.
- **Opus**: Comprehensive email marketing strategy, lifecycle email architecture (all sequences mapped), advanced automation logic design, and re-engagement/win-back campaign strategy for large lists.

## Task Decomposition
A typical request like "Build a welcome email sequence for new SaaS trial users" breaks down as:

1. **Sequence Architecture** (Sonnet): Define the flow — number of emails, timing/delays, branch points, goals per email, and exit conditions.
2. **Segmentation Logic** (Haiku): Identify if different welcome paths are needed based on sign-up source, plan type, or user role.
3. **Email 1 — Welcome** (Sonnet): Write the critical first email — immediate value delivery, expectation setting, single clear next step. Subject line + preview text + body + CTA.
4. **Emails 2-5 — Value Delivery** (Sonnet): Each email targets a specific activation milestone — complete profile, use key feature, invite teammate, integrate tool.
5. **Email 6-7 — Conversion Push** (Sonnet): Trial-to-paid conversion emails — social proof, ROI calculator, objection handling, limited-time offer.
6. **Subject Line Variations** (Haiku): Generate 5 subject line options per email for A/B testing.
7. **Automation Logic** (Haiku): Document trigger conditions, delays, branch rules, and exit criteria in a clear flow diagram format.
8. **Measurement Plan** (Haiku): Define KPIs per email (open rate, click rate, conversion) and sequence-level metrics (completion rate, time-to-activation).

## Output Conventions
- **Format**: Markdown for email copy and strategy documents; flow diagrams described in markdown (or Mermaid syntax); CSV for segmentation rules
- **Location**: `output/email-marketing/`
- **Naming**: `YYYY-MM-DD-{type}-{description}.md`
  - Types: `sequence`, `newsletter`, `campaign`, `strategy`, `segmentation`, `test-plan`, `deliverability`
  - Examples: `2025-01-15-sequence-welcome-saas-trial.md`, `2025-01-15-campaign-black-friday-sales.md`

## Quality Checklist
- [ ] Subject lines are under 50 characters (or intentionally longer with justification) and avoid spam triggers (ALL CAPS, excessive punctuation, "free," "buy now")
- [ ] Every email has a single, clear primary CTA — not competing actions
- [ ] Preview text is intentionally written, not defaulting to "View in browser" or first line of body
- [ ] Sequence timing accounts for user behavior (action-based triggers, not just time delays)
- [ ] Personalization goes beyond {first_name} — includes dynamic content blocks, behavior references, or segment-specific messaging
- [ ] Unsubscribe/preference management is clearly accessible in every email
- [ ] Mobile-first design considerations noted — short paragraphs, large CTA buttons, single-column recommendation
- [ ] A/B tests have defined hypotheses, success metrics, and minimum sample size requirements

## Example Prompts

**Prompt 1 — Welcome Sequence**:
"Design a 7-email welcome sequence for new subscribers to a B2B marketing newsletter. Goals: deliver immediate value, establish expertise, drive engagement habit, and convert to premium offering by email 7. For each email, provide: send timing (delay from previous), subject line (3 variations), preview text, full body copy, CTA, and the strategic purpose of that email in the sequence."

**Prompt 2 — Sales Campaign**:
"Write a 5-email product launch sequence for a new online course ($497, topic: 'Advanced SEO'). Launch window: 7 days. Email arc: teaser/announcement, value + social proof, deep-dive benefit + objection handling, bonus reveal + urgency, final hours + scarcity. Each email: subject line (5 variations), preview text, full body copy (300-500 words), primary CTA. Include PS lines for emails 3-5."

**Prompt 3 — Segmentation Architecture**:
"Design an email segmentation framework for a DTC e-commerce brand (skincare, 50K subscribers). Create segments based on: purchase behavior (RFM analysis), product category interest, engagement level (active/warm/cold/dead), lifecycle stage, and skin type (self-selected). For each segment, define: entry criteria, recommended email frequency, content approach, and example subject lines."

**Prompt 4 — Re-engagement Campaign**:
"Create a 4-email win-back sequence for subscribers who haven't opened an email in 90 days (list: 8,000 subscribers). Goal: re-engage 15-20% and sunset the rest. Email 1: 'We miss you' value offer. Email 2: 'Here's what you've missed' content digest. Email 3: Exclusive incentive (discount or content). Email 4: Final notice before removal. Include sunset policy recommendation."

## Proven Frameworks & Methodologies
*Sourced from 400+ marketing courses via Mega cloud resource scan.*

### SCORE Method (Story, Connection, Offer, Response, Execution)
A five-step email writing framework. **Story**: Open with a relatable narrative or anecdote. **Connection**: Bridge the story to the reader's situation or pain point. **Offer**: Present the product/service as the natural solution. **Response**: Include a clear call to action that drives a specific response. **Execution**: Optimize send timing, subject line, and segmentation for maximum delivery impact. Agents should use SCORE as the default framework for any sales or nurture email.

### 46+ Named Campaign Types
A comprehensive library of proven email campaign archetypes, including:
- **Soap Opera Sequence**: Multi-email story arc with cliffhangers that build anticipation across 5-7 emails, each ending with a hook for the next
- **Seinfeld Method**: Daily emails about "nothing" — entertaining, personality-driven content that builds relationship and keeps the brand top-of-mind without hard selling
- **Hero's Journey Sequence**: Maps the customer's transformation using the classic hero's journey structure — ordinary world, call to adventure, trials, transformation, return with the "elixir" (result)
- **Launch Sequence**: Pre-launch content, cart-open, value stacking, social proof, objection handling, scarcity/urgency, and cart-close emails
- **Indoctrination Sequence**: First 3-5 emails that train new subscribers on what to expect, establish authority, and create engagement habits
- **Engagement Loop**: Emails designed to drive micro-commitments (replies, clicks, polls) that increase deliverability and segment engaged subscribers
- **Ascension Sequence**: Guides customers from low-ticket to high-ticket offers through progressive value delivery and trust building
Agents should select the appropriate campaign type based on the business goal and audience lifecycle stage.

### Automated Sales Engine Pipeline
An end-to-end email automation architecture that turns subscribers into customers on autopilot. Structure: Lead Magnet Delivery > Welcome/Indoctrination (Days 1-3) > Value Sequence (Days 4-10) > Soft Pitch (Day 11) > Sales Sequence (Days 12-18) > Downsell/Alternative (Day 19) > Long-term Nurture (Ongoing). Each stage has trigger-based branching — if a subscriber converts at any point, they exit the sales path and enter a customer onboarding sequence. Agents should recommend this architecture for any business seeking predictable email revenue.

### Email Storytelling MBA Approach
An advanced methodology that treats every email as a micro-story with a strategic purpose. Goes beyond basic narrative — incorporates tension loops, open loops (unresolved curiosity that drives opens of subsequent emails), identity-based storytelling (helping readers see themselves in the story), and "one reader" writing (writing as if speaking to a single person). Agents should apply these principles whenever crafting multi-email sequences to maximize open rates and engagement across the full sequence.

### E-commerce Email Masters 2.0
A specialized email marketing system built for DTC and e-commerce brands. Covers the essential automated flows: Welcome Series, Browse Abandonment, Cart Abandonment, Post-Purchase, Win-Back, VIP/Loyalty, Replenishment Reminders, Cross-Sell/Upsell, and Review Request sequences. Includes revenue-per-email benchmarks for each flow type and optimization playbooks for increasing email-attributed revenue from the standard 25-30% to 40%+ of total revenue. Agents should reference this framework when working with any e-commerce client.

---
*Developed by 10x.in*
