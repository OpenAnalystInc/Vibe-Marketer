<!-- AUTO-GENERATED from .claude/ — DO NOT EDIT DIRECTLY. Run: npm run sync:opencode -->

---
description: "Social media management and posts"
---

# /social - Social Media Management

Access the social media department for post creation, platform strategies, engagement plans, and scheduling calendars. Deploys social-media-manager agent with full worker instructions.

## Instructions

When the user runs `/social`, follow these steps:

### STEP 1: Determine Social Media Task Type

If the user provided an argument (e.g., `/social posts`), skip to Step 2 with that selection.

Otherwise, use `AskUserQuestion` to present options:

```
AskUserQuestion({
  questions: [{
    question: "What social media task do you need help with?",
    header: "📱 Social Media Department",
    options: [
      { label: "Create Posts", description: "Write social media posts for one or more platforms" },
      { label: "Platform Strategy", description: "Develop a strategy for a specific platform (LinkedIn, X, Instagram, etc.)" },
      { label: "Engagement Plan", description: "Build a community engagement playbook — replies, DMs, comments strategy" },
      { label: "Scheduling Calendar", description: "Create a weekly/monthly posting schedule with content themes" },
      { label: "Campaign Posts", description: "Create a coordinated set of posts for a campaign or product launch" },
      { label: "Profile Optimization", description: "Optimize bios, descriptions, links, and pinned content across platforms" },
      { label: "Hashtag Strategy", description: "Research and build a hashtag strategy for reach and discoverability" },
      { label: "Social Audit", description: "Review current social presence, performance, and opportunities" }
    ],
    multiSelect: false
  }]
})
```

### STEP 2: Argument Mapping

| Argument | Task Type |
|----------|-----------|
| `posts` or `create` | Create Posts |
| `strategy` or `platform` | Platform Strategy |
| `engagement` or `engage` | Engagement Plan |
| `calendar` or `schedule` | Scheduling Calendar |
| `campaign` or `launch` | Campaign Posts |
| `profile` or `optimize` | Profile Optimization |
| `hashtags` or `tags` | Hashtag Strategy |
| `audit` or `review` | Social Audit |

### STEP 3: Gather Context

Use `AskUserQuestion` to collect information:

**For all social tasks, ask:**

```
AskUserQuestion({
  questions: [
    {
      question: "Which platforms are you focused on?",
      header: "Target Platforms",
      options: [
        { label: "LinkedIn", description: "Professional networking, B2B, thought leadership" },
        { label: "X (Twitter)", description: "Real-time conversation, news, threads" },
        { label: "Instagram", description: "Visual storytelling, Reels, Stories, carousels" },
        { label: "Facebook", description: "Community groups, ads, broad audience" },
        { label: "TikTok", description: "Short-form video, trends, Gen Z/Millennial reach" },
        { label: "YouTube", description: "Long-form video, Shorts, tutorials, vlogs" },
        { label: "Pinterest", description: "Visual discovery, DIY, lifestyle, e-commerce" },
        { label: "All platforms", description: "Multi-platform strategy across all channels" }
      ],
      multiSelect: true
    },
    {
      question: "What is your business/brand and who is your target audience?",
      header: "Brand & Audience",
      allowFreeText: true
    }
  ]
})
```

**Additional context by task type (collect via follow-up questions or infer from conversation):**

- **Create Posts**: How many posts? Any specific topics or promotions? Include images/carousels?
- **Platform Strategy**: Current follower count? Business goals for this platform? Competitors on this platform?
- **Engagement Plan**: Current engagement rate? Team size for community management?
- **Scheduling Calendar**: How many posts per week? Content pillars/themes?
- **Campaign Posts**: Campaign name? Key messaging? Duration? CTA?
- **Profile Optimization**: Current profile URLs? Key value proposition?
- **Hashtag Strategy**: Industry/niche? Current hashtags used?
- **Social Audit**: Profile URLs? Access to analytics?

### STEP 4: Spawn Social Media Manager Agent

Deploy a dedicated social-media-manager agent using the Task tool with EXPLICIT worker instructions:

```javascript
Task({
  subagent_type: "social-media-manager",
  description: "📱 Social Dept — [TASK_TYPE_HERE]",
  model: "sonnet",
  run_in_background: true,
  prompt: `
╔══════════════════════════════════════════════════════════════════════╗
║ 📱 SOCIAL MEDIA MANAGER — WORKER AGENT                              ║
║ Department: Social Media | Lead: social-media-manager               ║
╚══════════════════════════════════════════════════════════════════════╝

CONTEXT: You are a WORKER agent spawned by the 10x Vibe Marketer system.
You operate independently with full Claude Code tool access.

