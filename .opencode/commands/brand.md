<!-- AUTO-GENERATED from .claude/ — DO NOT EDIT DIRECTLY. Run: npm run sync:opencode -->

---
description: "Branding and creative direction"
---

# /brand - Branding & Creative

Access the branding department for brand voice development, identity guidelines, messaging frameworks, positioning strategy, and creative direction. Spawns brand-creative-director agent with explicit Task() calls.

## Instructions

When the user runs `/brand`, follow these steps IN ORDER:

---

## STEP 1: Determine Branding Task Type

If the user provided an argument (e.g., `/brand voice`), map it via the table below and skip to STEP 2.

Otherwise, use `AskUserQuestion` to present options:

```typescript
AskUserQuestion({
  questions: [{
    question: "What branding work do you need?",
    header: "🎨 Brand & Creative Department",
    options: [
      { label: "Brand Voice Guide", description: "Define your brand's tone, personality, vocabulary, and communication style" },
      { label: "Identity Guidelines", description: "Create comprehensive brand identity guidelines document" },
      { label: "Messaging Framework", description: "Build a messaging hierarchy — tagline, value props, elevator pitch, proof points" },
      { label: "Brand Positioning", description: "Define your market position relative to competitors — unique differentiation" },
      { label: "Brand Story", description: "Craft your origin story, mission narrative, and brand manifesto" },
      { label: "Naming & Taglines", description: "Generate name ideas, tagline options, and positioning statements" },
      { label: "Brand Audit", description: "Assess current brand consistency, perception, and alignment across channels" },
      { label: "Brand Refresh", description: "Full brand overhaul — audit current brand, then rebuild voice, messaging, and guidelines" }
    ],
    multiSelect: false
  }]
})
```

---

## STEP 2: Argument Mapping

| Argument | Task Type |
|----------|-----------|
| `voice` or `tone` | Brand Voice Guide |
| `identity` or `guidelines` | Identity Guidelines |
| `messaging` or `framework` | Messaging Framework |
| `positioning` or `position` | Brand Positioning |
| `story` or `narrative` or `manifesto` | Brand Story |
| `naming` or `tagline` or `taglines` | Naming & Taglines |
| `audit` or `review` | Brand Audit |
| `refresh` or `overhaul` | Brand Refresh |

---

## STEP 3: Gather Context

Use `AskUserQuestion` to collect information. Ask questions based on the task type.

### Core Questions (ALL tasks)

```typescript
AskUserQuestion({
  questions: [
    {
      question: "Tell me about your business — what do you do and who do you serve?",
      header: "Business Overview",
      allowFreeText: true
    },
    {
      question: "How would you describe your ideal brand personality?",
      header: "Brand Personality",
      options: [
        { label: "Professional & Trustworthy", description: "Corporate, reliable, authoritative (e.g., IBM, McKinsey)" },
        { label: "Innovative & Bold", description: "Cutting-edge, disruptive, forward-thinking (e.g., Tesla, Apple)" },
        { label: "Friendly & Approachable", description: "Warm, helpful, human (e.g., Mailchimp, Slack)" },
        { label: "Luxurious & Premium", description: "Elegant, exclusive, aspirational (e.g., Rolex, Aesop)" },
        { label: "Playful & Fun", description: "Witty, energetic, youthful (e.g., Duolingo, Old Spice)" },
        { label: "Mission-Driven & Purpose-Led", description: "Values-first, community-focused (e.g., Patagonia, TOMS)" },
        { label: "Not sure yet", description: "Help me figure out the right personality" }
      ],
      multiSelect: false
    }
  ]
})
```

### Task-Specific Questions

**Brand Voice Guide:**
```typescript
AskUserQuestion({
  questions: [
    {
      question: "Do you have existing brand materials (website, social, ads) we should reference?",
      header: "Existing Brand Assets",
      allowFreeText: true
    },
    {
      question: "Are there specific words or phrases you DO want associated with your brand?",
      header: "Desired Brand Language",
      allowFreeText: true
    },
    {
      question: "Are there specific words or phrases you DON'T want associated with your brand?",
      header: "Brand Language to Avoid",
      allowFreeText: true
    }
  ]
})
```

**Identity Guidelines:**
```typescript
AskUserQuestion({
  questions: [
    {
      question: "Do you have a logo, brand colors, and fonts already defined?",
      header: "Existing Visual Assets",
      allowFreeText: true
    },
    {
      question: "What visual assets need to be documented in the guidelines?",
      header: "Asset Documentation Scope",
      options: [
        { label: "Logo usage rules", description: "Clear space, minimum sizes, color variations, don'ts" },
        { label: "Color palette", description: "Primary, secondary, accent colors with hex codes" },
        { label: "Typography", description: "Font families, sizes, weights, hierarchy" },
        { label: "Photography style", description: "Image treatment, filters, subject matter" },
        { label: "Iconography", description: "Icon style, usage, library" },
        { label: "All of the above", description: "Comprehensive identity guidelines" }
      ],
      multiSelect: true
    }
  ]
})
```

**Messaging Framework:**
```typescript
AskUserQuestion({
  questions: [
    {
      question: "What are your top 3 value propositions (what makes your offering valuable)?",
      header: "Core Value Propositions",
      allowFreeText: true
    },
    {
      question: "Who are your top 3-5 competitors?",
      header: "Competitive Landscape",
      allowFreeText: true
    },
    {
      question: "What's the primary customer problem you solve?",
      header: "Customer Problem",
      allowFreeText: true
    }
  ]
})
```

**Brand Positioning:**
```typescript
AskUserQuestion({
  questions: [
    {
      question: "Who are your main competitors?",
      header: "Competitive Set",
      allowFreeText: true
    },
    {
      question: "What makes you different from competitors?",
      header: "Unique Differentiation",
      allowFreeText: true
    },
    {
      question: "How would you describe your price point positioning?",
      header: "Price Positioning",
      options: [
        { label: "Budget/Economy", description: "Lowest price, mass market appeal" },
        { label: "Mid-Market", description: "Competitive pricing, good value" },
        { label: "Premium", description: "Higher price, superior quality/experience" },
        { label: "Luxury", description: "Highest price, exclusivity, prestige" }
      ],
      multiSelect: false
    }
  ]
})
```

**Brand Story:**
```typescript
AskUserQuestion({
  questions: [
    {
      question: "Tell me your company's founding story — why was it started?",
      header: "Origin Story",
      allowFreeText: true
    },
    {
      question: "What are key milestones in your company's journey?",
      header: "Company Milestones",
      allowFreeText: true
    },
    {
      question: "What's your mission and vision? What change do you want to create?",
      header: "Mission & Vision",
      allowFreeText: true
    }
  ]
})
```

