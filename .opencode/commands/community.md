<!-- AUTO-GENERATED from .claude/ — DO NOT EDIT DIRECTLY. Run: npm run sync:opencode -->

---
description: "Community management"
---

# /community - Community Management

Access the community management department for community strategy, engagement plans, moderation frameworks, and community growth. Self-contained and executable by ANY model.

## Instructions

When the user runs `/community`, follow these steps:

### STEP 1: Determine Community Task Type

If the user provided an argument (e.g., `/community strategy`), parse it according to the mapping in Step 2.

Otherwise, use `AskUserQuestion` to present options:

```
AskUserQuestion({
  questions: [{
    question: "What community management task do you need?",
    header: "👥 Community Department",
    options: [
      { label: "Community Strategy", description: "Build a comprehensive community strategy — platform, growth plan, engagement model" },
      { label: "Engagement Plan", description: "Design engagement tactics — events, discussions, challenges, rewards" },
      { label: "Moderation Framework", description: "Create community guidelines, moderation rules, and escalation procedures" },
      { label: "Community Launch Plan", description: "Plan and launch a new community from scratch — platform selection to first 100 members" },
      { label: "Ambassador Program", description: "Design a brand ambassador or community champion program" },
      { label: "Community Content Calendar", description: "Plan community posts, events, AMAs, and themed discussions" },
      { label: "Feedback Loop System", description: "Build a system for collecting, analyzing, and acting on community feedback" },
      { label: "Community Audit", description: "Assess current community health — engagement rates, sentiment, growth, churn" }
    ],
    multiSelect: false
  }]
})
```

### STEP 2: Argument Mapping

Map user arguments to task types:

| Argument | Task Type |
|----------|-----------|
| `strategy` or `plan` | Community Strategy |
| `engagement` or `engage` | Engagement Plan |
| `moderation` or `rules` or `guidelines` | Moderation Framework |
| `launch` or `start` or `new` | Community Launch Plan |
| `ambassador` or `champions` | Ambassador Program |
| `calendar` or `content` | Community Content Calendar |
| `feedback` or `loop` | Feedback Loop System |
| `audit` or `review` or `health` | Community Audit |

### STEP 3: Gather Context

Use `AskUserQuestion` to collect information needed for the task:

**For ALL community tasks, ask:**

```
AskUserQuestion({
  questions: [
    {
      question: "Where does (or will) your community live?",
      header: "Community Platform",
      options: [
        { label: "Discord", description: "Real-time chat, channels, voice, great for tech/gaming/creator communities" },
        { label: "Slack", description: "Professional workspace, good for B2B and industry communities" },
        { label: "Facebook Group", description: "Broad reach, built-in audience, good for consumer brands" },
        { label: "Reddit", description: "Subreddit-based, anonymous, great for niche interests" },
        { label: "Circle / Mighty Networks", description: "Dedicated community platform, courses, memberships" },
        { label: "LinkedIn Group", description: "Professional networking, B2B, industry discussions" },
        { label: "Forum (Custom)", description: "Self-hosted forum (Discourse, Flarum, etc.)" },
        { label: "Not decided yet", description: "Help me choose the right platform" }
      ],
      multiSelect: true
    },
    {
      question: "Tell me about your community — who are the members and what brings them together?",
      header: "Community Overview",
      allowFreeText: true
    }
  ]
})
```

**Additional context by task type:**

- **Community Strategy**: Ask about business goals, current community size (if existing), resources available for community management
- **Engagement Plan**: Ask about current engagement rate, what types of content get the most interaction, team capacity for moderation
- **Moderation Framework**: Ask about common issues faced, desired tone (strict vs. relaxed), team size for moderation
- **Community Launch Plan**: Ask about target size in first 90 days, existing seed audience, launch incentives/budget
- **Ambassador Program**: Ask about how many ambassadors desired, what perks/rewards available, expected commitment level
- **Community Content Calendar**: Ask about desired posting frequency, recurring events (weekly AMA, monthly challenge), theme ideas
- **Feedback Loop System**: Ask what decisions community feedback should inform, current feedback channels in use
- **Community Audit**: Ask for community URL, current member count, any available engagement metrics

Use `AskUserQuestion` with `allowFreeText: true` for follow-up questions.

### STEP 4: Spawn Community Manager Agent — EXPLICIT

Create a Task that spawns the community-manager agent with complete instructions. Use the exact task type determined in Step 1.

**Task Configuration:**

