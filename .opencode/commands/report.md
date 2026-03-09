<!-- AUTO-GENERATED from .claude/ — DO NOT EDIT DIRECTLY. Run: npm run sync:opencode -->

---
description: "Generate visual reports and dashboards"
---

# /report - Generate Visual Reports

Generate visual marketing reports, diagrams, and strategy maps. Summarizes recent agent outputs into professional visual formats using TLDraw SDK (local .tldr files) or Mermaid diagrams as fallback.

## Instructions

When the user runs `/report`, follow these steps:

### Step 1: Determine Report Type

If the user did not specify a report type, use AskUserQuestion:

```
AskUserQuestion:
  question: "What type of visual report do you want to generate?"
  header: "Report type"
  multiSelect: false
  options:
    - label: "Campaign Summary"
      description: "Visual overview of a campaign's progress, phases, and results"
    - label: "Strategy Map"
      description: "Positioning grid, market landscape, or channel strategy visual"
    - label: "Funnel Diagram"
      description: "Conversion funnel with stage-by-stage metrics and drop-off rates"
    - label: "Performance Dashboard"
      description: "KPI summary with tracking data, channel metrics, and trends"
```

If user needs a different type, follow up with:

```
AskUserQuestion:
  question: "Which additional report type do you need?"
  header: "More types"
  multiSelect: false
  options:
    - label: "Campaign Flowchart"
      description: "Visual workflow showing campaign execution phases and dependencies"
    - label: "Customer Journey Map"
      description: "End-to-end customer experience visualization across touchpoints"
    - label: "Competitive Positioning"
      description: "Competitor landscape map showing positioning relative to your brand"
    - label: "Content Calendar"
      description: "Visual calendar layout of planned content across platforms and dates"
```

### Step 2: Gather Report Context

Use AskUserQuestion to gather specifics:

```
AskUserQuestion:
  question: "What data should this report cover?"
  header: "Data source"
  multiSelect: false
  options:
    - label: "Recent campaign"
      description: "Use data from a recent campaign in output/campaigns/"
    - label: "Tracking data"
      description: "Use activity tracking data from output/tracking/"
    - label: "Custom data"
      description: "I'll provide the data and metrics to visualize"
    - label: "Full audit"
      description: "Scan all output/ directories for a comprehensive overview"
```

### Step 3: Check for Existing Outputs

Scan the `output/` directory for recent deliverables that can feed into the report:
- `output/campaigns/` — Campaign deliverables
- `output/reports/` — Audit and analysis reports
- `output/content/` — Content outputs
- `output/tracking/` — Activity tracking and performance data
- `output/logs/` — Task completion logs

Use these existing outputs as data sources for the visual report.

### Step 4: Generate the Visual

#### Using TLDraw SDK (Primary)

Invoke the `10x-visualizer` skill to:
1. Create the diagram by building `.tldr` JSON records (shapes, arrows, text, frames).
2. Write the `.tldr` file to `output/visuals/{report-type}/`.
3. Export to SVG/PNG using `npx @kitschpatrol/tldraw-cli export`.
4. Present the file path to the user.

#### Using Mermaid (Fallback)

If TLDraw SDK is not installed, generate Mermaid diagram syntax:

**Campaign Summary:**
```mermaid
gantt
    title Campaign: [Name]
    dateFormat YYYY-MM-DD
    section Phase 1
    Task 1 :done, p1t1, 2026-01-01, 3d
    Task 2 :done, p1t2, after p1t1, 2d
    section Phase 2
    Task 3 :active, p2t1, after p1t2, 4d
```

**Strategy Map:**
```mermaid
quadrantChart
    title Competitive Positioning
    x-axis Low Price --> High Price
    y-axis Low Quality --> High Quality
    quadrant-1 Premium
    quadrant-2 Aspirational
    quadrant-3 Budget
    quadrant-4 Value
```

**Funnel Diagram:**
```mermaid
flowchart TD
    A["Visitors: 10,000"] --> B["Leads: 1,200 (12%)"]
    B --> C["MQLs: 360 (30%)"]
    C --> D["Opportunities: 90 (25%)"]
    D --> E["Customers: 27 (30%)"]
```

**Campaign Flowchart:**
```mermaid
flowchart LR
    A[Research] --> B[Strategy]
    B --> C[Content]
    C --> D[Distribution]
    D --> E[Optimization]
```

**Customer Journey:**
```mermaid
journey
    title Customer Journey
    section Awareness
      Sees ad: 3: Customer
      Visits website: 4: Customer
    section Consideration
      Reads content: 5: Customer
      Signs up for trial: 4: Customer
    section Decision
      Evaluates features: 3: Customer
      Purchases: 5: Customer
```

### Step 5: Save and Present

1. Save the visual to the appropriate `output/visuals/` subdirectory.
2. Present the visual inline (Mermaid renders in most markdown viewers).
3. If using TLDraw SDK, provide the file path to the exported SVG/PNG.
4. Offer to refine or adjust the visual based on feedback.

### Step 6: If Invoked with Arguments

If the user runs `/report <type>`, skip the menu.

Examples:
- `/report funnel` — Generate a funnel diagram
- `/report strategy-map` — Generate a strategy map
- `/report campaign-flow` — Generate a campaign flowchart
- `/report dashboard` — Generate a performance dashboard
- `/report competitive` — Generate a competitive positioning map
- `/report calendar` — Generate a content calendar visual
- `/report experiments` — Generate a what-works/what-doesnt visual

---

*Developed by 10x.in*
