<!-- AUTO-GENERATED from .claude/ — DO NOT EDIT DIRECTLY. Run: npm run sync:opencode -->

---
description: "Email marketing and sequences"
---

# /email - Email Marketing

Access the email marketing department for welcome sequences, newsletters, drip campaigns, segmentation strategy, and email optimization. This command spawns an email-marketer agent to complete your task.

## Instructions

When the user runs `/email`, follow these steps IN ORDER. Do NOT skip steps.

---

## STEP 1: Determine Task Type

**IF** the user provided an argument (e.g., `/email welcome-sequence`):
- Match the argument using the table in STEP 2
- Skip directly to STEP 3

**OTHERWISE** (no argument provided):
- Use `AskUserQuestion` tool with the following EXACT configuration:

```
AskUserQuestion({
  questions: [{
    question: "What email marketing task do you need?",
    header: "Email Marketing Department",
    options: [
      { label: "Welcome Sequence", description: "Multi-email onboarding series for new subscribers or customers" },
      { label: "Newsletter", description: "Design and write a newsletter issue or recurring newsletter template" },
      { label: "Drip Campaign", description: "Automated email series triggered by user behavior or time delays" },
      { label: "Segmentation Strategy", description: "Define audience segments and tailor messaging for each group" },
      { label: "Re-engagement Campaign", description: "Win back inactive subscribers with targeted re-engagement emails" },
      { label: "Product Launch Emails", description: "Pre-launch, launch day, and follow-up email sequence for a new product" },
      { label: "Sales Sequence", description: "Cold or warm outreach email sequence to convert leads" },
      { label: "Email Audit", description: "Review current email performance — open rates, CTR, deliverability, copy quality" }
    ],
    multiSelect: false
  }]
})
```

---

## STEP 2: Argument Mapping

If the user provided an argument, match it to a task type:

| Argument | Task Type |
|----------|-----------|
| `welcome` or `welcome-sequence` or `onboarding` | Welcome Sequence |
| `newsletter` or `news` | Newsletter |
| `drip` or `drip-campaign` or `automation` | Drip Campaign |
| `segment` or `segmentation` | Segmentation Strategy |
| `re-engage` or `winback` or `reactivation` | Re-engagement Campaign |
| `launch` or `product-launch` | Product Launch Emails |
| `sales` or `outreach` or `cold-email` | Sales Sequence |
| `audit` or `review` | Email Audit |

---

## STEP 3: Gather Context

Use `AskUserQuestion` to collect information. Call this tool with ALL questions below:

### Universal Questions (ask for ALL task types):

```
AskUserQuestion({
  questions: [
    {
      question: "What is your business/product and who receives these emails?",
      header: "Business & Audience",
      allowFreeText: true
    },
    {
      question: "What email platform do you use (or plan to use)?",
      header: "Email Platform",
      options: [
        { label: "Mailchimp", description: "Popular all-in-one email marketing" },
        { label: "ConvertKit / Kit", description: "Creator-focused email platform" },
        { label: "ActiveCampaign", description: "Advanced automation and CRM" },
        { label: "HubSpot", description: "Full marketing suite with email" },
        { label: "Klaviyo", description: "E-commerce focused email and SMS" },
        { label: "Brevo (Sendinblue)", description: "Transactional and marketing email" },
        { label: "Not decided yet", description: "I need a recommendation" },
        { label: "Other", description: "I'll specify my platform" }
      ],
      multiSelect: false
    }
  ]
})
```

### Task-Specific Questions:

**For Welcome Sequence:**
```
AskUserQuestion({
  questions: [{
    question: "How many emails in the sequence? What's the primary goal? What happens immediately after signup?",
    header: "Welcome Sequence Details",
    allowFreeText: true
  }]
})
```

**For Newsletter:**
```
AskUserQuestion({
  questions: [{
    question: "What's the newsletter frequency? Content type (curated, original, mixed)? Key sections to include?",
    header: "Newsletter Details",
    allowFreeText: true
  }]
})
```

**For Drip Campaign:**
```
AskUserQuestion({
  questions: [{
    question: "What's the trigger event? How many emails? Goal (nurture, convert, educate)?",
    header: "Drip Campaign Details",
    allowFreeText: true
  }]
})
```

