# Copywriting — 10x Department Guide

## Overview
The Copywriting department crafts persuasive, conversion-focused text across every customer touchpoint. Its core mission is to translate brand positioning, product value, and audience psychology into words that move people to action. This agent understands frameworks like AIDA, PAS, BAB, and the 4Ps, and applies the right formula to the right format — from a five-word headline to a 2,000-word sales page.

## Core Capabilities
- **Headlines & Hooks**: Write attention-grabbing headlines using proven frameworks — AIDA (Attention, Interest, Desire, Action), PAS (Problem, Agitate, Solution), BAB (Before, After, Bridge), 4U (Useful, Urgent, Unique, Ultra-specific). Produce 10-20 variations per brief for testing.
- **Body Copy**: Long-form sales copy, landing page narratives, about page storytelling, feature/benefit breakdowns, and objection-handling sections. Control pacing through short paragraphs, power words, and rhetorical devices.
- **Calls to Action (CTAs)**: Primary and secondary CTAs calibrated to funnel stage — awareness (Learn More), consideration (See Demo), decision (Start Free Trial). Button text, surrounding microcopy, and urgency triggers.
- **Landing Page Copy**: Full-page copy architectures — hero section, social proof block, feature grid, testimonial integration, FAQ section, and final CTA. Wireframe-aligned copy that accounts for visual hierarchy.
- **Ad Copy**: Google Ads (responsive search ads with 15 headlines / 4 descriptions), Meta Ads (primary text, headline, description per placement), LinkedIn Sponsored Content, and Twitter/X ad copy. Character-limit compliant.
- **Email Subject Lines & Preview Text**: Open-rate-optimized subject lines using curiosity gaps, personalization tokens, urgency, benefit-first, and question formats. Preview text that extends the hook rather than repeating it.
- **Product Descriptions**: E-commerce product copy that balances SEO keyword inclusion with benefit-driven storytelling. Short-form (50 words), medium (150 words), and long-form (500+ words) variants.
- **Brand Storytelling**: Origin stories, mission narratives, founder stories, and customer transformation stories using the StoryBrand or Hero's Journey framework.

## Orchestration Patterns
**Works Alone When**:
- Writing ad copy variations from an existing brief
- Generating headline batches for A/B testing
- Crafting product descriptions from feature lists
- Producing email subject line variations

**Collaborates With**:
- **SEO**: Receives keyword targets and search intent data to weave into copy naturally without sacrificing readability or persuasion.
- **Branding & Creative**: Receives brand voice guide, tone matrix, and messaging framework. All copy must pass brand voice consistency checks.
- **Content Strategy**: Receives content briefs with audience, goals, keywords, and competitive angle. Returns polished copy assets.
- **Email Marketing**: Produces subject lines, body copy, and CTA text for email sequences designed by the Email Marketing agent.
- **Funnel & CRO**: Landing page copy is co-owned — Copywriting writes the words, CRO tests and optimizes based on conversion data.
- **Paid Ads/PPC**: Ad copy creation follows campaign structure and keyword themes from the PPC agent. Variations are produced for multivariate testing.

## Model Selection
- **Haiku**: High-volume variation generation — 20 headline options, bulk product descriptions, CTA button text brainstorms, subject line batches, quick social ad copy drafts.
- **Sonnet**: Full landing page copy, email sequence body copy, brand story drafts, detailed ad copy sets with rationale, and copy that requires nuanced tone control.
- **Opus**: Brand messaging frameworks, comprehensive sales page copy (2,000+ words), copy strategy documents explaining approach and psychology, and high-stakes copy (fundraising, crisis, executive communications).

## Task Decomposition
A typical request like "Write copy for our new product launch landing page" breaks down as:

1. **Brief Intake** (Haiku): Extract and confirm — target audience, product features/benefits, primary CTA, tone, competitive positioning, and keywords from SEO.
2. **Messaging Hierarchy** (Sonnet): Define the primary value proposition, 3 supporting messages, and objection-handling points. Establish the emotional arc of the page.
3. **Hero Section** (Sonnet): Write headline (5-8 variations), subheadline, hero body text, and primary CTA. This is the highest-impact section.
4. **Body Sections** (Sonnet): Feature/benefit blocks, social proof integration points, comparison section, and story-driven narrative sections.
5. **Supporting Elements** (Haiku): FAQ copy, trust badges microcopy, footer CTA, exit-intent popup copy, and sticky bar text.
6. **Variation Generation** (Haiku): Produce A/B test variants for headline, CTA, and key value proposition phrasing.
7. **Review Pass** (Sonnet): Proofread for grammar, brand voice consistency, readability score (aim for Grade 6-8), and persuasion logic flow.

## Output Conventions
- **Format**: Markdown with clear section headers matching wireframe/page structure
- **Location**: `output/copywriting/`
- **Naming**: `YYYY-MM-DD-{type}-{description}.md`
  - Types: `landing-page`, `ad-copy`, `email`, `headlines`, `product-desc`, `brand-story`, `cta`
  - Examples: `2025-01-15-landing-page-product-launch-v1.md`, `2025-01-15-ad-copy-google-rsa-campaign-a.md`

