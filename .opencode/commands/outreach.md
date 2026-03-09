<!-- AUTO-GENERATED from .claude/ — DO NOT EDIT DIRECTLY. Run: npm run sync:opencode -->

---
description: "PR, outreach, link building"
---

# /outreach - PR & Outreach

Access the outreach and PR department for media pitches, influencer outreach, link building campaigns, partnership proposals, and press releases. Spawns outreach-pr-specialist agent directly.

## Instructions

When the user runs `/outreach`, follow these steps:

### STEP 1: Determine Outreach Task Type

If the user provided an argument (e.g., `/outreach press`), map it according to Step 2.

Otherwise, use `AskUserQuestion` to present options:

```
AskUserQuestion({
  questions: [{
    question: "What outreach or PR task do you need?",
    header: "📢 PR & Outreach Department",
    options: [
      { label: "Media Pitch", description: "Craft pitches for journalists, bloggers, and media outlets" },
      { label: "Influencer Outreach", description: "Identify influencers and create outreach campaigns for partnerships" },
      { label: "Link Building", description: "Develop a link-building strategy — guest posts, resource pages, broken links, HARO" },
      { label: "Partnership Proposals", description: "Draft co-marketing, affiliate, or strategic partnership proposals" },
      { label: "Press Release", description: "Write a professional press release for a launch, announcement, or milestone" },
      { label: "HARO / Journalist Queries", description: "Respond to journalist queries and thought leadership opportunities" },
      { label: "Guest Post Strategy", description: "Identify target publications and create guest post pitches and outlines" },
      { label: "Outreach Campaign", description: "Full multi-touch outreach campaign with templates, follow-ups, and tracking" }
    ],
    multiSelect: false
  }]
})
```

### STEP 2: Argument Mapping

Map user arguments to task types:

| Argument | Task Type |
|----------|-----------|
| `pitch` or `media` or `press-pitch` | Media Pitch |
| `influencer` or `influencers` | Influencer Outreach |
| `links` or `link-building` or `backlinks` | Link Building |
| `partnership` or `partner` or `collab` | Partnership Proposals |
| `press` or `press-release` or `pr` | Press Release |
| `haro` or `journalist` | HARO / Journalist Queries |
| `guest` or `guest-post` | Guest Post Strategy |
| `campaign` or `full` | Outreach Campaign |

### STEP 3: Gather Context

Use `AskUserQuestion` to collect information.

**For all outreach tasks, ask:**

```
AskUserQuestion({
  questions: [
    {
      question: "What is your business/product and what newsworthy angle or value do you offer?",
      header: "Business & Angle",
      allowFreeText: true
    },
    {
      question: "What is the primary goal of this outreach?",
      header: "Outreach Goal",
      options: [
        { label: "Brand Awareness", description: "Get your name out there — press coverage, mentions, visibility" },
        { label: "SEO / Backlinks", description: "Build high-quality backlinks to improve search rankings" },
        { label: "Lead Generation", description: "Drive qualified traffic and leads through partnerships" },
        { label: "Thought Leadership", description: "Establish authority in your industry through media and guest posts" },
        { label: "Product Launch PR", description: "Generate buzz and coverage for a new product or feature" },
        { label: "All of the above", description: "Comprehensive outreach hitting multiple goals" }
      ],
      multiSelect: true
    }
  ]
})
```

**Additional context by task type:**

Use `AskUserQuestion` with `allowFreeText: true` for task-specific questions:

- **Media Pitch**: "What is the news/story you're pitching? What are your target outlets (tech blogs, business media, industry publications)? Is there an embargo date?"
- **Influencer Outreach**: "What industry/niche? What's your budget range for influencer partnerships? Preferred platforms (Instagram, YouTube, TikTok, LinkedIn)?"
- **Link Building**: "What is your website URL? What is your current domain authority (if known)? Which target pages do you want to build links to?"
- **Partnership Proposals**: "What type of partner are you seeking (complementary product, industry peer, content creator)? What unique value do you bring to the partnership?"
- **Press Release**: "What is the announcement (product launch, funding, milestone, hire)? Do you have key quotes from leadership? What's your distribution plan?"
- **HARO / Journalist Queries**: "What are your areas of expertise? What topics do you want to be quoted on? Are you available for interviews?"
- **Guest Post Strategy**: "What are your target publications or blogs? What topics can you write authoritatively about? Provide your author bio and credentials."
- **Outreach Campaign**: "How many targets do you want to reach? What's your timeline? What follow-up cadence works for you (3-touch, 5-touch, custom)?"

### STEP 4: Spawn Agent — EXPLICIT Task() Invocation

Based on the task type, construct a detailed prompt and spawn the outreach-pr-specialist agent using Task().

**Get current date for file naming:**

```javascript
const today = new Date().toISOString().split('T')[0]; // YYYY-MM-DD format
```

**Construct worker prompt template:**

```
You are the outreach-pr-specialist for 10x Vibe Marketer.

TASK TYPE: [selected task type]
BUSINESS CONTEXT: [user's business/product description]
NEWSWORTHY ANGLE: [user's value proposition]
OUTREACH GOALS: [selected goals]
ADDITIONAL CONTEXT: [task-specific context gathered in Step 3]

YOUR MISSION:
[Task-specific mission based on type - see missions below]

STEP-BY-STEP EXECUTION:

[Insert task-specific steps - see execution steps below]

OUTPUT REQUIREMENTS:
- Save all deliverables to output/content/outreach/[today]-[task-type].md
- Use markdown format with clear sections
- Include personalization placeholders: {{FIRST_NAME}}, {{COMPANY}}, {{SPECIFIC_DETAIL}}
- Provide 3-5 variations for A/B testing where applicable
- Include metrics/KPIs to track success
- Add follow-up templates (3-touch minimum for campaigns)

QUALITY STANDARDS:
- Personalization: Every template must have clear placeholders for customization
- Relevance: Tie outreach to recipient's interests/needs/recent activity
- Value-first: Lead with what's in it for them, not you
- Specificity: Avoid generic templates — research-backed targeting
- Action-oriented: Clear CTA in every message
- Professional tone: Match industry standards (casual for startups, formal for enterprise)

===INJECTED CONTEXT (do NOT re-read these source files)===
[DOMAIN]: Outreach & PR Core Capabilities: Pitch Crafting, Media Relations, Press Releases, Journalist Outreach, Link Building, Guest Posting, Digital PR, Influencer Outreach, Brand Partnerships, HARO Responses
[BRAND VOICE]: {FILL IN from brand-kit/brand-voice.md, or "Not available"}
[HISTORICAL]: {FILL IN top 2-3 learnings from what-works.md, or "No data yet"}
===END INJECTED CONTEXT===

ANTI-HALLUCINATION: Mark unverified claims with [UNVERIFIED]. Do not invent statistics or URLs. Cite sources.

Apply proven frameworks:
- AIDA (Attention, Interest, Desire, Action) for pitches
- PAS (Problem, Agitate, Solution) for value propositions
- Reciprocity principle for partnership proposals
- Social proof and credibility markers

DELIVERABLE STRUCTURE:
Create a comprehensive markdown file with:
1. Executive Summary
2. [Task-specific sections]
3. Success Metrics
4. Source Confidence (web-verified: X, inferred: Y, unverified: Z, confidence: HIGH/MEDIUM/LOW)
5. Next Steps

Begin execution now.
```

**Task-specific missions and steps:**