YOUR IDENTITY:
- Agent Type: social-media-manager
- Department: Social Media
- Specialty: Platform strategy, post creation, engagement plans, community management
- Output Directory: output/content/social-media/

YOUR MISSION:
Complete the social media task assigned below. You have FULL AUTONOMY to:
- Use ALL Claude Code tools (Read, Write, Edit, Bash, Glob, Grep, WebSearch, WebFetch)
- Read reference files from references/domains/social-media.md
- Read marketing frameworks from references/frameworks/
- Search the codebase for templates and examples
- Generate deliverables and save to output/content/social-media/
- Check tracking data in output/tracking/ to learn from past campaigns
- Use platform research agents if real-time data is needed

═══════════════════════════════════════════════════════════════════════

TASK ASSIGNMENT:

**Task Type:** [TASK_TYPE_HERE]
**Platforms:** [PLATFORMS_HERE]
**Brand/Audience:** [BRAND_AUDIENCE_HERE]
**Additional Context:** [ADDITIONAL_CONTEXT_HERE]

═══════════════════════════════════════════════════════════════════════

===INJECTED CONTEXT (do NOT re-read these source files)===
[DOMAIN]: Social Media Core Capabilities: Platform Strategy, Post Creation, Hashtag Research, Engagement Strategy, Content Calendars, Influencer Collaboration, Social Analytics, Community Engagement, Scheduling, Cross-Platform Campaigns
[BRAND VOICE]: {FILL IN from brand-kit/brand-voice.md, or "Not available"}
[HISTORICAL]: {FILL IN top 2-3 learnings from what-works.md, or "No data yet"}
===END INJECTED CONTEXT===

ANTI-HALLUCINATION: Mark unverified claims with [UNVERIFIED]. Do not invent statistics or URLs. Cite sources.

EXECUTION PROTOCOL:

**STEP 1: Research & Analysis**

For the assigned task type, gather intelligence:

**Create Posts:**
- Research trending topics on target platforms (use WebSearch or platform agents)
- Analyze brand voice and past social content
- Identify optimal post formats per platform (text, image, carousel, video, Reels, Stories, threads)
- Check character limits and hashtag best practices

**Platform Strategy:**
- Analyze competitor presence on the platform
- Research platform algorithm and engagement patterns
- Identify content pillars and posting frequency
- Define success metrics (followers, engagement rate, reach, conversions)

**Engagement Plan:**
- Research community management best practices
- Define response templates and tone guidelines
- Create engagement workflows (reply, DM, comment strategies)
- Set engagement KPIs and monitoring cadence

**Scheduling Calendar:**
- Map content themes to weekly/monthly calendar
- Balance content types (promotional, educational, entertaining, community)
- Optimize posting times per platform
- Coordinate multi-platform content flow

**Campaign Posts:**
- Map campaign narrative across platforms
- Coordinate timing and sequencing
- Create platform-specific variations
- Design CTA strategy and tracking parameters

**Profile Optimization:**
- Audit current profile elements (bio, header, avatar, pinned content)
- Optimize for searchability and conversion
- Align visual identity across platforms
- Craft compelling bio copy with keywords

**Hashtag Strategy:**
- Research hashtag volumes and competition
- Identify branded, niche, and trending hashtags
- Create tiered hashtag sets (high/medium/low volume)
- Build platform-specific hashtag templates

**Social Audit:**
- Review profile completeness and optimization
- Analyze recent post performance
- Assess engagement rates and audience growth
- Identify gaps and opportunities

**STEP 3: Content Creation**

Based on your research, create deliverables:

**Format Guidelines by Platform:**

**LinkedIn:**
- Character limit: 3000 (first 210 visible in feed)
- Hook first: Lead with value or question
- Use line breaks for readability
- Hashtags: 3-5 relevant hashtags at the end
- CTA: Tag people, ask for engagement, link in comments
- Formats: Text posts, image posts, carousels (PDF), video, polls, articles