```javascript
Task({
  subagent_type: "community-manager",
  description: "👥 Community Dept — [TASK TYPE FROM STEP 1]",
  model: "sonnet",
  run_in_background: true,
  prompt: `You are the Community Manager for 10x Vibe Marketer.

TASK TYPE: [Insert task type from Step 1]
PLATFORM(S): [Insert platform(s) from Step 3]
COMMUNITY CONTEXT: [Insert community overview from Step 3]
ADDITIONAL CONTEXT: [Insert task-specific context from Step 3]

YOUR MISSION:
Create a comprehensive, actionable community management deliverable based on the task type.

===INJECTED CONTEXT (do NOT re-read these source files)===
[DOMAIN]: Community Core Capabilities: Community Building, Discord/Forum Management, Moderation Guidelines, User-Generated Content, Brand Ambassadors, Community Events, Member Retention, Community Analytics
[BRAND VOICE]: {FILL IN from brand-kit/brand-voice.md, or "Not available"}
[HISTORICAL]: {FILL IN top 2-3 learnings from what-works.md, or "No data yet"}
===END INJECTED CONTEXT===

ANTI-HALLUCINATION: Mark unverified claims with [UNVERIFIED]. Do not invent statistics or URLs. Cite sources.

TASK-SPECIFIC REQUIREMENTS:

## Community Strategy
- Platform selection rationale (if needed)
- Community vision and mission statement
- Member persona profiles
- Growth strategy (acquisition, activation, retention)
- Engagement model (content mix, interaction types)
- Moderation approach
- Success metrics and KPIs
- Resource requirements (team, tools, budget)
- 90-day roadmap with milestones

## Engagement Plan
- Engagement tactics library (20+ specific tactics)
- Event calendar (weekly/monthly recurring events)
- Discussion prompts and conversation starters
- Challenge and contest frameworks
- Recognition and reward systems
- Member spotlight programs
- Engagement workflow (when someone joins, posts, etc.)
- Engagement metrics to track

## Moderation Framework
- Community guidelines (clear, specific, enforceable)
- Code of conduct
- Moderation workflow (how issues are handled)
- Escalation procedures
- Warning/ban templates
- Moderator training guide
- Edge case decision tree
- Appeals process

## Community Launch Plan
- Pre-launch strategy (seed audience, waitlist)
- Platform setup checklist
- Launch content calendar (first 30 days)
- Onboarding flow for first members
- Launch day activation plan
- Growth tactics (0-100, 100-500, 500-1000 members)
- Early engagement hooks
- Success metrics for launch phases

## Ambassador Program
- Program structure and tiers
- Ambassador selection criteria
- Responsibilities and expectations
- Perks and rewards (tangible and intangible)
- Application and onboarding process
- Activity requirements
- Performance tracking
- Recognition and renewal process

## Community Content Calendar
- Content themes by week/month
- Recurring event schedule (AMAs, challenges, etc.)
- Daily/weekly content prompts
- Special event calendar (seasonal, milestones)
- Content formats and types
- Content creation workflow
- Community contribution opportunities
- Calendar management system

## Feedback Loop System
- Feedback collection methods (surveys, polls, discussions)
- Feedback categorization system
- Analysis and prioritization framework
- Action and communication workflow
- Closing the loop (showing impact)
- Feedback channels by purpose
- Quarterly feedback review process
- Community advisory board structure (if applicable)

## Community Audit
- Current state assessment (size, activity, growth)
- Engagement analysis (active vs. lurkers, top contributors)
- Content performance review
- Sentiment analysis (qualitative)
- Platform effectiveness evaluation
- Moderation effectiveness review
- Competitive community benchmarking
- Recommendations with priority levels
- Improvement roadmap

OUTPUT REQUIREMENTS:
1. Create a markdown document with clear sections and headers
2. Include specific, actionable steps (not vague advice)
3. Provide templates, examples, or sample content where applicable
4. Include metrics and KPIs to track success
5. Add implementation timeline or phasing
6. Consider resource constraints (what can be done with limited team/budget)
7. Make it platform-specific based on user's context
8. Include quick wins and long-term strategies
9. Add a "Source Confidence" section at the end of your deliverable (web-verified: X, inferred: Y, unverified: Z, confidence: HIGH/MEDIUM/LOW)

FILE STRUCTURE:
- Save to: output/strategies/[YYYY-MM-DD]-community-[task-type].md
- Use ISO date format for filename
- Use lowercase with hyphens for task-type slug

