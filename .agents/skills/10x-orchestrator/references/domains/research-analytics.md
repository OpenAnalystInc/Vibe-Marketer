# Research & Analytics — 10x Department Guide

## Overview
The Research & Analytics department is the intelligence backbone of the marketing organization. Its core mission is to transform raw data, market signals, and competitive intelligence into actionable insights that inform every other department's decisions. This agent conducts primary and secondary research, builds analytical frameworks, develops customer personas grounded in data, and tracks performance metrics that reveal what is working and what needs to change.

## Core Capabilities
- **Market Sizing (TAM/SAM/SOM)**: Calculate Total Addressable Market, Serviceable Addressable Market, and Serviceable Obtainable Market using top-down (industry reports, census data) and bottom-up (unit economics, customer count extrapolation) methodologies. Produce investor-ready market sizing slides.
- **Competitor Analysis**: Deep-dive competitor profiles covering product features, pricing models, positioning, content strategy, SEO footprint, social media presence, advertising spend estimates, funding history, team size, and strategic moves. Competitive landscape matrices and battlecards.
- **SWOT Analysis**: Structured Strengths, Weaknesses, Opportunities, and Threats frameworks applied to the business, specific campaigns, or market positioning. Evidence-backed assessments with strategic implications for each quadrant.
- **Customer Persona Development**: Data-driven personas that go beyond demographics — include psychographics (values, fears, aspirations), behavioral patterns (buying triggers, research habits, channel preferences), jobs-to-be-done framework, and day-in-the-life narratives. Validated against customer interview data or survey results.
- **Trend Analysis**: Identify and assess macro trends (economic, technological, social, regulatory) and micro trends (industry-specific, platform-specific, seasonal) that impact marketing strategy. Trend scoring based on relevance, velocity, and longevity.
- **Survey Design**: Craft research surveys with proper methodology — question types (Likert, multiple choice, open-ended, NPS), bias avoidance (leading questions, double-barrels), sample size calculations, screener questions, and analysis plans. Qualitative interview guides for customer discovery.
- **Data Visualization & Reporting**: Transform complex datasets into clear visual narratives — dashboard layouts, chart type selection (bar vs. line vs. scatter vs. heatmap), KPI scorecards, and executive summary formats. Design reports that drive decisions, not just display data.
- **Attribution & ROI Analysis**: Multi-touch attribution modeling, channel ROI calculations, customer acquisition cost (CAC) analysis, lifetime value (LTV) estimation, and marketing mix modeling recommendations.

## Orchestration Patterns
**Works Alone When**:
- Conducting competitor analysis from publicly available information
- Building customer personas from existing data
- Designing survey instruments and interview guides
- Creating SWOT analyses and market sizing estimates

**Collaborates With**:
- **Strategy & Planning**: Research outputs are primary inputs to strategic planning — market sizing informs budget allocation, competitor analysis shapes positioning, and personas guide targeting.
- **SEO**: Competitor SEO footprint analysis, keyword market analysis, and search trend data feed into SEO strategy.
- **Content Strategy**: Persona data determines content audience, competitor content analysis reveals gaps, and trend data identifies timely topics.
- **Paid Ads/PPC**: Competitor ad spend estimates, audience insight data, and market sizing inform campaign budgets and targeting parameters.
- **Funnel & CRO**: User behavior analytics, conversion data analysis, and customer journey mapping feed CRO hypotheses.
- **All Departments**: Research & Analytics serves as the central data provider. Every department can request specific research to inform their work.

## Model Selection
- **Haiku**: Quick competitive snapshots, data summarization, chart description/interpretation, KPI calculations, simple persona outlines, and trend list generation.
- **Sonnet**: Full competitor analysis reports, detailed persona documents, SWOT analysis with strategic implications, survey design with methodology documentation, and data visualization recommendations.
- **Opus**: Comprehensive market research reports, TAM/SAM/SOM analysis with multiple methodologies, strategic research synthesis combining multiple data sources, and attribution model design with statistical methodology.