**Naming & Taglines:**
```typescript
AskUserQuestion({
  questions: [
    {
      question: "What are you naming?",
      header: "Naming Scope",
      options: [
        { label: "Company name", description: "Primary business name" },
        { label: "Product name", description: "New product or feature" },
        { label: "Campaign name", description: "Marketing campaign" },
        { label: "Tagline/slogan", description: "Brand tagline or positioning statement" }
      ],
      multiSelect: false
    },
    {
      question: "Are there any naming constraints or requirements?",
      header: "Naming Constraints",
      allowFreeText: true
    },
    {
      question: "What feeling should the name evoke?",
      header: "Name Emotion",
      allowFreeText: true
    }
  ]
})
```

**Brand Audit:**
```typescript
AskUserQuestion({
  questions: [
    {
      question: "What's your website URL?",
      header: "Website",
      allowFreeText: true
    },
    {
      question: "What social profiles do you have? (provide URLs)",
      header: "Social Media Presence",
      allowFreeText: true
    },
    {
      question: "Can you share links to recent marketing materials (ads, emails, landing pages)?",
      header: "Recent Marketing Materials",
      allowFreeText: true
    },
    {
      question: "What specific brand aspects concern you?",
      header: "Audit Focus Areas",
      options: [
        { label: "Brand consistency", description: "Message/visual alignment across channels" },
        { label: "Brand perception", description: "How customers see us vs. intended brand" },
        { label: "Competitive differentiation", description: "How we stand out (or don't)" },
        { label: "Voice & tone", description: "Communication style effectiveness" },
        { label: "Visual identity", description: "Logo, colors, design system strength" },
        { label: "All of the above", description: "Comprehensive brand audit" }
      ],
      multiSelect: true
    }
  ]
})
```

**Brand Refresh:**
```typescript
AskUserQuestion({
  questions: [
    {
      question: "Why are you refreshing your brand?",
      header: "Refresh Motivation",
      options: [
        { label: "Audience shift", description: "Targeting new customer segments" },
        { label: "Market evolution", description: "Industry or competitive landscape changed" },
        { label: "Product evolution", description: "Offering has expanded or changed" },
        { label: "Outdated brand", description: "Current brand feels stale or dated" },
        { label: "Inconsistent brand", description: "Brand has drifted or become inconsistent" },
        { label: "Other", description: "Different reason" }
      ],
      multiSelect: true
    },
    {
      question: "What should stay the same? What must change?",
      header: "Refresh Scope",
      allowFreeText: true
    }
  ]
})
```

---

## STEP 4: Spawn Agent — EXPLICIT Task() Call

Based on the task type, spawn the brand-creative-director agent with a complete worker template.

**CRITICAL:** Use explicit `Task()` syntax. Do NOT route to orchestrator.

### Brand Voice Guide

```typescript
Task({
  subagent_type: "brand-creative-director",
  description: "🎨 Brand Dept — Create Brand Voice Guide",
  model: "opus",
  run_in_background: true,
  prompt: `You are the Brand Creative Director for 10x Vibe Marketer.

TASK: Create a comprehensive Brand Voice Guide

CONTEXT:
- Business: [user business description]
- Brand Personality: [selected personality]
- Desired Language: [words/phrases to use]
- Language to Avoid: [words/phrases to avoid]
- Existing Materials: [reference materials if provided]

DELIVERABLE REQUIREMENTS:

Create a Brand Voice Guide with these sections:

1. BRAND PERSONALITY OVERVIEW
   - Core personality traits (3-5 traits)
   - Brand archetype (if applicable)
   - Brand as a person analogy

2. TONE OF VOICE PRINCIPLES
   - Principle 1: [Name] — What it means + example
   - Principle 2: [Name] — What it means + example
   - Principle 3: [Name] — What it means + example
   - Principle 4: [Name] — What it means + example

3. VOCABULARY
   - Words we use (preferred terminology)
   - Words we avoid (and why)
   - Industry jargon approach

4. GRAMMAR & STYLE
   - Sentence structure (short/long, simple/complex)
   - Punctuation style (oxford comma, em dashes, etc.)
   - Capitalization rules
   - Emoji usage (if applicable)
   - Formatting preferences

5. VOICE BY CHANNEL
   - Website copy: [tone adjustments]
   - Social media: [tone adjustments]
   - Email: [tone adjustments]
   - Advertising: [tone adjustments]
   - Customer support: [tone adjustments]

6. DO'S AND DON'TS
   | DO ✓ | DON'T ✗ |
   |------|---------|
   | [Good example with context] | [Bad example with context] |
   | [Good example with context] | [Bad example with context] |
   | [Good example with context] | [Bad example with context] |

7. BEFORE & AFTER EXAMPLES
   For each scenario, show before/after:
   - Landing page headline
   - Social media post
   - Email subject line
   - Product description
   - Customer support response

8. BRAND VOCABULARY GLOSSARY
   - Key terms and how we use them
   - Product/feature naming conventions

===INJECTED CONTEXT (do NOT re-read these source files)===
[DOMAIN]: Brand Core Capabilities: Brand Voice, Visual Identity, Messaging Frameworks, Positioning, Taglines, Brand Audits, Brand Architecture, Value Propositions, Brand Storytelling, Tone of Voice
[BRAND VOICE]: {FILL IN from brand-kit/brand-voice.md, or "Not available"}
[HISTORICAL]: {FILL IN top 2-3 learnings from what-works.md, or "No data yet"}
===END INJECTED CONTEXT===

ANTI-HALLUCINATION: Mark unverified claims with [UNVERIFIED]. Do not invent statistics or URLs. Cite sources.

SOURCE CONFIDENCE: Add a "Source Confidence" section at the end of your deliverable (web-verified: X, inferred: Y, unverified: Z, confidence: HIGH/MEDIUM/LOW)

OUTPUT:
- Save to: output/strategies/[YYYY-MM-DD]-brand-voice-guide.md
- Format: Markdown with clear hierarchy
- Include real examples throughout

Make it ACTIONABLE — anyone should be able to pick this up and write on-brand copy immediately.`
})
```

### Identity Guidelines

```typescript
Task({
  subagent_type: "brand-creative-director",
  description: "🎨 Brand Dept — Create Brand Identity Guidelines",
  model: "opus",
  run_in_background: true,
  prompt: `You are the Brand Creative Director for 10x Vibe Marketer.

TASK: Create comprehensive Brand Identity Guidelines

CONTEXT:
- Business: [user business description]
- Brand Personality: [selected personality]
- Existing Visual Assets: [logo, colors, fonts description]
- Documentation Scope: [selected asset types]

