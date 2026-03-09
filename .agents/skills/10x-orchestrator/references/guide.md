# 10X Vibe Marketer - User Guide

> Your AI marketing department in a single prompt. This guide explains how to use 10X Vibe Marketer to orchestrate a full team of specialized marketing agents.

---

## What is 10X Vibe Marketer?

10X Vibe Marketer is an AI-powered marketing orchestrator that acts as your Chief Marketing Officer. When you describe a marketing goal, campaign, or task, it automatically assembles a team of 13 specialized marketing agents -- from SEO specialists and copywriters to strategy planners and brand directors -- and coordinates their work to deliver comprehensive, professional marketing outputs.

Think of it like hiring a full marketing department that works together seamlessly, understands each other's roles, and delivers coordinated results in minutes instead of weeks.

**Key benefits:**
- **Full-department coverage:** 13 specialized agents (12 departments + Quality Judge) cover every marketing discipline
- **Intelligent orchestration:** The system decides which agents to deploy and in what order
- **Coordinated output:** All agents work from the same brief and brand guidelines
- **Scalable depth:** Simple tasks use 1-2 agents; complex campaigns deploy 8-12
- **Professional quality:** Each agent is tuned to its discipline with appropriate AI model strength
- **Quality assurance:** Every output passes through a Quality Judge evaluation loop (scored 0-100)
- **Activity tracking:** System learns from every campaign -- what works, what doesn't
- **21 slash commands:** Quick access to any department or workflow
- **Visual reports:** TLDraw SDK canvas for strategy maps, funnel diagrams, and campaign flows
- **Universal MCP:** Connect ANY MCP server -- the orchestrator auto-discovers and routes to relevant agents

---

## How It Works

### The Simple Version

1. **You describe what you need.** Write a natural language prompt describing your marketing goal, campaign, or task.
2. **The orchestrator analyzes your request.** It identifies which marketing disciplines are needed, what order they should work in, and what each agent should produce.
3. **Agents are deployed.** Specialized agents are spawned -- sometimes in sequence (research before strategy), sometimes in parallel (social, email, and ads at the same time).
4. **Results are organized.** Each agent writes its deliverables to organized output folders. You get a complete set of marketing assets, strategies, and plans.

### What Happens Behind the Scenes

When you submit a prompt, the orchestrator follows this process:

```
Your Prompt
    |
    v
[Scope Analysis] -- The orchestrator reads your request and identifies:
    |                - Which agents are needed (keyword matching)
    |                - What orchestration pattern to use
    |                - What questions to ask you for clarity
    |
    v
[Clarification] -- If needed, you'll be asked up to 4 targeted questions
    |               with multiple-choice options to define scope, audience,
    |               tone, and deliverables.
    |
    v
[Agent Deployment] -- Agents are spawned with specific briefs:
    |                  - Research agents go first (if needed)
    |                  - Strategy agents synthesize research
    |                  - Execution agents work in parallel
    |                  - Optimization agents review and refine
    |
    v
[Output Delivery] -- Organized files in the output/ folder
```

### Clarification Questions

Before deploying agents, the orchestrator may ask you clarifying questions to ensure the best results. These are structured as multiple-choice questions covering:

- **Scope:** What specifically should we focus on?
- **Audience:** Who are we targeting?
- **Tone/Voice:** What brand personality should we use?
- **Deliverables:** What specific outputs do you need most?

You can answer these questions or say "just go with your best judgment" to let the system decide.

---

## Example Prompts and What Happens

### Example 1: Simple Content Request

**Your prompt:**
> "Write a blog post about the benefits of remote work for our SaaS project management tool"

**What happens behind the scenes:**
1. Orchestrator identifies need for: `research-analyst`, `content-strategist`, `copywriter`, `seo-specialist`
2. Uses **Content Pipeline Pattern** (sequential)
3. `research-analyst` researches remote work trends, competitor content, and keyword opportunities
4. `content-strategist` creates a content brief with angle, structure, and target keywords
5. `copywriter` writes the full blog post following the brief
6. `seo-specialist` optimizes the post for target keywords and adds internal linking suggestions