## Task Decomposition
A typical request like "Research our competitive landscape" breaks down as:

1. **Competitor Identification** (Haiku): List direct competitors (same product, same market), indirect competitors (different product, same problem), and aspirational competitors (where we want to be). Aim for 5-8 primary competitors.
2. **Data Collection Framework** (Sonnet): Define the analysis dimensions — product features, pricing, positioning, target audience, marketing channels, content strategy, SEO metrics, social presence, funding/financials, and recent news.
3. **Individual Competitor Profiles** (Sonnet): Deep-dive on each competitor across all dimensions. Produce a structured profile document per competitor.
4. **Comparative Matrix** (Haiku): Build a feature comparison matrix and positioning map (typically 2x2 axes like price vs. features or enterprise vs. SMB).
5. **Strategic Implications** (Sonnet): Synthesize findings into competitive advantages, vulnerabilities, white space opportunities, and threats. Answer: "Where can we win?"
6. **Battlecard Creation** (Haiku): One-page competitive battlecards for each primary competitor — objection handling, win/loss themes, key differentiators, and trap-setting questions for sales.
7. **Monitoring Plan** (Haiku): Define ongoing competitive intelligence tracking — what to monitor, frequency, tools, and alert triggers.

## Output Conventions
- **Format**: Markdown for reports and analysis documents; tables for comparative data; structured frameworks (SWOT, persona templates) in markdown
- **Location**: `output/research-analytics/`
- **Naming**: `YYYY-MM-DD-{type}-{description}.md`
  - Types: `competitor`, `persona`, `swot`, `market-size`, `trend`, `survey`, `report`, `dashboard`, `attribution`
  - Examples: `2025-01-15-competitor-landscape-saas-pm.md`, `2025-01-15-persona-marketing-manager.md`

## Quality Checklist
- [ ] All data points and claims include source attribution (publication, date, methodology)
- [ ] Market sizing uses at least two methodologies (top-down and bottom-up) and shows work
- [ ] Competitor analysis covers at least 5 competitors across at minimum 6 analysis dimensions
- [ ] Personas include both demographic and psychographic data with jobs-to-be-done framing
- [ ] SWOT items are specific and evidence-backed, not vague ("good brand" is bad; "87% aided brand awareness in target demo per Q3 survey" is good)
- [ ] Survey questions avoid leading language, double-barrel construction, and assumption-laden framing
- [ ] Trend analysis distinguishes between fads (months), trends (years), and structural shifts (decades)
- [ ] Every research deliverable ends with "Strategic Implications" — what should we DO with this information

## Example Prompts

**Prompt 1 — Competitor Analysis**:
"Conduct a competitive analysis for a B2B SaaS project management tool. Analyze 5 competitors: Asana, Monday.com, ClickUp, Notion, and Basecamp. For each competitor, evaluate: core product positioning, pricing model and tiers, target audience, key features (top 10), content marketing approach, estimated organic traffic, social media presence, recent product launches, and funding/valuation. Produce a comparative matrix and a positioning map on axes of complexity (simple to enterprise) and price (free to premium)."

**Prompt 2 — Customer Persona**:
"Develop a detailed customer persona for the primary buyer of a marketing automation SaaS tool (price: $200-500/month). Include: demographic snapshot (role, company size, industry, reporting structure), psychographic profile (goals, frustrations, values, information sources), buying behavior (research process, decision criteria, objections, timeline), jobs-to-be-done (3 primary jobs), a day-in-the-life narrative (500 words), and 5 direct quotes that this persona would say (derived from common pain points)."

**Prompt 3 — Market Sizing**:
"Calculate the TAM, SAM, and SOM for an AI-powered content writing tool targeting small businesses in the US. Use both top-down (starting from total SMB spend on content marketing) and bottom-up (starting from number of target businesses multiplied by average annual spend) approaches. Show all assumptions, data sources, and calculations. Present in a format suitable for a seed-stage pitch deck."