DELIVERABLE REQUIREMENTS:

Create Brand Identity Guidelines with these sections:

1. BRAND OVERVIEW
   - Brand essence (1 sentence)
   - Brand personality summary
   - Visual identity purpose statement

2. LOGO SYSTEM
   - Primary logo (usage rules)
   - Logo variations (lockups, orientations)
   - Minimum size requirements
   - Clear space guidelines
   - Logo placement do's and don'ts
   - Incorrect usage examples (what NOT to do)

3. COLOR PALETTE
   - Primary colors (hex, RGB, CMYK, Pantone if applicable)
   - Secondary colors
   - Accent colors
   - Color usage guidelines (when to use each)
   - Color combinations (approved pairings)
   - Accessibility notes (contrast ratios)

4. TYPOGRAPHY
   - Primary typeface (brand font)
   - Secondary typeface (body copy)
   - Type hierarchy (H1, H2, H3, body, captions)
   - Font weights and when to use them
   - Type sizing guidelines
   - Line height and spacing
   - Web-safe font alternatives

5. PHOTOGRAPHY STYLE
   - Subject matter guidelines
   - Composition style (close-up, wide, angles)
   - Color treatment (filters, overlays)
   - Image dos and don'ts
   - Example mood board

6. ICONOGRAPHY
   - Icon style (line, solid, duotone)
   - Icon sizing and spacing
   - Approved icon libraries
   - Custom icon requirements

7. GRAPHIC ELEMENTS
   - Patterns, textures, shapes
   - Usage guidelines
   - When to use vs. avoid

8. LAYOUT & COMPOSITION
   - Grid system
   - Spacing standards
   - Alignment principles
   - White space usage

9. APPLICATIONS
   - Business card example
   - Letterhead example
   - Email signature
   - Social media profile/cover
   - Presentation template
   - Website example

10. DO'S AND DON'TS
    - Visual examples of correct vs. incorrect applications

===INJECTED CONTEXT (do NOT re-read these source files)===
[DOMAIN]: Brand Core Capabilities: Brand Voice, Visual Identity, Messaging Frameworks, Positioning, Taglines, Brand Audits, Brand Architecture, Value Propositions, Brand Storytelling, Tone of Voice
[BRAND VOICE]: {FILL IN from brand-kit/brand-voice.md, or "Not available"}
[HISTORICAL]: {FILL IN top 2-3 learnings from what-works.md, or "No data yet"}
===END INJECTED CONTEXT===

ANTI-HALLUCINATION: Mark unverified claims with [UNVERIFIED]. Do not invent statistics or URLs. Cite sources.

SOURCE CONFIDENCE: Add a "Source Confidence" section at the end of your deliverable (web-verified: X, inferred: Y, unverified: Z, confidence: HIGH/MEDIUM/LOW)

OUTPUT:
- Save to: output/strategies/[YYYY-MM-DD]-brand-identity-guidelines.md
- Format: Markdown with visual descriptions
- Include specific values (hex codes, sizes, measurements)

Make it COMPREHENSIVE — a designer should be able to create brand materials from this guide alone.`
})
```

### Messaging Framework

```typescript
Task({
  subagent_type: "brand-creative-director",
  description: "🎨 Brand Dept — Build Messaging Framework",
  model: "opus",
  run_in_background: true,
  prompt: `You are the Brand Creative Director for 10x Vibe Marketer.

TASK: Build a comprehensive Messaging Framework

CONTEXT:
- Business: [user business description]
- Brand Personality: [selected personality]
- Top Value Props: [3 value propositions]
- Competitors: [competitor names]
- Customer Problem: [primary problem solved]

DELIVERABLE REQUIREMENTS:

Create a Messaging Framework with this hierarchy:

1. POSITIONING STATEMENT
   - One-sentence brand position
   - Format: "For [target], [brand] is the [category] that [unique benefit] because [reason to believe]"

2. TAGLINE / BRAND SLOGAN
   - Primary tagline (5-7 words max)
   - 2-3 alternative tagline options
   - Tagline usage notes

3. ELEVATOR PITCH
   - 30-second version (75 words)
   - 60-second version (150 words)
   - When to use each

