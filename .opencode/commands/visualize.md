<!-- AUTO-GENERATED from .claude/ — DO NOT EDIT DIRECTLY. Run: npm run sync:opencode -->

---
description: "Create TLDraw canvas visuals"
---

# /visualize - Create Visual Canvas

Create visual strategy maps, flowcharts, org charts, customer journey maps, and diagrams using TLDraw SDK canvas or Mermaid fallback. An expanded visualization-focused companion to `/report`.

## Instructions

When the user runs `/visualize`, follow these steps:

### Step 1: Determine Visualization Type

If the user provided an argument (e.g., `/visualize funnel`), skip to Step 2 with that selection.

Otherwise, use `AskUserQuestion` to present options:

```
AskUserQuestion({
  questions: [{
    question: "What type of visual do you want to create?",
    header: "Visual Canvas",
    options: [
      { label: "Strategy Map", description: "Visual map of your marketing strategy — channels, tactics, and connections" },
      { label: "Funnel Diagram", description: "Conversion funnel with stages, metrics, and drop-off points" },
      { label: "Customer Journey Map", description: "End-to-end customer experience across touchpoints and emotions" },
      { label: "Campaign Flowchart", description: "Visual workflow of campaign execution — phases, tasks, dependencies" },
      { label: "Org Chart", description: "Marketing team or agent department structure visualization" },
      { label: "Competitive Landscape", description: "Positioning map showing you vs. competitors on key dimensions" },
      { label: "Content Map", description: "Visual content ecosystem — pillar pages, clusters, and internal linking" },
      { label: "Channel Mix Diagram", description: "Visual breakdown of marketing channels with budget and performance" },
      { label: "Mind Map", description: "Brainstorm and organize ideas visually around a central theme" },
      { label: "Custom Diagram", description: "Describe any custom diagram and we'll create it" }
    ],
    multiSelect: false
  }]
})
```

### Step 2: Argument Mapping

| Argument | Visualization Type |
|----------|--------------------|
| `strategy` or `strategy-map` | Strategy Map |
| `funnel` or `conversion` | Funnel Diagram |
| `journey` or `customer-journey` | Customer Journey Map |
| `flowchart` or `flow` or `campaign` | Campaign Flowchart |
| `org` or `org-chart` or `team` | Org Chart |
| `competitive` or `landscape` or `positioning` | Competitive Landscape |
| `content-map` or `cluster` or `topic` | Content Map |
| `channels` or `channel-mix` | Channel Mix Diagram |
| `mindmap` or `brainstorm` | Mind Map |
| `custom` | Custom Diagram |

### Step 3: Check for TLDraw Availability

Check if TLDraw SDK is installed locally:

1. **If TLDraw SDK is installed** (`node_modules/tldraw` exists): Create `.tldr` JSON files and export via `npx @kitschpatrol/tldraw-cli export`.
2. **If TLDraw SDK is not installed**: Fall back to Mermaid diagram syntax in markdown.

Inform the user of the rendering mode:

```
AskUserQuestion({
  questions: [{
    question: "What output format do you prefer?",
    header: "Output Format",
    options: [
      { label: "TLDraw Canvas", description: "Interactive canvas with shapes, connectors, and styling (uses local TLDraw SDK)" },
      { label: "Mermaid Diagram", description: "Markdown-based diagrams that render in most viewers and GitHub" },
      { label: "Both", description: "Generate both TLDraw canvas and Mermaid markdown" },
      { label: "Auto-detect", description: "Use TLDraw if available, otherwise Mermaid" }
    ],
    multiSelect: false
  }]
})
```

### Step 4: Gather Context

Use `AskUserQuestion` to collect visualization data:

```
AskUserQuestion({
  questions: [{
    question: "What data or context should this visual include? (Provide details, or reference an existing output file.)",
    header: "Visual Content",
    allowFreeText: true
  }]
})
```

**Check for existing data sources:**

Scan `output/` directories for relevant files that can feed into the visualization:
- `output/strategies/` — Strategy documents with data to visualize
- `output/reports/` — Reports with metrics and findings
- `output/campaigns/` — Campaign structures and phases
- `output/content/` — Content inventories and calendars

### Step 5: Generate the Visual

#### Using TLDraw (Primary)

Invoke the `10x-visualizer` skill to:
1. Create a new TLDraw canvas.
2. Add shapes, text, connectors, and styling based on the visualization type.
3. Apply color coding and visual hierarchy.
4. Export to SVG and PNG.
5. Save to `output/visuals/{diagram-type}/YYYY-MM-DD-{description}.svg`.

#### Using Mermaid (Fallback)

Generate the appropriate Mermaid diagram type:

| Visualization | Mermaid Type |
|---------------|-------------|
| Strategy Map | `flowchart` or `mindmap` |
| Funnel Diagram | `flowchart TD` |
| Customer Journey | `journey` |
| Campaign Flowchart | `flowchart LR` |
| Org Chart | `flowchart TD` |
| Competitive Landscape | `quadrantChart` |
| Content Map | `mindmap` |
| Channel Mix | `pie` or `flowchart` |
| Mind Map | `mindmap` |

Save the Mermaid markdown to `output/visuals/{diagram-type}/YYYY-MM-DD-{description}.md`.

### Step 6: Present and Refine

1. Display the visual inline (Mermaid renders in markdown viewers).
2. If TLDraw was used, provide the file path to the exported SVG/PNG.
3. Offer refinement options:

```
AskUserQuestion({
  questions: [{
    question: "How does the visual look? Any changes needed?",
    header: "Refinement",
    options: [
      { label: "Looks great!", description: "No changes needed — save and deliver" },
      { label: "Add more detail", description: "Include additional data points or sections" },
      { label: "Simplify it", description: "Remove clutter, focus on key elements" },
      { label: "Change the layout", description: "Rearrange the structure or flow direction" },
      { label: "Different style", description: "Change colors, sizing, or visual theme" },
      { label: "Start over", description: "Try a different diagram type entirely" }
    ],
    multiSelect: false
  }]
})
```

### Examples

- `/visualize` -- Show the visualization menu
- `/visualize funnel` -- Create a funnel diagram
- `/visualize strategy` -- Create a strategy map
- `/visualize journey` -- Create a customer journey map
- `/visualize flowchart` -- Create a campaign flowchart
- `/visualize org` -- Create an org chart
- `/visualize competitive` -- Create a competitive landscape map
- `/visualize mindmap` -- Create a mind map

---

*Developed by 10x.in*