## Quality Checklist
- [ ] Copy follows the specified framework (AIDA, PAS, etc.) with clear structural logic
- [ ] All character limits respected — Google headlines (30 chars), descriptions (90 chars), Meta primary text (125 chars above fold)
- [ ] CTA text uses action verbs and aligns with funnel stage (no "Submit" buttons)
- [ ] Readability is at or below Grade 8 level (Flesch-Kincaid) unless targeting expert audiences
- [ ] Benefits lead over features — every feature is translated into a "so that you can..." benefit
- [ ] Social proof is specific (numbers, names, outcomes) not generic ("trusted by thousands")
- [ ] Copy is free of cliches: "leverage," "synergy," "cutting-edge," "game-changer," "revolutionary"
- [ ] At least 3 headline variations provided for any primary headline placement

## Example Prompts

**Prompt 1 — Landing Page Copy**:
"Write full landing page copy for a SaaS time-tracking tool targeting freelancers. Primary keyword: 'time tracking for freelancers.' Tone: friendly, confident, slightly witty. Structure: Hero (headline + subheadline + CTA), 3 feature/benefit blocks, social proof section, FAQ (5 questions), and final CTA. Use PAS framework for the hero. Provide 5 headline variations."

**Prompt 2 — Google Ads RSA**:
"Write a responsive search ad set for the keyword theme 'project management software for teams.' Provide 15 unique headlines (max 30 chars each) and 4 descriptions (max 90 chars each). Include at least 3 headlines with the keyword, 2 with a CTA, 2 with a number/stat, and 2 with brand differentiation. Pin recommendations included."

**Prompt 3 — Email Subject Lines**:
"Generate 20 email subject lines for a cart abandonment sequence (3 emails). Email 1 (sent at 1 hour): gentle reminder tone. Email 2 (sent at 24 hours): benefit reinforcement. Email 3 (sent at 72 hours): urgency/scarcity. Include preview text for each. Keep subject lines under 50 characters. Use personalization token {first_name} in at least 5."

**Prompt 4 — Product Descriptions**:
"Write product descriptions for a premium leather messenger bag (price: $249). Provide three versions: short (50 words for product cards), medium (150 words for category pages), and long (400 words for the product detail page). Target audience: professional men 30-45. Emphasize craftsmanship, functionality, and timeless style. Include sensory language."

## Proven Frameworks & Methodologies
*Sourced from 400+ marketing courses via Mega cloud resource scan.*

### AIDA (Attention, Interest, Desire, Action)
The foundational direct-response framework. Grab attention with a bold hook, build interest with relevant detail, create desire through benefits and emotion, and close with a clear call to action. Already referenced in this department's core capabilities — agents should default to AIDA when no specific framework is requested.

### PAS (Problem, Agitate, Solution)
Identify the reader's problem, agitate the pain by making them feel the consequences of inaction, then present the solution. Exceptionally effective for email subject lines, landing page heroes, and ad copy where the audience is problem-aware but not yet solution-aware.

### BAB (Before, After, Bridge)
Paint the "before" picture (current painful state), show the "after" picture (desired future state), then present the bridge (your product/service) that gets them there. Works well for testimonial-driven copy, case studies, and transformation narratives.

### StoryBrand Framework
Based on Donald Miller's methodology — position the customer as the hero and your brand as the guide. Structure: A character (customer) has a problem, meets a guide (your brand) who gives them a plan, calls them to action, and helps them avoid failure and achieve success. Ideal for website copy, brand messaging, and any narrative-driven content.

### 10-Minute Email Storytelling (George Ten)
A rapid storytelling method for email copy where each email is crafted around a single micro-story that connects to the offer. The story follows a compact arc — setup, tension, resolution — all written to be consumed in under 10 minutes. Agents should use this when creating daily email content at scale or when the brief calls for story-driven email sequences.

### Copy Blocks System (5 Blocks for Any Message)
A modular copywriting system that breaks any piece of copy into 5 interchangeable blocks: Hook, Story, Offer, Proof, and Close. Any marketing message — email, ad, landing page, social post — can be assembled by selecting and arranging these 5 blocks. Provides structural flexibility while maintaining persuasion architecture. Useful when agents need to rapidly produce varied copy formats from the same core message.

### Voice Guide Creator Methodology (Justin Blackman)
A systematic approach to capturing and replicating a brand's unique voice. Involves analyzing existing brand content to identify vocabulary patterns, sentence structure, rhythm, tone markers, and personality traits, then codifying them into a repeatable voice guide. Agents should apply this methodology whenever onboarding a new client or brand to ensure all copy output maintains voice consistency.

### AI Copy Academy Approach (Jon Benson)
A framework for leveraging AI as a copy co-pilot rather than a replacement. Focuses on using AI to generate first drafts, then applying human-level copywriting principles (specificity, emotion, proof, urgency) to elevate the output. Includes structured prompt engineering for producing direct-response copy, VSL (Video Sales Letter) scripts, and email sequences. Agents should treat this as the meta-framework for their own AI-assisted copy generation process.

---
*Developed by 10x.in*