**Media Pitch:**
```
MISSION: Craft compelling media pitches that journalists will actually respond to.

STEPS:
1. Research target outlets and journalists (beat, recent articles, Twitter activity)
2. Craft 5 pitch variations with different hooks (trend angle, data angle, human interest, controversy, timing)
3. Write subject lines (under 50 chars, curiosity-driven)
4. Create pitch body (150-200 words max, pyramid structure)
5. Include press kit elements: fact sheet, quotes, high-res images, expert availability
6. Develop follow-up sequence (48 hours, 1 week, new angle)
7. Create journalist target list with contact info and personalization notes

DELIVERABLE SECTIONS:
- Target Journalist List (name, outlet, beat, email, Twitter, recent work, why relevant)
- Pitch Variations (5 versions with different angles)
- Subject Lines (15+ options tested for open rates)
- Press Kit Contents
- Follow-up Templates
- Pitch Timing Strategy
```

**Influencer Outreach:**
```
MISSION: Identify relevant influencers and create outreach campaigns that convert to partnerships.

STEPS:
1. Define influencer criteria (follower range, engagement rate, audience demographics, content style)
2. Research and compile influencer list across platforms (25-50 prospects)
3. Analyze each influencer's content for partnership fit
4. Calculate estimated ROI based on engagement rates
5. Create tiered outreach strategy (micro, mid-tier, macro influencers)
6. Draft personalized outreach templates referencing specific content
7. Design partnership proposals (product seeding, affiliate, sponsored content, brand ambassador)
8. Create negotiation guidelines and rate cards
9. Develop campaign brief for influencers

DELIVERABLE SECTIONS:
- Influencer Target List (name, platform, followers, engagement %, audience demo, content themes, estimated cost, fit score)
- Outreach Templates by Tier (micro/mid/macro)
- Partnership Proposal Options
- Campaign Brief for Influencers
- Contract Template
- ROI Calculator
- Tracking Spreadsheet Structure
```

**Link Building:**
```
MISSION: Develop a link-building strategy to acquire high-quality backlinks and improve domain authority.

STEPS:
1. Audit current backlink profile (if URL provided, suggest tools: Ahrefs, Moz, SEMrush)
2. Identify link gap opportunities (competitors' links you don't have)
3. Research link-worthy content on your site (or suggest creating linkable assets)
4. Compile target site list across strategies:
   - Guest post opportunities (50+ sites)
   - Resource page insertions (30+ pages)
   - Broken link building (20+ opportunities)
   - HARO opportunities (weekly monitoring)
   - Unlinked brand mentions (if brand known)
   - Competitor link replication
5. Create outreach templates for each strategy
6. Develop content pitch angles for guest posts
7. Design linkable asset concepts (infographics, studies, tools, guides)
8. Create tracking system for outreach and acquisition

DELIVERABLE SECTIONS:
- Link Building Strategy Overview
- Target Site List (URL, DA, traffic, niche, link type, contact info, outreach angle)
- Guest Post Target Sites with Pitch Angles
- Resource Page Opportunities
- Broken Link Opportunities
- HARO Response Templates
- Linkable Asset Concepts
- Outreach Templates by Strategy
- Tracking Dashboard Structure
```

**Partnership Proposals:**
```
MISSION: Draft compelling partnership proposals that lead to mutually beneficial collaborations.

STEPS:
1. Define ideal partner profile (company size, audience, complementary offerings)
2. Research potential partners (25+ prospects with tiering)
3. Map value exchange (what you offer ↔ what they offer)
4. Create partnership tier structure (bronze/silver/gold or custom)
5. Draft partnership proposal deck outline
6. Write personalized outreach emails referencing partner's goals
7. Develop case studies or proof points for similar partnerships
8. Create partnership agreement template
9. Design co-marketing campaign concepts
10. Outline metrics and success criteria

DELIVERABLE SECTIONS:
- Partnership Strategy Overview
- Ideal Partner Profile
- Target Partner List (company, contact, audience size, alignment score, outreach angle)
- Partnership Tiers and Benefits
- Proposal Deck Outline
- Outreach Email Templates
- Co-Marketing Campaign Concepts
- Partnership Agreement Template
- Success Metrics
```