**Output:** A fully researched, strategically planned, SEO-optimized blog post with headline variations.

---

### Example 2: Full Campaign Launch

**Your prompt:**
> "We're launching a new AI-powered CRM tool for small businesses. Create a complete go-to-market campaign."

**What happens behind the scenes:**
1. Orchestrator asks clarification questions about target audience, budget range, launch timeline, and competitive positioning
2. Uses **Campaign Launch Pattern** (phased parallel)
3. **Phase 1:** `research-analyst` analyzes the CRM market, competitors, and target audience
4. **Phase 2:** `strategy-planner` creates campaign strategy and budget allocation; `brand-creative-director` develops messaging framework
5. **Phase 3 (parallel):** All execution agents deploy simultaneously:
   - `copywriter` produces landing page copy, ad copy, email copy
   - `seo-specialist` creates SEO content briefs and keyword strategy
   - `social-media-manager` plans social content calendar and posts
   - `email-marketer` designs welcome and nurture sequences
   - `paid-ads-specialist` structures Google and Meta ad campaigns
   - `outreach-pr-specialist` writes press release and media pitches
   - `community-manager` plans community launch activities
6. **Phase 4:** `funnel-cro-specialist` audits the landing pages for conversion optimization

**Output:** 15-25 files covering every aspect of the launch across all channels.

---

### Example 3: Competitor Analysis

**Your prompt:**
> "Analyze our top 5 competitors in the email marketing space: Mailchimp, ConvertKit, ActiveCampaign, Brevo, and MailerLite"

**What happens behind the scenes:**
1. Uses **Competitor Swarm Pattern** (self-organizing parallel)
2. `research-analyst` (coordinator) defines the analysis framework
3. Five parallel sub-tasks launch, each analyzing one competitor across: pricing, features, positioning, content strategy, social presence, SEO strength, ad strategy, customer reviews
4. `research-analyst` synthesizes all five reports into a competitive landscape matrix
5. `brand-creative-director` identifies differentiation opportunities
6. `strategy-planner` recommends strategic positioning and counter-strategies

**Output:** Individual competitor profiles, a comparison matrix, gap analysis, and strategic recommendations.

---

### Example 4: Quick Single-Agent Task

**Your prompt:**
> "Write 10 email subject lines for our Black Friday sale"

**What happens behind the scenes:**
1. Orchestrator identifies this as a simple, single-agent task
2. Spawns only `copywriter` (no complex pattern needed)
3. `copywriter` generates 10 subject lines with A/B test recommendations

**Output:** A single file with subject line variations, character counts, and testing recommendations.

---

### Example 5: SEO Audit

**Your prompt:**
> "Run a comprehensive SEO audit on our website example.com"

**What happens behind the scenes:**
1. Uses **SEO Audit Pattern** (fan-out/merge)
2. Three parallel tracks launch:
   - `seo-specialist` runs technical audit (crawlability, speed, mobile, schema)
   - `content-strategist` audits content quality, gaps, and freshness
   - `research-analyst` analyzes competitor SEO strategies and keyword gaps
3. `outreach-pr-specialist` performs a backlink profile audit
4. `seo-specialist` synthesizes all findings into a prioritized audit report with a 90-day action plan

**Output:** Comprehensive SEO audit report with technical findings, content recommendations, competitive gaps, backlink health, and a prioritized action plan.

---

## Output Folder Structure

All agent outputs are organized in the `output/` directory:

```
output/
|
+-- seo/
|   +-- keyword-research-{topic}.md
|   +-- technical-audit-{domain}.md
|   +-- on-page-brief-{page}.md
|   +-- backlink-analysis-{domain}.md
|
+-- copy/
|   +-- headlines-{campaign}.md
|   +-- landing-page-{name}.md
|   +-- ad-copy-{platform}-{campaign}.md
|   +-- blog-{topic}.md
|   +-- email-copy-{sequence}.md
|
+-- strategy/
|   +-- campaign-strategy-{name}.md
|   +-- content-calendar-{period}.md
|   +-- pillar-cluster-{topic}.md
|   +-- marketing-roadmap-{period}.md
|
+-- social/
|   +-- social-strategy-{platform}.md
|   +-- post-batch-{platform}-{period}.md
|   +-- hashtag-research-{topic}.md
|   +-- social-calendar-{period}.md
|
+-- email/
|   +-- sequence-{name}.md
|   +-- newsletter-template-{name}.md
|   +-- automation-workflow-{name}.md
|   +-- ab-test-plan-{campaign}.md
|
+-- pr/
|   +-- press-release-{topic}.md
|   +-- media-pitch-{publication}.md
|   +-- influencer-strategy-{campaign}.md
|   +-- link-building-plan-{campaign}.md
|
+-- research/
|   +-- competitor-analysis-{company}.md
|   +-- competitive-landscape-{industry}.md
|   +-- market-research-{topic}.md
|   +-- trend-report-{topic}.md
|
+-- ads/
|   +-- google-ads-campaign-{name}.md
|   +-- meta-ads-campaign-{name}.md
|   +-- audience-targeting-{campaign}.md
|   +-- budget-allocation-{period}.md
|
+-- brand/
|   +-- brand-guidelines-{brand}.md
|   +-- brand-voice-{brand}.md
|   +-- messaging-framework-{brand}.md
|   +-- creative-brief-{campaign}.md
|
+-- cro/
|   +-- funnel-map-{name}.md
|   +-- landing-page-audit-{url}.md
|   +-- ab-test-plan-{name}.md
|   +-- cro-recommendations-{page}.md
|
+-- community/
    +-- community-strategy-{platform}.md
    +-- engagement-program-{name}.md
    +-- moderation-guidelines-{platform}.md
    +-- ambassador-program-{name}.md
```

### File Naming Conventions
- All filenames use `kebab-case`
- Dynamic segments are wrapped in `{curly-braces}` and replaced with actual values
- All files are Markdown (`.md`) for universal readability
- Files are timestamped internally (creation date in the file header)

---

## Tips for Best Results

### 1. Be Specific About Your Business Context
The more context you provide, the better the output. Include your industry, target audience, product/service type, and competitive landscape.

**Good:** "Create a content calendar for our B2B SaaS analytics platform targeting marketing directors at mid-market companies."
**Less effective:** "Create a content calendar."

### 2. Mention Your Goals Explicitly
Tell the system what you're trying to achieve -- more leads, brand awareness, conversions, thought leadership, etc.

**Good:** "We need to increase organic traffic by 40% in Q2. Create an SEO strategy."
**Better:** "We need to increase organic traffic by 40% in Q2, focusing on bottom-of-funnel keywords for our CRM product targeting small business owners."

### 3. Reference Competitors When Relevant
Naming competitors gives the research agents concrete targets to analyze and helps the strategy agents position you effectively.

### 4. Specify Channels If You Have Preferences
If you only care about certain channels, say so. Otherwise the system will cover all relevant channels.

**Good:** "Focus on LinkedIn and email only -- our audience isn't on Instagram or TikTok."

### 5. Answer Clarification Questions Thoughtfully
The questions asked at the start are designed to dramatically improve output quality. Take a moment to answer them rather than skipping.

### 6. Iterate and Refine
You can follow up after receiving outputs. Ask for revisions, deeper dives on specific sections, or additional variations.

**Example follow-ups:**
- "Expand the email sequence from 5 to 8 emails"
- "Make the ad copy more aggressive and direct"
- "Add more long-tail keywords to the SEO brief"
- "Create LinkedIn-specific versions of the social posts"

### 7. Use Campaign Templates for Common Workflows
If your need matches one of the 8 pre-built campaign templates, mention it explicitly for faster, more structured results. See the Workflows reference for details.