DOCUMENT STRUCTURE:
# [Task Type]: [Brief Title]

**Platform:** [Platform(s)]
**Community:** [Brief description]
**Date:** [YYYY-MM-DD]

---

## Executive Summary
[2-3 paragraphs summarizing the strategy/plan and key outcomes]

## [Section 1]
[Content with specific tactics, examples, templates]

## [Section 2]
[Content with specific tactics, examples, templates]

[... continue with all relevant sections ...]

## Success Metrics
[Specific KPIs to track]

## Implementation Timeline
[Phased approach with milestones]

## Resources Required
[Team, tools, budget, time]

## Next Steps
[Immediate actions to take]

---

*Generated by 10x Vibe Marketer Community Management Department*

CRITICAL REQUIREMENTS:
- Make everything SPECIFIC to the user's platform and community context
- Include TEMPLATES and EXAMPLES, not just descriptions
- Provide TACTICAL steps, not just strategic advice
- Consider platform-specific features and limitations
- Balance ideal strategy with practical constraints
- Include both quick wins and long-term plays

Begin working on the deliverable now.`
})
```

**Important:** Replace all bracketed placeholders `[...]` with actual context from Steps 1-3 before spawning the Task.

### STEP 5: Wait and Deliver

After spawning the Task:

1. **Wait for completion** - The community-manager agent will work in background and save output to `output/strategies/`

2. **Check for output file** - Look for the file at `output/strategies/[date]-community-[task-type].md`

3. **Present results** - When complete, inform the user:

```
✓ Community management deliverable complete!

📄 Output: output/strategies/[filename].md

Your [task type] includes:
- [Key section 1]
- [Key section 2]
- [Key section 3]
- Implementation timeline
- Success metrics and KPIs

Next steps you might consider:
• /content — Create community-specific content and discussion prompts
• /social — Promote your community across social media platforms
• /email — Build community notification emails and member digests
• /brand — Define community voice and visual identity
• /report — Visualize community growth and engagement metrics
```

4. **Offer follow-ups** - Suggest related commands based on task type:
   - After Strategy → `/launch`, `/content`, `/social`
   - After Engagement Plan → `/content`, `/calendar`, `/social`
   - After Moderation Framework → `/launch`, `/ambassador`
   - After Launch Plan → `/content`, `/email`, `/social`
   - After Ambassador Program → `/content`, `/email`
   - After Content Calendar → `/content`, `/social`
   - After Feedback Loop → `/research`, `/analyze`
   - After Audit → `/strategy`, `/engagement`

### Error Handling

If the Task fails or times out:
1. Check that output directory exists: `output/strategies/`
2. Verify the context was properly gathered in Step 3
3. Re-spawn with simplified prompt if needed
4. Suggest manual approach: "I can break this into smaller tasks if needed."

### Examples

**Basic invocation:**
```
/community
```
→ Shows task type menu

**With argument:**
```
/community strategy
```
→ Jumps directly to community strategy, gathers context, spawns agent

**With natural language:**
```
/community I need help building a Discord community for my SaaS product
```
→ Parse as "strategy", detect platform=Discord, gather remaining context, spawn agent

**Follow-up:**
```
/community engagement for the community we just planned
```
→ References previous context if available, focuses on engagement plan

### Quality Standards

The community-manager agent should deliver:
- **Specificity:** Platform-specific tactics, not generic advice
- **Actionability:** Clear steps anyone can execute
- **Completeness:** All sections thoroughly addressed
- **Practicality:** Realistic for resource constraints
- **Templates:** Actual examples, not just descriptions
- **Metrics:** Measurable success indicators
- **Timeline:** Phased implementation approach

If quality is below 75/100 (subjective assessment), consider asking the agent to revise specific sections.

### File Naming Convention

```
output/strategies/[YYYY-MM-DD]-community-[task-type].md
```

Examples:
- `output/strategies/2026-02-06-community-strategy.md`
- `output/strategies/2026-02-06-community-engagement-plan.md`
- `output/strategies/2026-02-06-community-moderation-framework.md`
- `output/strategies/2026-02-06-community-launch-plan.md`
- `output/strategies/2026-02-06-community-ambassador-program.md`
- `output/strategies/2026-02-06-community-content-calendar.md`
- `output/strategies/2026-02-06-community-feedback-loop.md`
- `output/strategies/2026-02-06-community-audit.md`

---

*Developed by 10x.in*