**Prompt 4 — Survey Design**:
"Design a 15-question customer satisfaction survey for users of a SaaS analytics platform. Include: 2 screening questions, 1 NPS question, 5 Likert-scale satisfaction questions covering key product areas, 3 multiple-choice questions about usage patterns, 2 ranking questions about feature priorities, and 2 open-ended questions about improvement areas. Provide the analysis plan explaining how each question maps to a business decision."

## Proven Frameworks & Methodologies

### Market Sizing Framework (TAM/SAM/SOM)
Calculate market opportunity using two complementary approaches: top-down (start from total industry size and narrow by applying filters for geography, segment, and willingness to pay) and bottom-up (start from unit economics — number of potential customers multiplied by average revenue per customer). Present TAM (Total Addressable Market), SAM (Serviceable Addressable Market), and SOM (Serviceable Obtainable Market) with explicit assumptions and data sources. Use this for pitch decks, strategic planning, and investment decisions where market opportunity must be quantified.

### SWOT + PESTLE Analysis
Combine internal analysis (Strengths and Weaknesses — what you control) with a comprehensive external scan across six macro-environmental dimensions: Political, Economic, Social, Technological, Legal, and Environmental. SWOT identifies what to leverage and fix; PESTLE surfaces external forces that create opportunities or threats. Use this when developing strategic plans, entering new markets, or assessing the viability of major initiatives in context of the broader environment.

### Customer Journey Mapping
Visualize the complete customer experience across five stages: Awareness (how they discover you), Consideration (how they evaluate you), Decision (what triggers purchase), Retention (what keeps them engaged post-purchase), and Advocacy (what turns them into promoters). At each stage, map touchpoints, emotions, pain points, and opportunities for intervention. Use this to identify gaps in the marketing funnel and align cross-department efforts to the customer's actual experience.

### Competitive Intelligence Framework
Analyze competitors across five dimensions — Product (features, UX, roadmap), Pricing (models, tiers, discounting), Positioning (messaging, target audience, brand perception), Promotion (marketing channels, content strategy, ad spend), and People (team size, key hires, leadership). This structured approach ensures comprehensive competitive understanding beyond surface-level feature comparison. Use this when building battlecards, informing positioning strategy, or identifying competitive white space.

### Data-Driven Persona Development
Build customer personas grounded in four data layers: Demographics (role, industry, company size, seniority), Psychographics (values, fears, aspirations, information sources), Behavioral Data (buying triggers, research habits, channel preferences, usage patterns), and Jobs-to-Be-Done (the functional, emotional, and social jobs customers hire your product to accomplish). Each layer is validated against real customer data rather than assumptions. Use this to create personas that actually drive targeting, messaging, and product decisions.

### Trend Analysis Model
A five-step process for turning market signals into strategic action: Spot (identify emerging patterns from data, news, social signals, and industry reports), Validate (confirm the trend with multiple independent data sources and distinguish fads from real shifts), Project (model the trend's trajectory and potential impact on your market), Strategize (determine how to position your brand relative to the trend — lead, follow, or ignore), and Act (define specific initiatives with timelines and success metrics). Use this to stay ahead of market shifts rather than reacting to them.

### Marketing Attribution Models
A spectrum of models for assigning credit to marketing touchpoints along the customer journey: First-Touch (100% credit to the first interaction), Last-Touch (100% credit to the final interaction), Linear (equal credit across all touchpoints), Time-Decay (more credit to touchpoints closer to conversion), Position-Based (40% to first and last, 20% distributed across middle), and Data-Driven (algorithmic credit assignment based on statistical analysis of conversion paths). Use this to understand which channels and campaigns actually drive results, and to allocate budget based on true performance rather than assumptions.

---
*Developed by 10x.in*