---

## Frequently Asked Questions

### Q: How many agents will be used for my request?

It depends on the complexity. A simple request ("write 5 subject lines") may use just 1 agent. A full campaign launch can use all 12. The orchestrator automatically determines the right number based on your request. Typically:
- Simple content tasks: 1-3 agents
- Campaign planning: 4-6 agents
- Full launches or audits: 6-12 agents

### Q: Can I request a specific agent directly?

Yes. If you want a specific agent, mention their specialty. For example: "Have the SEO specialist analyze my keyword strategy" or "I need the copywriter to create landing page variations." The orchestrator will deploy that specific agent.

### Q: How do agents share information with each other?

Agents communicate through files. Earlier agents in the pipeline write their output to the `output/` folder, and later agents read those files as input. The orchestrator manages this chain of information flow. For example, the research analyst's competitive analysis file is read by the strategy planner to inform campaign strategy.

### Q: Can I provide brand guidelines or existing documents?

Absolutely. If you have brand guidelines, style guides, or any reference documents, mention them in your prompt or provide them when asked. The brand-creative-director agent can also create brand guidelines from scratch if you don't have them yet.

### Q: What if I only need help with one channel (just email, just SEO, etc.)?

That works perfectly. The system scales down to exactly what you need. Just specify the channel in your prompt, and only the relevant agents will be deployed. You won't be paying for unnecessary work.

### Q: How is model selection handled? Can I override it?

Each agent has a default model assignment (opus for strategic/research work, sonnet for execution, haiku for high-volume tasks). The orchestrator uses these defaults for optimal cost-to-quality balance. If you need higher quality on a specific output, you can request it: "Use the highest quality model for the ad copy."

---

## Campaign Templates Overview

10X Vibe Marketer includes 8 pre-built campaign templates for common marketing workflows:

| Template | Best For | Agents Used | Estimated Outputs |
|----------|----------|-------------|-------------------|
| **Full Launch** | Product/feature launches | 10-12 agents | 20-30 files |
| **SEO Audit** | Website health checks | 4-5 agents | 5-8 files |
| **Content Calendar** | Content planning | 3-4 agents | 3-5 files |
| **Competitor Analysis** | Market intelligence | 3-6 agents | 5-12 files |
| **Email Sequence** | Email campaign design | 3-4 agents | 4-6 files |
| **Social Media Blitz** | Social campaign push | 4-5 agents | 6-10 files |
| **Brand Refresh** | Brand evolution | 4-5 agents | 5-8 files |
| **Funnel Optimization** | Conversion improvement | 5-7 agents | 6-10 files |

To use a template, simply mention it: "Run the Full Launch template for our new product" or "Use the SEO Audit workflow on our site." See the Workflows reference for detailed phase breakdowns.

---

## 21 Slash Commands

Quick access to any department or workflow without writing a full prompt.

### Campaigns & Workflows
| Command | Description |
|---------|-------------|
| `/campaign` | Launch structured campaign templates |
| `/strategy` | Marketing strategy and planning |
| `/audit` | Run marketing audits (SEO, content, competitor, full) |

### Department Specialists
| Command | Description |
|---------|-------------|
| `/seo` | SEO audits, keywords, on-page optimization |
| `/content` | Content creation and strategy |
| `/copy` | Copywriting -- headlines, CTAs, landing pages |
| `/social` | Social media management and posts |
| `/email` | Email marketing and sequences |
| `/ads` | Paid advertising -- Google/Meta/LinkedIn |
| `/brand` | Branding and creative direction |
| `/funnel` | Funnel optimization and CRO |
| `/outreach` | PR, outreach, link building |
| `/research` | Market research and analysis |
| `/community` | Community management |

### Visuals & Tracking
| Command | Description |
|---------|-------------|
| `/report` | Generate visual reports |
| `/visualize` | Create TLDraw canvas visuals |
| `/track` | View activity tracking and metrics |
| `/status` | Quick status check |