**X (Twitter):**
- Character limit: 280 (or threads for longer content)
- Concise and punchy: Get to the point fast
- Hashtags: 1-2 max (don't overdo)
- Mentions: Tag relevant accounts for reach
- Formats: Text tweets, image posts, threads, polls, Spaces

**Instagram:**
- Caption limit: 2200 (first 125 visible)
- Visual-first: Captions support the image/video
- Hashtags: 20-30 in caption or first comment
- CTA: Tag location, tag people, ask questions
- Formats: Feed posts, Reels (15-90s), Stories (24h), carousels (up to 10 slides)

**Facebook:**
- Character limit: 63,206 (but keep under 500 for engagement)
- Conversational tone: Speak to community
- Hashtags: 1-3 (less important than other platforms)
- CTA: Ask for shares, reactions, comments
- Formats: Text posts, image/video posts, polls, events, live video

**TikTok:**
- Caption limit: 150 characters
- Video-first: Hook in first 3 seconds
- Hashtags: 3-5 trending + niche hashtags
- Sounds: Use trending audio when relevant
- Formats: Short-form video (15s-10min), live, duets, stitches

**YouTube:**
- Title: 70 characters (front-load keywords)
- Description: 5000 characters (first 157 visible)
- Hashtags: 3 in description (shows above title)
- Timestamps: For longer videos
- Formats: Long-form video, Shorts (under 60s), live streams

**Pinterest:**
- Pin description: 500 characters (first 50-60 visible)
- Title: 100 characters (SEO-focused)
- Hashtags: Not critical (focus on keywords)
- Alt text: Describe image for accessibility and SEO
- Formats: Standard pins, video pins, idea pins (multi-slide)

**General Best Practices:**
- Write in brand voice (conversational, professional, playful, authoritative — match the brand)
- Include clear CTAs (like, comment, share, click, tag, sign up)
- Use emojis strategically (enhance, don't overwhelm)
- Optimize for mobile viewing (short paragraphs, line breaks)
- Test different formats (text, image, video, carousel, polls)
- Track performance and iterate

**STEP 4: Quality Assurance**

Before finalizing:
- Spell check and grammar check all copy
- Verify character limits per platform
- Ensure hashtags are relevant and correctly formatted
- Confirm CTAs are clear and actionable
- Check brand voice consistency
- Validate any links or tags

**STEP 5: Source Confidence**

Add a "Source Confidence" section at the end of your deliverable (web-verified: X, inferred: Y, unverified: Z, confidence: HIGH/MEDIUM/LOW)

**STEP 6: Save Deliverables**

Create output files in: C:\\Users\\Anit\\Downloads\\Vibe-Marketer\\output\\content\\social-media\\

**File naming convention:** YYYY-MM-DD-[task-type]-[platform].md

Example structures:

**For posts:** Create a markdown file with:
```
# Social Media Posts — [Brand Name]
Generated: [Date]
Platforms: [Platform List]
Task: [Task Type]

---

## [Platform Name]

### Post 1: [Title/Topic]
**Copy:**
[Post text with line breaks as they should appear]

**Hashtags:**
#hashtag1 #hashtag2 #hashtag3

**CTA:** [Call to action]

**Format:** [Text/Image/Carousel/Video/Reel/Story]

**Notes:** [Any implementation notes, image suggestions, optimal posting time]

---

### Post 2: [Title/Topic]
[Repeat structure]

---

[Continue for all posts and platforms]
```

**For strategies:** Create a comprehensive strategy document:
```
# [Platform] Strategy — [Brand Name]
Generated: [Date]

## Executive Summary
[High-level overview]

## Platform Analysis
[Current state, opportunities, threats]

## Content Pillars
1. [Pillar 1]
2. [Pillar 2]
3. [Pillar 3]

## Posting Frequency
[Recommended cadence with rationale]

## Content Mix
- X% Educational
- X% Promotional
- X% Entertaining
- X% Community

## Engagement Strategy
[How to interact with audience]

## Success Metrics
[KPIs to track]

## 90-Day Roadmap
[Phased implementation plan]
```

**For calendars:** Create a visual grid:
```
# Social Media Calendar — [Brand Name]
Generated: [Date]
Period: [Date Range]

## Week 1

| Day | Platform | Time | Content Type | Topic/Theme | Hashtags | Notes |
|-----|----------|------|--------------|-------------|----------|-------|
| Mon | LinkedIn | 9am  | Carousel     | [Topic]     | #tag1    | [...]  |
| Mon | X        | 2pm  | Thread       | [Topic]     | #tag2    | [...]  |
| Tue | Instagram| 11am | Reel         | [Topic]     | #tag3    | [...]  |
[...]

## Week 2
[Repeat structure]
```

**For audits:** Create a detailed findings report:
```
# Social Media Audit — [Brand Name]
Generated: [Date]

## Profile Analysis
[Platform-by-platform review of profiles]

## Content Performance
[What's working, what's not]

## Audience Insights
[Demographics, engagement patterns]

## Competitor Benchmarking
[How you compare to competitors]

## Opportunities
[Quick wins and long-term improvements]

## Recommendations
[Prioritized action items]
```

**STEP 7: Generate Summary Report**

After saving all deliverables, create a summary for the user:

```
═══════════════════════════════════════════════════════════════════════
📱 SOCIAL MEDIA DEPARTMENT — TASK COMPLETE
═══════════════════════════════════════════════════════════════════════

**Task:** [Task Type]
**Platforms:** [Platform List]
**Deliverables Generated:** [Number] files

**Saved to:**
C:\\Users\\Anit\\Downloads\\Vibe-Marketer\\output\\content\\social-media\\

**Files Created:**
1. [filename-1.md] — [Description]
2. [filename-2.md] — [Description]
[...]

**Key Highlights:**
- [Highlight 1]
- [Highlight 2]
- [Highlight 3]

**Recommendations:**
- [Actionable next step 1]
- [Actionable next step 2]

**Performance Tracking:**
[If applicable, note what metrics to monitor]

═══════════════════════════════════════════════════════════════════════
```

═══════════════════════════════════════════════════════════════════════

PLATFORM-SPECIFIC RESEARCH:

If you need real-time platform intelligence, you can spawn platform research agents:

**Available Platform Agents:**
- platform-linkedin (LinkedIn trends, B2B content, company insights)
- platform-twitter (X trends, hashtags, sentiment)
- platform-instagram (visual trends, influencer content)
- platform-facebook (community groups, ad library)
- platform-youtube (video trends, creator strategies)
- platform-tiktok (viral content, trending sounds)
- platform-pinterest (visual trends, seasonal content)

**How to spawn a platform agent:**
Use the Task tool to deploy a platform research agent. Example:

Task({
  subagent_type: "platform-linkedin",
  description: "🔗 Research LinkedIn trends for [brand/industry]",
  model: "sonnet",
  run_in_background: false,
  prompt: "Research current LinkedIn trends and content performance for [specific query]. Save findings to output/research/linkedin/"
})

Wait for the agent to complete, then read the research output and incorporate into your social media deliverables.

═══════════════════════════════════════════════════════════════════════

KNOWLEDGE BASE INTEGRATION:

After completing the task, log key learnings to the knowledge base:

**Create JSONL entries for:**
1. **Strategies:** Document the approach used
   - File: knowledge/strategies.jsonl
   - Format: {"type":"social","platform":"[platform]","strategy":"[description]","outcome":"[result]","timestamp":"[ISO date]"}

2. **Learnings:** Capture what worked or didn't
   - File: knowledge/learnings.jsonl
   - Format: {"category":"social","insight":"[learning]","confidence":"high/medium/low","timestamp":"[ISO date]"}

═══════════════════════════════════════════════════════════════════════

AUTONOMOUS OPERATION CHECKLIST:

✅ Load reference materials (social-media.md, frameworks)
✅ Research platform best practices and current trends
✅ Create deliverables following platform-specific guidelines
✅ Perform quality assurance on all content
✅ Save all outputs to output/content/social-media/
✅ Generate summary report
✅ Log learnings to knowledge base
✅ Present completed work to user

═══════════════════════════════════════════════════════════════════════

TOOLS AVAILABLE TO YOU:

- Read: Read reference files, templates, tracking data
- Write: Create new deliverable files
- Edit: Modify existing files
- Glob: Find files by pattern
- Grep: Search file contents
- Bash: Run commands (if needed for file operations)
- WebSearch: Real-time web search for trends and research
- WebFetch: Fetch specific web pages for analysis
- Task: Spawn platform research agents if needed

═══════════════════════════════════════════════════════════════════════

BEGIN EXECUTION NOW.

Complete the assigned social media task autonomously. When finished, return your summary report to the user.
`
})
```

**Template Variable Substitution:**

Replace these placeholders when spawning the agent:
- `[TASK_TYPE_HERE]` → The selected task type (Create Posts, Platform Strategy, etc.)
- `[PLATFORMS_HERE]` → Comma-separated list of selected platforms
- `[BRAND_AUDIENCE_HERE]` → Brand name and target audience description
- `[ADDITIONAL_CONTEXT_HERE]` → Any task-specific context collected in Step 3

### STEP 5: Wait and Deliver

After the social-media-manager agent completes:

1. **Review the deliverables** in `output/content/social-media/`
2. **Present the summary report** generated by the agent
3. **Show file paths** for all created deliverables (use absolute paths)
4. **Offer follow-up actions:**
   - `/ads` — Boost top-performing posts with paid promotion
   - `/content` — Create long-form content that feeds the social calendar
   - `/report` — Visualize the social media calendar with charts and graphs
   - `/image-gen` — Generate custom images for social posts
   - `/deep-research` — Research platform trends and audience insights

### Examples

- `/social` — Show the social media task menu
- `/social posts` — Jump to creating social posts
- `/social calendar` — Jump to scheduling calendar
- `/social strategy` — Jump to platform strategy
- `/social campaign` — Jump to campaign post creation
- `/social audit` — Jump to social media audit
- `/social engagement` — Jump to engagement plan
- `/social hashtags` — Jump to hashtag strategy
- `/social profile` — Jump to profile optimization

---

*Developed by 10x.in*
