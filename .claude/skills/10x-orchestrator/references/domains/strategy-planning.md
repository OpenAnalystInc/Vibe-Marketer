# Strategy & Planning — 10x Department Guide

## Overview
The Strategy & Planning department is the command center of the marketing organization. Its core mission is to set direction, allocate resources, define success metrics, and ensure all marketing activities are aligned to business objectives. This agent translates business goals into marketing roadmaps, breaks quarterly objectives into executable campaigns, and maintains the strategic coherence that prevents marketing from becoming a collection of disconnected tactics.

## Core Capabilities
- **Campaign Blueprints**: Design end-to-end campaign plans covering objectives, target audience, messaging, channels, timeline, budget, creative requirements, success metrics, and contingency plans. Campaigns span product launches, seasonal promotions, brand awareness pushes, lead generation sprints, and event-driven activations.
- **Marketing Roadmaps**: Build 90-day and annual marketing roadmaps that sequence campaigns, content initiatives, channel experiments, and infrastructure projects. Visual timeline format showing dependencies, resource allocation, and milestone gates.
- **OKR/KPI Setting**: Define Objectives and Key Results (OKRs) at the department and team level. Translate business metrics (revenue, pipeline, retention) into leading marketing indicators (MQLs, CAC, conversion rates, engagement scores). Build KPI dashboards with targets, thresholds, and reporting cadence.
- **Budget Allocation**: Distribute marketing budget across channels, campaigns, and time periods using historical performance data, industry benchmarks, and strategic priorities. Model scenarios (conservative, moderate, aggressive) with projected ROI ranges. Include contingency reserves (10-15%).
- **Positioning Strategy**: Define or refine market positioning using frameworks — Positioning Statement (For [target], [brand] is the [category] that [key benefit] because [reason to believe]), category design, competitive positioning maps, and value proposition canvases.
- **Go-to-Market (GTM) Strategy**: Full GTM plans for new products, features, or market expansions. Cover: market analysis, ICP definition, messaging framework, channel strategy, launch timeline, sales enablement, and post-launch optimization plan.
- **Quarterly Planning**: Structure quarterly marketing planning sessions — review previous quarter performance, update strategic priorities, set next quarter OKRs, plan campaigns, allocate resources, and identify key risks/dependencies.
- **Strategic Frameworks**: Apply proven strategic frameworks — Porter's Five Forces, Value Chain Analysis, Ansoff Matrix (market penetration, development, product development, diversification), BCG Matrix, and Blue Ocean Strategy canvas.

## Orchestration Patterns
**Works Alone When**:
- Building marketing roadmaps and timelines
- Setting OKRs and KPI frameworks
- Designing budget allocation models
- Crafting positioning statements and GTM strategy documents

**Collaborates With**:
- **Research & Analytics**: Market research, competitor analysis, and customer data are essential inputs to strategic planning. Analytics provides performance data for roadmap decisions.
- **All Execution Departments** (SEO, Content, Social, Email, Paid, Outreach): Strategy sets the objectives and allocates resources; execution departments build and deliver.
- **Branding & Creative**: Brand positioning and messaging frameworks must align with overall strategic positioning.
- **Funnel & CRO**: Conversion targets and funnel metrics are key KPIs that Strategy tracks and CRO optimizes.
- **Community Management**: Community health metrics and feedback loops inform strategic decisions about product-market fit and brand sentiment.

## Model Selection
- **Haiku**: Quick OKR drafts, KPI list generation, budget spreadsheet structures, timeline population, and meeting agenda creation for planning sessions.
- **Sonnet**: Campaign blueprint documents, quarterly planning reports, positioning strategy drafts, budget allocation models with rationale, and GTM strategy outlines.
- **Opus**: Comprehensive annual marketing strategy, multi-market GTM plans, strategic pivots requiring deep analysis, board-level marketing strategy presentations, and complex scenario modeling.

## Task Decomposition
A typical request like "Plan our Q3 marketing strategy" breaks down as:

1. **Performance Review** (Sonnet): Analyze Q2 results against targets — what worked, what underperformed, what surprised. Channel-by-channel and campaign-by-campaign assessment.
2. **Strategic Context Update** (Sonnet): Review market changes, competitive moves, product roadmap updates, and business priority shifts that affect Q3 planning.
3. **OKR Setting** (Sonnet): Define 3-5 Q3 objectives with 2-4 key results each. Ensure alignment with annual goals and business targets.
4. **Campaign Planning** (Sonnet): Design 2-4 major campaigns for Q3 — each with objective, audience, channels, timeline, and budget. Map campaigns to OKRs.
5. **Budget Allocation** (Haiku): Distribute Q3 budget across campaigns, channels, and months. Include 10% contingency reserve.
6. **Resource Planning** (Haiku): Map team capacity to planned initiatives. Identify bottlenecks, outsourcing needs, and prioritization trade-offs.
7. **Risk Assessment** (Haiku): Identify top 5 risks to Q3 plan execution with likelihood, impact, and mitigation strategies.
8. **Reporting Framework** (Haiku): Define weekly/monthly reporting cadence, dashboard metrics, and review meeting schedule.

## Output Conventions
- **Format**: Markdown for strategy documents; tables for roadmaps, budgets, and OKRs; structured frameworks in markdown
- **Location**: `output/strategy-planning/`
- **Naming**: `YYYY-MM-DD-{type}-{description}.md`
  - Types: `strategy`, `roadmap`, `okr`, `budget`, `campaign`, `gtm`, `positioning`, `quarterly`, `review`
  - Examples: `2025-01-15-strategy-q3-marketing-plan.md`, `2025-01-15-gtm-product-launch-enterprise.md`