**For Segmentation Strategy:**
```
AskUserQuestion({
  questions: [{
    question: "Current list size? What data do you collect about subscribers? Business model (B2B, B2C, SaaS, e-commerce)?",
    header: "Segmentation Details",
    allowFreeText: true
  }]
})
```

**For Re-engagement Campaign:**
```
AskUserQuestion({
  questions: [{
    question: "How long since last engagement defines 'inactive'? What's the win-back offer or incentive?",
    header: "Re-engagement Details",
    allowFreeText: true
  }]
})
```

**For Product Launch Emails:**
```
AskUserQuestion({
  questions: [{
    question: "Launch date? Product details? Need pre-launch teasers or just launch day + follow-up?",
    header: "Product Launch Details",
    allowFreeText: true
  }]
})
```

**For Sales Sequence:**
```
AskUserQuestion({
  questions: [{
    question: "B2B or B2C? Average deal size? Current conversion rate (if known)?",
    header: "Sales Sequence Details",
    allowFreeText: true
  }]
})
```

**For Email Audit:**
```
AskUserQuestion({
  questions: [{
    question: "Current open rate? Click rate? List size? Share 2-3 recent campaign examples or links if available.",
    header: "Email Audit Details",
    allowFreeText: true
  }]
})
```

---

## STEP 4: Spawn Email Marketer Agent

Use the `Task` tool to spawn the email-marketer agent with this EXACT template:

**IMPORTANT:** Replace the placeholders below with actual values from STEP 1-3:
- `[TASK_TYPE]` = The task type from STEP 1 or STEP 2
- `[BUSINESS_CONTEXT]` = The business/product/audience answer from STEP 3
- `[EMAIL_PLATFORM]` = The email platform answer from STEP 3
- `[TASK_SPECIFIC_DETAILS]` = The task-specific answer from STEP 3
- `[SPECIFIC_TASK_INSTRUCTIONS]` = Generate specific instructions based on task type (see below)

### Task-Specific Instructions by Type:

**Welcome Sequence:**
```
Create a welcome email sequence with:
- Subject lines optimized for open rates
- Preview text (first ~50 characters visible before opening)
- Complete body copy for each email with engaging storytelling
- Clear CTAs (calls-to-action) for each email
- Recommended send timing (e.g., Email 1: immediate, Email 2: +2 days, etc.)
- Suggested automation triggers
```

**Newsletter:**
```
Design a newsletter template with:
- Compelling subject line strategy
- Newsletter structure (sections, content blocks)
- Sample content for one complete issue
- Visual layout recommendations
- Frequency and content calendar suggestions
```

**Drip Campaign:**
```
Create a drip campaign with:
- Trigger definition and automation setup
- Email sequence with progressive value delivery
- Subject lines and preview text for each email
- Complete body copy with strategic CTAs
- Send timing and delay recommendations
- Performance metrics to track
```

**Segmentation Strategy:**
```
Develop a segmentation strategy with:
- Segment definitions (criteria, size estimates)
- Messaging angles for each segment
- Personalization recommendations
- Data collection strategy
- Implementation roadmap for [EMAIL_PLATFORM]
```

**Re-engagement Campaign:**
```
Create a re-engagement campaign with:
- Attention-grabbing subject lines for inactive subscribers
- Progressive incentive structure across emails
- Win-back offer positioning
- Clean-up strategy (when to remove non-responders)
- A/B testing recommendations
```

**Product Launch Emails:**
```
Create product launch email sequence with:
- Pre-launch teaser emails (if applicable)
- Launch day announcement email
- Follow-up emails (social proof, urgency, last chance)
- Subject lines optimized for each phase
- CTA strategy to drive conversions
- Timeline and send schedule
```

**Sales Sequence:**
```
Create a sales email sequence with:
- Cold/warm email templates (depending on audience warmth)
- Value proposition positioning in each email
- Social proof and credibility elements
- Follow-up cadence and timing
- CTA strategy and next-step clarity
- Reply handling guidance
```

**Email Audit:**
```
Conduct an email marketing audit covering:
- Deliverability analysis (domain health, authentication)
- Open rate and CTR benchmarking
- Subject line analysis (length, power words, personalization)
- Copy quality assessment (clarity, value, CTAs)
- Segmentation and personalization opportunities
- Automation workflow review
- Design and mobile optimization
- Actionable recommendations with priority ratings
```

