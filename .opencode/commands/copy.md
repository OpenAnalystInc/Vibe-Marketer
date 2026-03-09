<!-- AUTO-GENERATED from .claude/ — DO NOT EDIT DIRECTLY. Run: npm run sync:opencode -->

---
description: "Copywriting — headlines, CTAs, landing pages"
---

# /copy - Copywriting

Access the copywriting department for headlines, CTAs, landing page copy, ad copy, email copy, and any persuasive writing.

## Instructions

Follow these steps IN ORDER. Do NOT skip steps.

### STEP 1: Determine Task Type

**IF** argument provided → match via STEP 2 table → skip to STEP 3.

**OTHERWISE** → use AskUserQuestion with copywriting options:

```
AskUserQuestion({
  questions: [{
    question: "What type of copy do you need?",
    header: "Copywriting Department",
    options: [
      { label: "Headlines & Taglines", description: "Attention-grabbing headlines, subheadlines, and taglines" },
      { label: "CTAs (Calls to Action)", description: "Button text, conversion-focused CTAs, urgency copy" },
      { label: "Landing Page Copy", description: "Full landing page — hero, benefits, social proof, FAQ, CTA sections" },
      { label: "Ad Copy", description: "Google Ads, Meta Ads, LinkedIn Ads — headlines, descriptions, variations" },
      { label: "Email Copy", description: "Subject lines, preview text, body copy for marketing emails" },
      { label: "Website Copy", description: "Homepage, about page, product pages, pricing page copy" },
      { label: "Sales Copy", description: "Long-form sales letters, VSL scripts, offer pages, order bumps" },
      { label: "Product Descriptions", description: "E-commerce product descriptions that sell — features, benefits, specs" }
    ],
    multiSelect: false
  }]
})
```

### STEP 2: Argument Mapping

| Argument | Task Type |
|----------|-----------|
| `headlines` or `headline` or `tagline` | Headlines & Taglines |
| `cta` or `ctas` or `buttons` | CTAs (Calls to Action) |
| `landing` or `landing-page` or `lp` | Landing Page Copy |
| `ad` or `ads` or `ad-copy` | Ad Copy |
| `email` or `subject-lines` | Email Copy |
| `website` or `homepage` or `about` | Website Copy |
| `sales` or `sales-letter` or `vsl` | Sales Copy |
| `product` or `descriptions` or `ecommerce` | Product Descriptions |

### STEP 3: Gather Context

Use AskUserQuestion to collect information:

```
AskUserQuestion({
  questions: [
    {
      question: "What is the product/service and what is the primary conversion goal?",
      header: "Product & Goal",
      allowFreeText: true
    },
    {
      question: "What copywriting framework should we use?",
      header: "Copy Framework",
      options: [
        { label: "AIDA", description: "Attention → Interest → Desire → Action (classic persuasion)" },
        { label: "PAS", description: "Problem → Agitate → Solution (pain-focused)" },
        { label: "BAB", description: "Before → After → Bridge (transformation-focused)" },
        { label: "4 Ps", description: "Promise → Picture → Proof → Push (benefit-led)" },
        { label: "StoryBrand", description: "Hero (customer) → Problem → Guide (you) → Plan → CTA → Success" },
        { label: "Features → Benefits → Outcomes", description: "Logical progression from what it does to why it matters" },
        { label: "Let the expert decide", description: "The copywriter will choose the best framework for the task" }
      ],
      multiSelect: false
    },
    {
      question: "Who is the target audience and what is the desired tone?",
      header: "Audience & Tone",
      allowFreeText: true
    }
  ]
})
```

**Additional questions by task:**

- **Headlines & Taglines**: How many variations? Any keywords to include? Character limits?
- **CTAs**: Where will these appear (button, banner, popup)? What action should the user take?
- **Landing Page Copy**: What is the offer? Page structure preference? Social proof available?
- **Ad Copy**: Which platform? Character limits? Number of variations for A/B testing?
- **Email Copy**: Email type (promotional, nurture, announcement)? Segment? Personalization fields?
- **Website Copy**: Which pages? Existing copy to improve or writing from scratch?
- **Sales Copy**: Price point? Guarantee/offer? Urgency elements? Testimonials available?
- **Product Descriptions**: Number of products? Unique selling points? SEO keywords?

### STEP 4: Spawn Agent

Use Task tool with this EXPLICIT template:

```
Task(
  subagent_type = "copywriter",
  description = "✍️ Copy Dept — [TASK TYPE from STEP 1]",
  model = "sonnet",
  run_in_background = True,
  prompt = """CONTEXT: You are a WORKER agent for the 10X Vibe Marketer agency (Developed by 10x.in).
You are the Copywriting specialist.
PLATFORM: win32
PROJECT_ROOT: C:\\Users\\Anit\\Downloads\\Vibe-Marketer

RULES:
- Complete ONLY the copywriting task below
- Use tools directly (Read, Write, WebSearch, WebFetch, Grep, Glob)
- Do NOT spawn sub-agents or call TaskCreate/TaskUpdate
- Save to: output/content/
- Filename: YYYY-MM-DD-copy-[description].md

===INJECTED CONTEXT (do NOT re-read these source files)===
[DOMAIN]: Copywriting Core Capabilities: Headlines (AIDA, PAS, 4U's), Body Copy, CTAs, Landing Pages, Ad Copy, Sales Pages, Product Descriptions, Brand Messaging, Email Copy, Persuasive Writing
[BRAND VOICE]: {FILL IN from brand-kit/brand-voice.md, or "Not available"}
[HISTORICAL]: {FILL IN top 2-3 learnings from what-works.md, or "No data yet"}
===END INJECTED CONTEXT===

ANTI-HALLUCINATION: Mark unverified claims with [UNVERIFIED]. Do not invent statistics or URLs. Cite sources.

STEP-BY-STEP:
1. Check output/content/ for previous copy work (use Glob tool: pattern "output/content/copy-*.md")
2. Check resources/brand-kit/brand-voice.md for brand voice guidelines (use Read tool if file exists, skip if not)
3. List assumptions before starting
5. Write the copy:
   - For Headlines/Taglines: Provide at least 10 variations
   - For CTAs: Provide at least 8 variations with context notes
   - For Landing Pages: Include hero, benefits, social proof, FAQ, CTA sections with clear labels
   - For Ad Copy: Provide 5-10 variations per ad element (headline, description) with character counts
   - For Email Copy: Include subject line (5+ variations), preview text, body copy with personalization placeholders
   - For Website Copy: Organize by page sections with clear headings
   - For Sales Copy: Use long-form structure with compelling hooks, benefit stacks, objection handling
   - For Product Descriptions: Focus on benefits over features, include sensory language, SEO keywords
6. Save to output/content/YYYY-MM-DD-copy-[TASK].md (replace [TASK] with specific task type like "headlines-saas-product")
7. Add a "Source Confidence" section at the end of your deliverable (web-verified: X, inferred: Y, unverified: Z, confidence: HIGH/MEDIUM/LOW)
8. Report: file path + summary of deliverables + word/character counts where relevant

USER CONTEXT:
- Product/Service: [FROM STEP 3 - product/service and conversion goal]
- Framework: [FROM STEP 3 - selected framework]
- Audience & Tone: [FROM STEP 3 - target audience and tone]
- Additional Details: [FROM STEP 3 - task-specific questions]

TASK: Write [TASK TYPE from STEP 1] using the [FRAMEWORK] framework for [PRODUCT/SERVICE], targeting [AUDIENCE] with [TONE] tone.

OUTPUT FORMAT:
Use this markdown structure:

---
# [TASK TYPE] — [Product/Service Name]
**Date:** YYYY-MM-DD
**Framework:** [Framework Used]
**Tone:** [Tone]
**Target Audience:** [Audience]

## Context
[Brief summary of product, goal, audience]

## Deliverables

### [Section 1 - e.g., Headlines]
[Content with clear numbering/labeling]

### [Section 2 - e.g., Body Copy]
[Content with clear numbering/labeling]

### [Section 3 - e.g., CTAs]
[Content with clear numbering/labeling]

## Usage Notes
[Where to use this copy, A/B testing suggestions, character counts if relevant]

## Next Steps
- Suggest: /seo for SEO optimization
- Suggest: /social for social media posts using this copy
- Suggest: /email for email sequences using this copy
- Suggest: /funnel for conversion optimization of landing page

---

Developed by 10x.in
---
"""
)
```

**Replace these placeholders in the prompt:**
- `[TASK TYPE from STEP 1]` → The task type determined in STEP 1 (e.g., "Headlines & Taglines", "Landing Page Copy", "Ad Copy")
- `[FROM STEP 3 - ...]` → The specific user responses collected in STEP 3
- `[TASK]` in filename → Abbreviated task name (e.g., "headlines-saas-product", "landing-page-fitness-app", "ad-copy-ecommerce")

### STEP 5: Wait and Deliver

1. Wait for agent to complete (Task tool will notify when done)
2. Read output file (use Read tool on output/content/YYYY-MM-DD-copy-[TASK].md)
3. Present copy with clear formatting:
   - For headlines/CTAs: present all variations in a numbered list
   - For landing pages: show section by section with visual breaks
   - For ad copy: show variations with character counts
   - For email: show subject lines, preview text, and body separately
4. Suggest follow-up actions:
   - `/seo` for SEO optimization of the copy
   - `/social` for social media posts using this copy
   - `/email` for email sequences (if not already email copy)
   - `/ads` for ad campaigns (if not already ad copy)
   - `/funnel` for conversion optimization of the page this copy lives on
   - `/brand` to refine brand voice guide based on this copy

### Examples

- `/copy` — Show the copywriting task menu
- `/copy headlines` — Jump to headline generation
- `/copy cta` — Jump to CTA writing
- `/copy landing-page` — Jump to landing page copy
- `/copy ad` — Jump to ad copy creation
- `/copy email` — Jump to email copy
- `/copy sales` — Jump to sales copy
- `/copy product` — Jump to product descriptions

---

*Developed by 10x.in*