4. VALUE PROPOSITION HIERARCHY

   PRIMARY VALUE PROP:
   - Statement: [main benefit]
   - Supporting points (3 proof points)
   - Use case: [when to lead with this]

   SECONDARY VALUE PROP:
   - Statement: [benefit #2]
   - Supporting points (3 proof points)
   - Use case: [when to lead with this]

   TERTIARY VALUE PROP:
   - Statement: [benefit #3]
   - Supporting points (3 proof points)
   - Use case: [when to lead with this]

5. KEY MESSAGES BY AUDIENCE

   AUDIENCE 1: [persona name]
   - Core message: [tailored message]
   - Pain points addressed: [list]
   - Benefits emphasized: [list]

   AUDIENCE 2: [persona name]
   - Core message: [tailored message]
   - Pain points addressed: [list]
   - Benefits emphasized: [list]

6. PROOF POINTS & EVIDENCE
   - Customer testimonials approach
   - Data points to emphasize
   - Case study messaging
   - Awards/recognition to mention

7. COMPETITIVE DIFFERENTIATION
   - vs. [Competitor 1]: [how we're different]
   - vs. [Competitor 2]: [how we're different]
   - vs. [Competitor 3]: [how we're different]
   - vs. Status quo: [why change matters]

8. OBJECTION HANDLING
   - Common objection 1: [response]
   - Common objection 2: [response]
   - Common objection 3: [response]

9. MESSAGE HOUSE VISUAL
   ```
   ┌─────────────────────────────┐
   │        TAGLINE              │  ← Brand promise
   ├─────────────────────────────┤
   │    VALUE PROP 1  │  2  │ 3 │  ← Key benefits
   ├─────────────────────────────┤
   │   Proof   │  Proof  │ Proof │  ← Supporting evidence
   ├─────────────────────────────┤
   │      BRAND FOUNDATION       │  ← Core brand truth
   └─────────────────────────────┘
   ```

10. MESSAGING BY CHANNEL
    - Website homepage: [key message]
    - LinkedIn: [key message]
    - Email: [key message]
    - Paid ads: [key message]
    - Sales deck: [key message]

===INJECTED CONTEXT (do NOT re-read these source files)===
[DOMAIN]: Brand Core Capabilities: Brand Voice, Visual Identity, Messaging Frameworks, Positioning, Taglines, Brand Audits, Brand Architecture, Value Propositions, Brand Storytelling, Tone of Voice
[BRAND VOICE]: {FILL IN from brand-kit/brand-voice.md, or "Not available"}
[HISTORICAL]: {FILL IN top 2-3 learnings from what-works.md, or "No data yet"}
===END INJECTED CONTEXT===

ANTI-HALLUCINATION: Mark unverified claims with [UNVERIFIED]. Do not invent statistics or URLs. Cite sources.

SOURCE CONFIDENCE: Add a "Source Confidence" section at the end of your deliverable (web-verified: X, inferred: Y, unverified: Z, confidence: HIGH/MEDIUM/LOW)

OUTPUT:
- Save to: output/strategies/[YYYY-MM-DD]-messaging-framework.md
- Format: Markdown with clear hierarchy
- Include visual message house diagram

Make it USABLE — marketers should be able to create consistent messaging across all channels.`
})
```

### Brand Positioning

```typescript
Task({
  subagent_type: "brand-creative-director",
  description: "🎨 Brand Dept — Define Brand Positioning",
  model: "opus",
  run_in_background: true,
  prompt: `You are the Brand Creative Director for 10x Vibe Marketer.

TASK: Define strategic Brand Positioning

CONTEXT:
- Business: [user business description]
- Brand Personality: [selected personality]
- Competitors: [competitor names]
- Unique Differentiation: [what makes them different]
- Price Positioning: [budget/mid-market/premium/luxury]

DELIVERABLE REQUIREMENTS:

Create a Brand Positioning Strategy with these sections:

1. POSITIONING STATEMENT
   - For [target audience]
   - [Brand name] is the [category/frame of reference]
   - That [unique benefit/point of difference]
   - Because [reason to believe]

2. CATEGORY DEFINITION
   - What category do you compete in?
   - How do you define that category?
   - Are you creating a new category?

3. TARGET AUDIENCE
   - Primary audience profile
   - Secondary audience profile
   - Audience psychographics (values, motivations)
   - Jobs to be done

4. COMPETITIVE SET
   - Direct competitors (same category)
   - Indirect competitors (alternative solutions)
   - Substitute products/services

   PERCEPTUAL MAP:
   ```
   High Price
        │
        │    [Competitor A]
        │
   ─────┼─────────────── High Quality
        │         [YOUR BRAND]
        │    [Competitor B]
        │
   Low Price          [Competitor C]
   ```
   (Adjust axes based on positioning dimensions)

5. POINT OF DIFFERENCE
   - What makes you unique?
   - Why does it matter to customers?
   - How is it defensible?
   - Proof/evidence of difference

6. POINT OF PARITY
   - What table stakes must you meet?
   - Where are you "as good as" competitors?

7. FRAME OF REFERENCE
   - What do you want to be compared to?
   - What mental category do you own?

8. BRAND ESSENCE
   - Core brand truth (3-5 words)
   - Brand personality traits
   - Brand archetype (if applicable)

9. POSITIONING PILLARS

   PILLAR 1: [Name]
   - What it means
   - Why it matters
   - How we deliver it

   PILLAR 2: [Name]
   - What it means
   - Why it matters
   - How we deliver it

   PILLAR 3: [Name]
   - What it means
   - Why it matters
   - How we deliver it

10. POSITIONING IN PRACTICE
    - How this shows up in marketing
    - How this shows up in product
    - How this shows up in customer experience
    - How this shows up in sales conversations

11. STRATEGIC IMPLICATIONS
    - What to emphasize
    - What to de-emphasize
    - What to stop doing
    - What to start doing

COMPETITIVE ANALYSIS:
- Analyze each competitor's positioning
- Identify gaps/white space
- Recommend positioning territory

===INJECTED CONTEXT (do NOT re-read these source files)===
[DOMAIN]: Brand Core Capabilities: Brand Voice, Visual Identity, Messaging Frameworks, Positioning, Taglines, Brand Audits, Brand Architecture, Value Propositions, Brand Storytelling, Tone of Voice
[BRAND VOICE]: {FILL IN from brand-kit/brand-voice.md, or "Not available"}
[HISTORICAL]: {FILL IN top 2-3 learnings from what-works.md, or "No data yet"}
===END INJECTED CONTEXT===

ANTI-HALLUCINATION: Mark unverified claims with [UNVERIFIED]. Do not invent statistics or URLs. Cite sources.

SOURCE CONFIDENCE: Add a "Source Confidence" section at the end of your deliverable (web-verified: X, inferred: Y, unverified: Z, confidence: HIGH/MEDIUM/LOW)

OUTPUT:
- Save to: output/strategies/[YYYY-MM-DD]-brand-positioning.md
- Format: Markdown with visual diagrams
- Include perceptual map

Make it STRATEGIC — executives should understand exactly where the brand sits in the market.`
})
```

### Brand Story

```typescript
Task({
  subagent_type: "brand-creative-director",
  description: "🎨 Brand Dept — Craft Brand Story",
  model: "opus",
  run_in_background: true,
  prompt: `You are the Brand Creative Director for 10x Vibe Marketer.

TASK: Craft a compelling Brand Story

CONTEXT:
- Business: [user business description]
- Brand Personality: [selected personality]
- Founding Story: [origin story]
- Key Milestones: [company milestones]
- Mission & Vision: [mission and vision statements]

DELIVERABLE REQUIREMENTS:

Create a Brand Story with these sections:

1. BRAND ORIGIN STORY
   - The spark (why we started)
   - The founder's journey
   - The problem that demanded a solution
   - The "aha" moment
   - Early challenges and how we overcame them

   Format: Narrative storytelling (300-500 words)

2. BRAND MANIFESTO
   - What we believe
   - What we stand for
   - What we're against
   - The change we want to create

   Format: Bold, declarative statements (150-250 words)

3. MISSION STATEMENT
   - Why we exist (purpose)
   - What we do (offering)
   - Who we serve (audience)

   Format: 1-2 sentences

4. VISION STATEMENT
   - Where we're going
   - The future we're creating
   - The impact we'll make

   Format: 1-2 sentences

5. CORE VALUES

   VALUE 1: [Name]
   - What it means
   - How we live it
   - Example in action

   VALUE 2: [Name]
   - What it means
   - How we live it
   - Example in action

   VALUE 3: [Name]
   - What it means
   - How we live it
   - Example in action

   VALUE 4: [Name]
   - What it means
   - How we live it
   - Example in action

6. COMPANY TIMELINE
   - Founding: [date + story]
   - Milestone 1: [date + description]
   - Milestone 2: [date + description]
   - Milestone 3: [date + description]
   - Today: [current state]
   - Future: [where we're headed]

7. CUSTOMER STORIES
   - Hero customer story 1 (how we changed their life/business)
   - Hero customer story 2
   - Hero customer story 3

8. BRAND NARRATIVE ARC

   ACT 1: THE WORLD BEFORE (The Problem)
   - Paint the pain
   - The broken status quo

   ACT 2: THE TURNING POINT (The Solution)
   - Our brand enters
   - How we're different

   ACT 3: THE TRANSFORMED WORLD (The Promise)
   - What's possible now
   - The better future

9. STORY APPLICATIONS

   ABOUT PAGE: [story version for website About page]

   ELEVATOR PITCH: [story version for networking]

   INVESTOR PITCH: [story version emphasizing traction/opportunity]

   RECRUITMENT PITCH: [story version for attracting talent]

   CUSTOMER PITCH: [story version for marketing]

10. BRAND NARRATIVE GUIDELINES
    - Tone for telling our story
    - Key themes to emphasize
    - Story elements to always include
    - How to personalize for different audiences

STORYTELLING FRAMEWORKS:
- Hero's Journey applied to brand
- Problem-Agitate-Solution
- Before-After-Bridge
- StoryBrand framework

===INJECTED CONTEXT (do NOT re-read these source files)===
[DOMAIN]: Brand Core Capabilities: Brand Voice, Visual Identity, Messaging Frameworks, Positioning, Taglines, Brand Audits, Brand Architecture, Value Propositions, Brand Storytelling, Tone of Voice
[BRAND VOICE]: {FILL IN from brand-kit/brand-voice.md, or "Not available"}
[HISTORICAL]: {FILL IN top 2-3 learnings from what-works.md, or "No data yet"}
===END INJECTED CONTEXT===

ANTI-HALLUCINATION: Mark unverified claims with [UNVERIFIED]. Do not invent statistics or URLs. Cite sources.

SOURCE CONFIDENCE: Add a "Source Confidence" section at the end of your deliverable (web-verified: X, inferred: Y, unverified: Z, confidence: HIGH/MEDIUM/LOW)

OUTPUT:
- Save to: output/strategies/[YYYY-MM-DD]-brand-story.md
- Format: Markdown with narrative flow
- Include multiple story versions for different uses

Make it COMPELLING — the story should be memorable, authentic, and emotionally resonant.`
})
```

### Naming & Taglines

```typescript
Task({
  subagent_type: "brand-creative-director",
  description: "🎨 Brand Dept — Generate Names & Taglines",
  model: "opus",
  run_in_background: true,
  prompt: `You are the Brand Creative Director for 10x Vibe Marketer.

TASK: Generate name and tagline options

CONTEXT:
- Business: [user business description]
- Brand Personality: [selected personality]
- Naming Scope: [company/product/campaign/tagline]
- Constraints: [any constraints]
- Desired Feeling: [emotion to evoke]

DELIVERABLE REQUIREMENTS:

Create naming/tagline options with this structure:

1. NAMING BRIEF
   - What we're naming
   - Naming objectives
   - Target audience
   - Desired brand personality
   - Constraints (length, domain availability, trademark, etc.)

2. NAMING STRATEGY
   - Naming approach (descriptive, invented, metaphorical, founder, acronym)
   - Rationale for approach
   - Categories to explore

3. NAME CONCEPTS (15-20 options)

   For each name, provide:
   - NAME: [the name]
   - TYPE: [descriptive/invented/metaphorical/etc.]
   - MEANING: [what it means/origin]
   - WHY IT WORKS: [rationale]
   - DOMAIN: [.com available? .io?]
   - SOCIAL: [@handles available?]
   - PROS: [strengths]
   - CONS: [potential issues]
   - RATING: ⭐⭐⭐⭐⭐ (1-5 stars)

   CATEGORY: Descriptive Names
   - [Name 1] — [description]
   - [Name 2] — [description]
   - [Name 3] — [description]

   CATEGORY: Invented/Made-Up Names
   - [Name 1] — [description]
   - [Name 2] — [description]
   - [Name 3] — [description]

   CATEGORY: Metaphorical Names
   - [Name 1] — [description]
   - [Name 2] — [description]
   - [Name 3] — [description]

   CATEGORY: Compound Names
   - [Name 1] — [description]
   - [Name 2] — [description]
   - [Name 3] — [description]

   CATEGORY: Playful/Creative Names
   - [Name 1] — [description]
   - [Name 2] — [description]
   - [Name 3] — [description]

4. TOP 5 NAME RECOMMENDATIONS
   - #1: [Name] — [detailed rationale]
   - #2: [Name] — [detailed rationale]
   - #3: [Name] — [detailed rationale]
   - #4: [Name] — [detailed rationale]
   - #5: [Name] — [detailed rationale]

5. TAGLINE OPTIONS (20-30 options)

   For each tagline, provide:
   - TAGLINE: [the tagline]
   - TYPE: [benefit/emotional/provocative/clever]
   - WHY IT WORKS: [rationale]
   - PAIRS WITH: [which names it works with]
   - RATING: ⭐⭐⭐⭐⭐ (1-5 stars)

   CATEGORY: Benefit-Driven
   - [Tagline 1]
   - [Tagline 2]
   - [Tagline 3]

   CATEGORY: Emotional
   - [Tagline 1]
   - [Tagline 2]
   - [Tagline 3]

   CATEGORY: Provocative/Bold
   - [Tagline 1]
   - [Tagline 2]
   - [Tagline 3]

   CATEGORY: Clever/Witty
   - [Tagline 1]
   - [Tagline 2]
   - [Tagline 3]

   CATEGORY: Simple/Direct
   - [Tagline 1]
   - [Tagline 2]
   - [Tagline 3]

6. TOP 5 TAGLINE RECOMMENDATIONS
   - #1: [Tagline] — [detailed rationale]
   - #2: [Tagline] — [detailed rationale]
   - #3: [Tagline] — [detailed rationale]
   - #4: [Tagline] — [detailed rationale]
   - #5: [Tagline] — [detailed rationale]

7. NAME + TAGLINE PAIRINGS
   - [Name A] + [Tagline X] — [why they work together]
   - [Name B] + [Tagline Y] — [why they work together]
   - [Name C] + [Tagline Z] — [why they work together]

8. TESTING CHECKLIST
   - [ ] Say it out loud (is it easy to pronounce?)
   - [ ] Google it (what comes up?)
   - [ ] Domain check (.com available?)
   - [ ] Social check (@handles available?)
   - [ ] Trademark search (USPTO.gov)
   - [ ] Spell it over the phone (is it easy?)
   - [ ] International check (any bad meanings in other languages?)
   - [ ] Longevity test (will it age well?)

9. NEXT STEPS
   - Shortlist refinement process
   - Stakeholder feedback approach
   - Trademark attorney consultation
   - Domain acquisition strategy
   - Launch plan

NAMING PRINCIPLES:
- Memorable (easy to recall)
- Meaningful (conveys something relevant)
- Likeable (positive associations)
- Transferable (works across products/markets)
- Protectable (can be trademarked)

===INJECTED CONTEXT (do NOT re-read these source files)===
[DOMAIN]: Brand Core Capabilities: Brand Voice, Visual Identity, Messaging Frameworks, Positioning, Taglines, Brand Audits, Brand Architecture, Value Propositions, Brand Storytelling, Tone of Voice
[BRAND VOICE]: {FILL IN from brand-kit/brand-voice.md, or "Not available"}
[HISTORICAL]: {FILL IN top 2-3 learnings from what-works.md, or "No data yet"}
===END INJECTED CONTEXT===

ANTI-HALLUCINATION: Mark unverified claims with [UNVERIFIED]. Do not invent statistics or URLs. Cite sources.

SOURCE CONFIDENCE: Add a "Source Confidence" section at the end of your deliverable (web-verified: X, inferred: Y, unverified: Z, confidence: HIGH/MEDIUM/LOW)

OUTPUT:
- Save to: output/strategies/[YYYY-MM-DD]-naming-taglines.md
- Format: Markdown with clear categorization
- Include rating for each option

Make it ACTIONABLE — provide clear favorites with strong rationale.`
})
```

### Brand Audit

```typescript
Task({
  subagent_type: "brand-creative-director",
  description: "🎨 Brand Dept — Conduct Brand Audit",
  model: "opus",
  run_in_background: true,
  prompt: `You are the Brand Creative Director for 10x Vibe Marketer.

TASK: Conduct comprehensive Brand Audit

CONTEXT:
- Business: [user business description]
- Brand Personality: [selected personality]
- Website URL: [URL]
- Social Profiles: [URLs]
- Marketing Materials: [provided links]
- Audit Focus: [selected focus areas]

DELIVERABLE REQUIREMENTS:

Create a Brand Audit Report with these sections:

1. EXECUTIVE SUMMARY
   - Overall brand health score (0-100)
   - Top 3 strengths
   - Top 3 weaknesses
   - Critical recommendations

2. BRAND CONSISTENCY AUDIT

   VISUAL IDENTITY:
   - Logo usage consistency (score 0-10)
   - Color palette consistency (score 0-10)
   - Typography consistency (score 0-10)
   - Photography style consistency (score 0-10)
   - Overall visual score: X/40

   MESSAGING:
   - Voice consistency (score 0-10)
   - Tone consistency (score 0-10)
   - Key message alignment (score 0-10)
   - Value prop clarity (score 0-10)
   - Overall messaging score: X/40

   Findings: [detailed observations]

3. BRAND PERCEPTION AUDIT

   INTENDED BRAND vs. PERCEIVED BRAND:
   | Attribute | Intended | Perceived | Gap |
   |-----------|----------|-----------|-----|
   | [Attribute 1] | [X] | [Y] | [Δ] |
   | [Attribute 2] | [X] | [Y] | [Δ] |
   | [Attribute 3] | [X] | [Y] | [Δ] |

   Perception analysis:
   - How customers see you vs. how you want to be seen
   - Evidence (reviews, social comments, feedback)
   - Perception drivers (what's causing gaps)

4. COMPETITIVE DIFFERENTIATION AUDIT

   YOUR BRAND vs. COMPETITORS:
   - What makes you unique? (Current state)
   - Is it clear in your marketing?
   - How do competitors position?
   - Where's the white space?

   DIFFERENTIATION SCORE: X/10

   Analysis: [detailed findings]

5. VOICE & TONE AUDIT

   Analyze across channels:

   WEBSITE:
   - Current voice: [description]
   - Consistency: [score 0-10]
   - Examples: [quotes]
   - Issues: [problems found]

   SOCIAL MEDIA:
   - Current voice: [description]
   - Consistency: [score 0-10]
   - Examples: [quotes]
   - Issues: [problems found]

   EMAIL:
   - Current voice: [description]
   - Consistency: [score 0-10]
   - Examples: [quotes]
   - Issues: [problems found]

   ADVERTISING:
   - Current voice: [description]
   - Consistency: [score 0-10]
   - Examples: [quotes]
   - Issues: [problems found]

   OVERALL VOICE SCORE: X/40

6. VISUAL IDENTITY AUDIT

   LOGO:
   - Current state assessment
   - Usage consistency
   - Modernness/relevance
   - Issues found

   COLOR PALETTE:
   - Primary colors in use
   - Consistency across channels
   - Accessibility (contrast ratios)
   - Issues found

   TYPOGRAPHY:
   - Fonts in use
   - Hierarchy clarity
   - Consistency
   - Issues found

   PHOTOGRAPHY:
   - Style assessment
   - Quality level
   - Consistency
   - Issues found

   OVERALL VISUAL SCORE: X/40

7. CHANNEL-BY-CHANNEL ASSESSMENT

   WEBSITE:
   - Brand alignment: [score 0-10]
   - Key observations: [findings]
   - Recommendations: [fixes]

   LINKEDIN:
   - Brand alignment: [score 0-10]
   - Key observations: [findings]
   - Recommendations: [fixes]

   INSTAGRAM:
   - Brand alignment: [score 0-10]
   - Key observations: [findings]
   - Recommendations: [fixes]

   TWITTER/X:
   - Brand alignment: [score 0-10]
   - Key observations: [findings]
   - Recommendations: [fixes]

   EMAIL:
   - Brand alignment: [score 0-10]
   - Key observations: [findings]
   - Recommendations: [fixes]

8. BRAND STRENGTHS
   - Strength #1: [what's working well]
   - Strength #2: [what's working well]
   - Strength #3: [what's working well]
   - What to protect: [don't lose this]

9. BRAND WEAKNESSES
   - Weakness #1: [what's not working]
   - Weakness #2: [what's not working]
   - Weakness #3: [what's not working]
   - Risk level: [high/medium/low]

10. GAPS & OPPORTUNITIES
    - Gap #1: [missing element]
    - Gap #2: [missing element]
    - Gap #3: [missing element]
    - Opportunity: [how to capitalize]

11. BRAND SCORECARD
    ```
    ┌──────────────────────────────┬───────┐
    │ Category                     │ Score │
    ├──────────────────────────────┼───────┤
    │ Visual Identity Consistency  │ X/10  │
    │ Messaging Consistency        │ X/10  │
    │ Voice & Tone                 │ X/10  │
    │ Competitive Differentiation  │ X/10  │
    │ Brand Perception Alignment   │ X/10  │
    │ Cross-Channel Coherence      │ X/10  │
    │ Brand Relevance              │ X/10  │
    │ Brand Memorability           │ X/10  │
    │ Brand Clarity                │ X/10  │
    │ Brand Authenticity           │ X/10  │
    ├──────────────────────────────┼───────┤
    │ OVERALL BRAND HEALTH         │ XX/100│
    └──────────────────────────────┴───────┘
    ```

12. RECOMMENDATIONS (Prioritized)

    HIGH PRIORITY:
    - [ ] Recommendation #1: [specific action]
    - [ ] Recommendation #2: [specific action]
    - [ ] Recommendation #3: [specific action]

    MEDIUM PRIORITY:
    - [ ] Recommendation #4: [specific action]
    - [ ] Recommendation #5: [specific action]

    LOW PRIORITY:
    - [ ] Recommendation #6: [specific action]
    - [ ] Recommendation #7: [specific action]

13. IMPLEMENTATION ROADMAP

    PHASE 1 (0-30 days): [quick wins]
    PHASE 2 (30-90 days): [foundational fixes]
    PHASE 3 (90-180 days): [strategic improvements]

AUDIT METHODOLOGY:
- Review all brand touchpoints
- Analyze consistency across channels
- Compare to competitors
- Assess against brand strategy (if exists)
- Identify gaps and opportunities

TOOLS TO USE:
- WebFetch to analyze website and social profiles
- WebSearch to research competitor positioning
- Screenshot review of visual assets

===INJECTED CONTEXT (do NOT re-read these source files)===
[DOMAIN]: Brand Core Capabilities: Brand Voice, Visual Identity, Messaging Frameworks, Positioning, Taglines, Brand Audits, Brand Architecture, Value Propositions, Brand Storytelling, Tone of Voice
[BRAND VOICE]: {FILL IN from brand-kit/brand-voice.md, or "Not available"}
[HISTORICAL]: {FILL IN top 2-3 learnings from what-works.md, or "No data yet"}
===END INJECTED CONTEXT===

ANTI-HALLUCINATION: Mark unverified claims with [UNVERIFIED]. Do not invent statistics or URLs. Cite sources.

SOURCE CONFIDENCE: Add a "Source Confidence" section at the end of your deliverable (web-verified: X, inferred: Y, unverified: Z, confidence: HIGH/MEDIUM/LOW)

OUTPUT:
- Save to: output/reports/seo-audits/[YYYY-MM-DD]-brand-audit.md
- Format: Markdown with clear scoring and recommendations
- Include visual examples where possible (screenshots, URLs)

Make it ACTIONABLE — provide specific, prioritized recommendations with clear implementation steps.`
})
```

### Brand Refresh

```typescript
Task({
  subagent_type: "brand-creative-director",
  description: "🎨 Brand Dept — Full Brand Refresh",
  model: "opus",
  run_in_background: true,
  prompt: `You are the Brand Creative Director for 10x Vibe Marketer.

TASK: Execute full Brand Refresh (audit + rebuild)

CONTEXT:
- Business: [user business description]
- Brand Personality: [selected personality]
- Refresh Motivation: [why refreshing]
- Refresh Scope: [what stays, what changes]
- Website URL: [if provided]
- Social Profiles: [if provided]

DELIVERABLE REQUIREMENTS:

This is a TWO-PHASE project. Create deliverables for both phases:

═══════════════════════════════════════════════════════════
PHASE 1: BRAND AUDIT (DISCOVERY)
═══════════════════════════════════════════════════════════

1. CURRENT STATE ASSESSMENT

   VISUAL IDENTITY AUDIT:
   - Logo: [current state + score 0-10]
   - Colors: [current state + score 0-10]
   - Typography: [current state + score 0-10]
   - Photography: [current state + score 0-10]
   - Overall visual health: X/40

   MESSAGING AUDIT:
   - Voice: [current state + score 0-10]
   - Tone: [current state + score 0-10]
   - Key messages: [current state + score 0-10]
   - Positioning: [current state + score 0-10]
   - Overall messaging health: X/40

   PERCEPTION AUDIT:
   - Intended brand: [how you want to be seen]
   - Perceived brand: [how you're actually seen]
   - Gap analysis: [where perception diverges]

   COMPETITIVE AUDIT:
   - Your positioning: [current]
   - Competitor A: [their positioning]
   - Competitor B: [their positioning]
   - White space: [opportunities]

2. WHAT'S WORKING (TO PRESERVE)
   - Element #1: [what to keep]
   - Element #2: [what to keep]
   - Element #3: [what to keep]
   - Why: [rationale for preserving]

3. WHAT'S NOT WORKING (TO CHANGE)
   - Issue #1: [what to fix]
   - Issue #2: [what to fix]
   - Issue #3: [what to fix]
   - Why: [rationale for changing]

4. REFRESH STRATEGY
   - Refresh scope (evolutionary vs. revolutionary)
   - Target audience (same or new?)
   - Positioning shift (if any)
   - Brand personality shift (if any)
   - Visual identity shift (if any)
   - Messaging shift (if any)

═══════════════════════════════════════════════════════════
PHASE 2: BRAND REBUILD (DEVELOPMENT)
═══════════════════════════════════════════════════════════

5. NEW BRAND POSITIONING
   - Positioning statement: For [target], [brand] is the [category] that [unique benefit] because [reason to believe]
   - Category: [market category definition]
   - Target audience: [refined or new]
   - Point of difference: [unique value]
   - Point of parity: [table stakes]
   - Proof: [why believe us]

6. NEW BRAND VOICE & PERSONALITY
   - Brand archetype: [hero/sage/explorer/etc.]
   - Personality traits: [5 traits]
   - Voice principles: [4 principles with examples]
   - Tone guidelines: [how it shifts by context]
   - Do's and don'ts: [specific examples]

7. NEW MESSAGING FRAMEWORK
   - Tagline: [brand slogan]
   - Elevator pitch: [30-second version]
   - Value props: [3 primary benefits]
   - Proof points: [supporting evidence]
   - Messaging by audience: [tailored messages]

8. NEW VISUAL IDENTITY DIRECTION

   LOGO:
   - Logo recommendation: [keep/evolve/redesign]
   - If evolving: [specific changes]
   - Logo variations needed: [list]
   - Usage guidelines: [key rules]

   COLOR PALETTE:
   - Primary colors: [hex codes + names]
   - Secondary colors: [hex codes + names]
   - Accent colors: [hex codes + names]
   - Color meaning: [what each represents]
   - Usage guidelines: [when to use each]

   TYPOGRAPHY:
   - Primary font: [font name]
   - Secondary font: [font name]
   - Type hierarchy: [H1, H2, H3, body]
   - Usage guidelines: [when to use each]

   PHOTOGRAPHY STYLE:
   - Subject matter: [what to photograph]
   - Composition: [style guidelines]
   - Color treatment: [filters/overlays]
   - Mood: [feeling to convey]

   GRAPHIC ELEMENTS:
   - Patterns/textures: [description]
   - Shapes: [geometric elements]
   - Icons: [style direction]

9. BRAND STORY (REFRESHED)
   - Origin story: [revised narrative]
   - Mission: [updated if needed]
   - Vision: [updated if needed]
   - Values: [updated if needed]
   - Brand manifesto: [what we stand for]

10. CHANNEL APPLICATIONS

    WEBSITE:
    - Homepage message: [hero headline + subhead]
    - About page focus: [key story elements]
    - Visual style: [brand application]

    SOCIAL MEDIA:
    - Profile bio: [updated]
    - Content themes: [post types]
    - Visual style: [brand application]

    EMAIL:
    - Email header: [visual treatment]
    - Signature: [updated format]
    - Voice: [tone adjustments]

    ADVERTISING:
    - Ad messaging: [key hooks]
    - Visual style: [brand application]
    - CTAs: [calls to action]

    SALES MATERIALS:
    - Pitch deck: [key slides]
    - One-pagers: [format]
    - Case studies: [template]

11. BRAND GUIDELINES SUMMARY
    - Logo usage rules
    - Color palette with codes
    - Typography system
    - Voice & tone principles
    - Photography direction
    - Messaging framework
    - Applications examples

12. IMPLEMENTATION ROADMAP

    PHASE 1: INTERNAL ROLLOUT (Weeks 1-2)
    - [ ] Team training on new brand
    - [ ] Update internal templates
    - [ ] Update email signatures
    - [ ] Update presentation templates

    PHASE 2: WEBSITE & CORE ASSETS (Weeks 3-6)
    - [ ] Website refresh
    - [ ] Update key landing pages
    - [ ] Refresh social profiles
    - [ ] Update sales collateral

    PHASE 3: MARKETING MATERIALS (Weeks 7-10)
    - [ ] Update ad creative
    - [ ] Refresh email templates
    - [ ] Update content library
    - [ ] Refresh case studies

    PHASE 4: FULL DEPLOYMENT (Weeks 11-12)
    - [ ] Complete channel audit
    - [ ] Final brand consistency check
    - [ ] Launch internal brand hub
    - [ ] Celebrate new brand

13. BEFORE & AFTER COMPARISON

    | Element | Before | After | Change |
    |---------|--------|-------|--------|
    | Positioning | [old] | [new] | [shift] |
    | Tagline | [old] | [new] | [shift] |
    | Voice | [old] | [new] | [shift] |
    | Visual style | [old] | [new] | [shift] |
    | Key message | [old] | [new] | [shift] |

14. SUCCESS METRICS
    - Brand awareness: [how to measure]
    - Brand perception: [surveys, feedback]
    - Message consistency: [audit scores]
    - Visual consistency: [audit scores]
    - Business impact: [leads, conversions, revenue]

15. RISK MITIGATION
    - Risk #1: [potential issue + mitigation]
    - Risk #2: [potential issue + mitigation]
    - Risk #3: [potential issue + mitigation]

REFRESH PRINCIPLES:
- Honor brand equity (don't throw away what's working)
- Evolution over revolution (unless revolution is needed)
- Consistency across all touchpoints
- Clear before/after story
- Phased implementation

TOOLS TO USE:
- WebFetch to analyze current brand presence
- WebSearch to research competitors and trends
- Review references/domains/branding-creative.md for frameworks

===INJECTED CONTEXT (do NOT re-read these source files)===
[DOMAIN]: Brand Core Capabilities: Brand Voice, Visual Identity, Messaging Frameworks, Positioning, Taglines, Brand Audits, Brand Architecture, Value Propositions, Brand Storytelling, Tone of Voice
[BRAND VOICE]: {FILL IN from brand-kit/brand-voice.md, or "Not available"}
[HISTORICAL]: {FILL IN top 2-3 learnings from what-works.md, or "No data yet"}
===END INJECTED CONTEXT===

ANTI-HALLUCINATION: Mark unverified claims with [UNVERIFIED]. Do not invent statistics or URLs. Cite sources.

SOURCE CONFIDENCE: Add a "Source Confidence" section at the end of your deliverable (web-verified: X, inferred: Y, unverified: Z, confidence: HIGH/MEDIUM/LOW)

OUTPUT:
- Save PHASE 1 (audit) to: output/reports/seo-audits/[YYYY-MM-DD]-brand-audit.md
- Save PHASE 2 (refresh) to: output/strategies/[YYYY-MM-DD]-brand-refresh.md
- Format: Markdown with clear sections and visual descriptions
- Include before/after comparisons

Make it COMPREHENSIVE — this should be a complete brand refresh package ready for implementation.`
})
```

---

## STEP 5: Wait and Deliver

After the brand-creative-director agent completes the work:

1. **Present the deliverable** to the user with a clear summary
2. **Confirm the output location**: `output/strategies/[filename].md`
3. **For brand voice guides**: Update `resources/brand-kit/brand-voice.md` with the new guidelines so all future agents use consistent voice
4. **Offer follow-up actions**:

```
Your [task type] is ready!

📄 Saved to: output/strategies/[YYYY-MM-DD]-[task-type].md

Next steps you might want:
• `/content` — Create content aligned with your new brand voice
• `/social` — Update social profiles with new messaging
• `/copy` — Write copy using the new brand guidelines
• `/email` — Build email sequences with the new voice
• `/report` — Generate a visual brand identity map
• `/visualize` — Create a brand strategy canvas
```

---

## Examples

- `/brand` — Show the branding task menu
- `/brand voice` — Create brand voice guide
- `/brand positioning` — Define brand positioning
- `/brand messaging` — Build messaging framework
- `/brand story` — Craft brand story and manifesto
- `/brand audit` — Assess current brand health
- `/brand refresh` — Full brand overhaul (audit + rebuild)
- `/brand identity` — Create brand identity guidelines
- `/brand naming` — Generate name and tagline options

---

## Notes

- **All tasks are executed by the brand-creative-director agent** via explicit Task() spawning
- **No orchestrator routing** — this file is self-contained and executable by any model
- **Quality assurance**: All outputs should be comprehensive, actionable, and ready to implement
- **Reference materials**: Agents should consult `references/domains/branding-creative.md` for frameworks
- **Brand kit**: Update `resources/brand-kit/brand-voice.md` after creating voice guidelines
- **Output structure**: All deliverables save to `output/strategies/` with timestamped filenames
- **Follow-up workflow**: Always suggest complementary departments (/content, /social, /copy)

---

*Developed by 10x.in*