### Task Tool Invocation:

```
Task({
  subagent_type: "email-marketer",
  description: "📧 Email Dept — [TASK_TYPE]",
  model: "sonnet",
  run_in_background: true,
  prompt: `CONTEXT: You are a WORKER agent for the 10X Vibe Marketer agency.
You are the Email Marketing specialist.
PLATFORM: win32
PROJECT_ROOT: C:\\Users\\Anit\\Downloads\\Vibe-Marketer

RULES:
- Complete ONLY the email task below
- Use tools directly (Read, Write, Glob, Grep, Bash)
- Do NOT spawn sub-agents or use Task tool
- Save to: output/content/email-sequences/
- Filename format: YYYY-MM-DD-email-[description].md (use current date)
- Include complete deliverables (subject lines, preview text, body copy, CTAs, timing)

===INJECTED CONTEXT (do NOT re-read these source files)===
[DOMAIN]: Email Marketing Core Capabilities: Email Sequences, Drip Campaigns, Newsletter Strategy, Subject Lines, Segmentation, A/B Testing, Welcome Sequences, Nurture Campaigns, Re-engagement, Deliverability
[BRAND VOICE]: {FILL IN from brand-kit/brand-voice.md, or "Not available"}
[HISTORICAL]: {FILL IN top 2-3 learnings from what-works.md, or "No data yet"}
===END INJECTED CONTEXT===

ANTI-HALLUCINATION: Mark unverified claims with [UNVERIFIED]. Do not invent statistics or URLs. Cite sources.

STEP-BY-STEP PROCESS:
1. Check output/content/email-sequences/ for previous email work (use Glob tool)
2. Check resources/brand-kit/ for brand voice guidelines if available (use Read tool)
3. List your assumptions clearly before starting (e.g., tone, audience level, brand voice)
4. Create the email deliverable according to the task requirements
5. Save to output/content/email-sequences/ with proper filename
6. Add a "Source Confidence" section at the end of your deliverable (web-verified: X, inferred: Y, unverified: Z, confidence: HIGH/MEDIUM/LOW)
7. Report back with: file path + executive summary

USER CONTEXT:
- Business: [BUSINESS_CONTEXT]
- Email platform: [EMAIL_PLATFORM]
- Task: [TASK_TYPE]
- Details: [TASK_SPECIFIC_DETAILS]

TASK: [SPECIFIC_TASK_INSTRUCTIONS]

OUTPUT FORMAT:
Structure your markdown file with:
# [TASK_TYPE] - [Business Name]

## Summary
[Brief overview of the deliverable]

## Email 1: [Title]
**Subject Line:** [Subject]
**Preview Text:** [Preview]
**Send Timing:** [When to send]

[Body copy with clear sections and CTA]

---

## Email 2: [Title]
[Repeat format]

---

## Implementation Notes
- Platform-specific setup instructions
- Automation triggers
- Segmentation recommendations
- A/B testing suggestions
- Performance metrics to track

## Assumptions Made
[List any assumptions about brand voice, audience, product, etc.]`
})
```

---

## STEP 5: Wait and Deliver

After the Task completes:

1. **Read the output file** using the Read tool to retrieve the final deliverable
2. **Present results to the user** with:
   - File path where the deliverable was saved
   - Summary of what was created
   - Highlight key elements (subject lines, number of emails, timing, CTAs)
   - For segmentation: present segments as a table
   - For audits: highlight top 3 issues and recommendations
3. **Suggest follow-up actions:**
   - `/funnel` - Optimize the conversion funnel these emails feed into
   - `/copy` - Refine individual email copy with A/B variants
   - `/track` - Monitor campaign performance after launch
   - `/content` - Create supporting content (landing pages, blog posts)
   - `/social` - Coordinate social media promotion with email sends

---

## Examples

- `/email` — Show the email marketing task menu
- `/email welcome-sequence` — Jump to welcome sequence creation
- `/email newsletter` — Jump to newsletter design
- `/email drip` — Jump to drip campaign creation
- `/email segmentation` — Jump to segmentation strategy
- `/email sales` — Jump to sales sequence creation
- `/email audit` — Jump to email performance audit
- `/email launch` — Jump to product launch email sequence
- `/email re-engage` — Jump to re-engagement campaign

---

*Developed by 10x.in*