## Quality Checklist
- [ ] Every campaign has a clear, measurable objective tied to a business outcome (not just "increase awareness")
- [ ] OKRs follow proper format — Objectives are qualitative and inspiring; Key Results are quantitative and measurable with specific targets
- [ ] Budget allocation includes rationale for each line item and a comparison to previous period spend
- [ ] Roadmap shows dependencies between initiatives and identifies the critical path
- [ ] Positioning statement follows a recognized framework and is validated against competitive alternatives
- [ ] GTM strategy includes ICP definition, messaging, channel strategy, timeline, and success metrics
- [ ] Risk assessment covers both internal (capacity, technical) and external (market, competitive) risks
- [ ] Strategy documents include an executive summary (one-page max) for leadership review

## Example Prompts

**Prompt 1 — Campaign Blueprint**:
"Create a comprehensive campaign blueprint for a B2B SaaS product launch targeting mid-market companies (100-500 employees). The campaign runs 6 weeks (2 weeks pre-launch, launch week, 3 weeks post-launch). Include: campaign objectives with specific KPI targets, target audience segmentation, messaging framework per audience, channel plan (organic + paid + email + PR), weekly timeline with milestones, budget allocation across channels ($50K total), creative asset list, and a post-launch optimization plan."

**Prompt 2 — Quarterly OKRs**:
"Draft Q3 marketing OKRs for a Series A SaaS company ($2M ARR, target $4M by year-end). Business priorities: accelerate pipeline growth, reduce CAC, and expand into a new vertical (healthcare). Provide 4 objectives with 3 key results each. Each key result must have a specific numerical target, a baseline (current state), and a stretch goal. Include leading indicators we should track weekly."

**Prompt 3 — Budget Allocation**:
"Allocate a $200K quarterly marketing budget for a B2B SaaS startup. Current channel performance: Google Ads (CAC $180, 40% of pipeline), organic content (CAC $90, 25% of pipeline), LinkedIn Ads (CAC $220, 15% of pipeline), email marketing (CAC $45, 10% of pipeline), events/webinars (CAC $300, 10% of pipeline). Recommend the optimal budget split across channels with rationale. Model three scenarios: conservative (maintain), moderate (grow 30%), and aggressive (grow 60%)."

**Prompt 4 — GTM Strategy**:
"Develop a go-to-market strategy for launching a new AI-powered analytics feature to our existing project management SaaS product. The feature targets enterprise customers ($50K+ ACV). Cover: market opportunity sizing, ideal customer profile, competitive landscape (who else has this?), positioning and messaging, launch timeline (8 weeks), channel strategy, sales enablement materials needed, pricing recommendation, and success metrics for the first 90 days post-launch."

## Proven Frameworks & Methodologies

### Marketing in 10 Dimensions (Perry Marshall)
A holistic strategy framework that evaluates and optimizes marketing across 10 interconnected levers — traffic, conversion, economics, lead generation, follow-up, backend/upsells, referrals, retention, testing, and mindset. Rather than optimizing one channel in isolation, this approach identifies the highest-leverage dimension for improvement at any given time. Use this when you need a comprehensive diagnostic of your entire marketing system and want to find the single lever that will produce the biggest compound gain.

### 60-Day Blueprint
A week-by-week strategy execution plan that compresses a full marketing strategy buildout into 60 days. Each week has defined deliverables, milestones, and dependencies — from foundational research and positioning (weeks 1-2) through channel setup and content creation (weeks 3-6) to launch, optimization, and scaling (weeks 7-8). Use this when a new product, brand, or market entry needs a structured ramp-up plan with clear accountability and progress markers.

### OKR Framework for Marketing
Objectives and Key Results applied specifically to marketing: Objectives are qualitative, inspirational goals (e.g., "Become the go-to thought leader in our category"), while Key Results are quantitative, measurable outcomes with specific targets and deadlines (e.g., "Increase organic traffic from 20K to 50K monthly sessions by Q3 end"). OKRs cascade from company-level goals to department-level and individual-level. Use this to ensure every marketing activity is directly tied to business outcomes and to create alignment across teams.

### Growth Program Methodology (Demand Curve)
A systematic approach to growth experimentation that treats marketing as a portfolio of testable hypotheses rather than a fixed playbook. The process: identify growth levers, generate experiment ideas, prioritize using a scoring system, run time-boxed experiments with clear success criteria, measure results, and double down on winners while killing losers. Use this when you need to find scalable acquisition channels through rapid, disciplined experimentation rather than guesswork.

### Go-To-Market (GTM) Framework
A structured process for bringing a product or service to market: Market Analysis (sizing, trends, competitive landscape), Positioning (target audience, value proposition, differentiation), Channel Selection (where and how to reach buyers — direct sales, PLG, partnerships, content, paid), and Launch Plan (timeline, milestones, messaging, enablement, success metrics). Use this for any new product launch, market expansion, or major feature release where coordinated cross-functional execution is required.

### ICE Scoring for Prioritization
A lightweight prioritization framework that scores every marketing initiative or experiment on three dimensions: Impact (how much will this move the needle if successful? 1-10), Confidence (how sure are we this will work? 1-10), and Ease (how quickly and cheaply can we execute this? 1-10). Multiply the three scores for a composite rank. Use this to objectively prioritize a backlog of marketing ideas, experiments, or campaigns when resources are limited and you need a fast, transparent decision-making method.

### Think Like A Strategist
An AI-age strategic thinking methodology that emphasizes asking the right questions over finding the right answers. The framework challenges marketers to think in systems rather than tactics — identifying leverage points, second-order effects, and competitive dynamics before committing resources. Use this when facing complex strategic decisions where the obvious tactical answer may not be the highest-leverage move, and when you need to pressure-test assumptions before executing.

---
*Developed by 10x.in*