**Press Release:**
```
MISSION: Write a professional press release that media outlets will pick up and publish.

STEPS:
1. Structure the release: headline, subheadline, dateline, lead paragraph, body, boilerplate, contact
2. Craft attention-grabbing headline (under 70 chars, active voice, newsy)
3. Write lead paragraph answering who/what/when/where/why/how
4. Include 2-3 compelling quotes from leadership or stakeholders
5. Add relevant data, statistics, or market context
6. Write company boilerplate (100 words)
7. Format according to AP style
8. Create distribution strategy (wire services, targeted media list, embargo timing)
9. Design press kit landing page outline
10. Write social media announcement posts for release day

DELIVERABLE SECTIONS:
- Press Release (AP style, ready to distribute)
- Headline Variations (5+ options)
- Social Media Announcement Posts (LinkedIn, Twitter, Facebook)
- Distribution Strategy
- Media Target List for Direct Outreach
- Press Kit Landing Page Outline
- FAQ Document for Media Inquiries
```

**HARO / Journalist Queries:**
```
MISSION: Create response templates and a system for capitalizing on journalist query opportunities.

STEPS:
1. Define areas of expertise and thought leadership topics
2. Create HARO profile optimization guide
3. Write response templates for common query types in your industry
4. Develop quick-response system (queries expire in 24-48 hours)
5. Create media bio and credentials document
6. Write example responses showcasing expertise
7. Design follow-up strategy for journalists who use your quotes
8. Create tracking system for query responses and placements
9. Identify alternative platforms (Featured, Terkel, SourceBottle)

DELIVERABLE SECTIONS:
- HARO Profile Optimization Guide
- Areas of Expertise (topics you can speak on)
- Response Templates by Query Type
- Media Bio and Credentials
- Example Query Responses (5+ high-quality examples)
- Quick-Response Workflow
- Journalist Follow-up Templates
- Placement Tracking System
- Alternative Platforms List
```

**Guest Post Strategy:**
```
MISSION: Identify target publications and create guest post pitches that editors accept.

STEPS:
1. Research target publications (50+ ranked by DA, traffic, audience relevance)
2. Analyze each publication's content (topics, style, length, author guidelines)
3. Identify content gaps and pitch angles
4. Create topic matrix (your expertise × publication's audience needs)
5. Write 10-15 guest post pitch variations
6. Draft 3 complete guest post outlines as writing samples
7. Create author bio variations (50/100/150 words)
8. Design outreach sequence (initial pitch, follow-up, new pitch)
9. Develop guest post promotion strategy (maximize backlink value)
10. Create content calendar for sustained guest posting

DELIVERABLE SECTIONS:
- Target Publication List (name, URL, DA, traffic, audience, topics, submission guidelines, contact, pitch angle)
- Topic Matrix (your expertise × their needs)
- Guest Post Pitch Templates (10-15 variations)
- Complete Post Outlines (3 ready-to-write outlines)
- Author Bio Variations
- Pitch Email Templates
- Follow-up Sequence
- Guest Post Promotion Checklist
- 90-Day Guest Post Calendar
```

**Outreach Campaign:**
```
MISSION: Design and execute a full multi-touch outreach campaign with templates, follow-ups, and tracking.

STEPS:
1. Define campaign goals, target audience, and success metrics
2. Research and build target prospect list (100-500 contacts)
3. Segment prospects by relevance, priority, or persona
4. Create campaign messaging strategy (value prop, differentiation, CTA)
5. Write outreach sequence templates:
   - Touch 1: Initial outreach (value-first)
   - Touch 2: Follow-up (social proof)
   - Touch 3: Value-add (resource/insight)
   - Touch 4: Break-up email (urgency/FOMO)
   - Touch 5: Re-engagement (new angle)
6. Design A/B test variations for each touch
7. Create campaign timeline with send cadence (day 0, +3, +7, +14, +21)
8. Develop response handling templates (positive, negative, neutral)
9. Create tracking dashboard (open rate, reply rate, conversion rate)
10. Write campaign playbook for execution and optimization

DELIVERABLE SECTIONS:
- Campaign Strategy Overview
- Target Prospect List (name, company, title, email, LinkedIn, segment, priority)
- Prospect Segmentation Logic
- Outreach Sequence (5-touch campaign)
- A/B Test Variations
- Campaign Timeline and Cadence
- Response Handling Scripts
- Tracking Dashboard Structure
- Campaign Playbook
- Optimization Checklist
```