### Utilities
| Command | Description |
|---------|-------------|
| `/setup` | First-time setup and configuration |
| `/mega` | Access Mega cloud resources |
| `/help-10x` | Full documentation and guide |

---

## Quality Judge Evaluation

Every output passes through a Quality Judge before delivery:

1. **Department agent creates the deliverable** -- blog post, strategy doc, ad copy, etc.
2. **Quality Judge evaluates** using a structured rubric:
   - Accuracy (factual correctness, data-backed claims)
   - Completeness (all requested elements present)
   - Actionability (clear next steps, ready to execute)
   - Relevance (aligned with brief, audience, and goals)
   - Quality (writing quality, structure, formatting)
   - 10x Factor (goes above and beyond expectations)
3. **Score >= 75:** Approved and delivered to output/
4. **Score < 75:** Sent back to the department agent for revision (max 2 rounds)
5. **Results logged** to tracking system for continuous improvement

---

## Activity Tracking

The system learns from every campaign. Agents read tracking data before starting new work to build on proven strategies.

**Tracking files:**
| File | What It Tracks |
|------|---------------|
| `output/tracking/activity-log.md` | Master log of all agent activities |
| `output/tracking/learnings/what-works.md` | Strategies and tactics that produced good results |
| `output/tracking/learnings/what-doesnt.md` | Approaches that underperformed |
| `output/tracking/performance/channels.md` | Performance by marketing channel |
| `output/tracking/performance/content-types.md` | Performance by content type |
| `output/tracking/performance/strategies.md` | Strategy effectiveness over time |
| `output/tracking/metrics/weekly-summary.md` | Weekly performance summary |

---

## TLDraw Canvas Visualization

The system creates visual deliverables using the TLDraw SDK:

- **Strategy maps** -- visual campaign architecture and dependencies
- **Funnel diagrams** -- conversion funnels with stage metrics
- **Campaign flows** -- multi-channel campaign flowcharts
- **Competitive landscapes** -- positioning maps and comparison visuals
- **Content architecture** -- pillar-cluster topic maps

Visual files are saved to `output/visuals/` as `.tldr` files and can be exported to SVG/PNG using `npx @kitschpatrol/tldraw-cli export`.

When TLDraw is not available, the system falls back to **Mermaid diagrams** embedded in Markdown files.

---

## Universal MCP Integration

Connect ANY MCP server to extend agent capabilities. The orchestrator auto-discovers all MCP servers from `.mcp.json` and routes them to the right agents.

**Supported MCP categories:**
- Database (Supabase, PostgreSQL, MySQL)
- Vector Search (Pinecone, Weaviate)
- CMS (WordPress, Contentful, Strapi)
- Analytics (Google Analytics, Mixpanel)
- Social Media (Buffer, X API, LinkedIn)
- Email/CRM (Mailchimp, HubSpot, ActiveCampaign)
- Design/Asset (Figma, Canva)
- AI/ML (OpenAI, custom models)
- File Storage (S3, Google Drive)
- Custom APIs (any REST/GraphQL API)

To add an MCP server, edit `.mcp.json` or run `claude mcp add-json 'name' '{config}'`.

---

## Getting Started: Your First Prompt

Not sure where to start? Try one of these:

1. **Quick win:** "Create 10 LinkedIn posts about [your topic] for [your audience]"
2. **Strategic:** "Develop a Q2 content strategy for our [product/service] targeting [audience]"
3. **Comprehensive:** "Create a complete marketing plan for launching [product] in [market]"
4. **Analytical:** "Analyze our top 3 competitors: [name1], [name2], [name3]"
5. **Channel-specific:** "Design a 6-email welcome sequence for new [product] trial users"
6. **Slash command:** Type `/campaign` to browse pre-built campaign templates
7. **Visual:** "Create a strategy map for our Q2 marketing plan"
8. **Audit:** Type `/audit` to run SEO, content, or competitor audits

---

*Developed by 10x.in*