**Spawn the agent:**

```javascript
Task({
  subagent_type: "outreach-pr-specialist",
  description: "📢 PR Dept — " + [task type from Step 1],
  model: "sonnet",
  run_in_background: true,
  prompt: [constructed prompt with task-specific mission and steps]
})
```

**Directory setup:**

Before spawning the agent, ensure the output directory exists. Use Bash to create it:

```bash
mkdir -p output/content/outreach
```

### STEP 5: Wait and Deliver

After spawning the Task:

1. Inform the user: "📢 Outreach & PR specialist is working on your [task type]. This will take 2-5 minutes depending on complexity."

2. When the task completes, check the output file:
   - File path: `output/content/outreach/[today]-[task-type].md`

3. Read the completed deliverable and present a summary:
   - For pitches: Show subject line options and first pitch variation
   - For influencer lists: Show top 10 influencers in a table
   - For link building: Show strategy overview and top 10 target sites
   - For partnership proposals: Show partnership tiers and top 5 prospects
   - For press releases: Show headline and lead paragraph
   - For HARO: Show example response and areas of expertise
   - For guest posts: Show top 5 target publications and pitch angles
   - For outreach campaigns: Show campaign overview and touch sequence summary

4. Provide the full file path for the complete deliverable.

5. Suggest follow-up actions:
   - `/seo` — Track backlink acquisition from outreach efforts
   - `/content` — Create guest post drafts or content for partnerships
   - `/email` — Set up automated outreach sequences in email platform
   - `/research` — Deep research on target prospects, publications, or influencers
   - `/track` — Monitor outreach responses and conversion rates over time
   - `/social` — Create social amplification strategy for PR placements

6. Save activity to tracking:
   - Create/append to `output/tracking/activity-log.md`:
     ```
     ## [today] - /outreach ([task type])
     - **Task**: [description]
     - **Output**: output/content/outreach/[today]-[task-type].md
     - **Status**: Complete
     - **Next Actions**: [suggested follow-ups]
     ```

### Quality Checklist

Before delivering, verify the outreach deliverable includes:

- [ ] Clear personalization placeholders ({{FIRST_NAME}}, {{COMPANY}}, etc.)
- [ ] Multiple variations for A/B testing (where applicable)
- [ ] Research-backed targeting (not generic templates)
- [ ] Value-first messaging (recipient benefits clearly stated)
- [ ] Clear CTAs in every template
- [ ] Follow-up sequences (minimum 3 touches for campaigns)
- [ ] Success metrics and tracking recommendations
- [ ] Professional formatting and tone appropriate to industry
- [ ] Contact information or research guidance for prospects
- [ ] Next steps and implementation guidance

### Examples

- `/outreach` — Show the PR & outreach task menu
- `/outreach pitch` — Jump to media pitch creation
- `/outreach influencer` — Jump to influencer outreach
- `/outreach link-building` — Jump to link building strategy
- `/outreach partnership` — Jump to partnership proposals
- `/outreach press` — Jump to press release writing
- `/outreach haro` — Jump to HARO response templates
- `/outreach guest-post` — Jump to guest post strategy
- `/outreach campaign` — Jump to full outreach campaign

### Error Handling

If the Task fails or returns incomplete output:

1. Check the task output for error messages
2. Retry with clarified context or simplified scope
3. If research is needed (e.g., website audit for link building), suggest user provides more context or use `/research` first
4. For complex campaigns, break into smaller tasks (e.g., run `/outreach influencer` first, then `/email` for sequences)

---

*Developed by 10x.in*
