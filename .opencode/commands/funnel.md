<!-- AUTO-GENERATED from .claude/ — DO NOT EDIT DIRECTLY. Run: npm run sync:opencode -->

---
description: "Funnel optimization and CRO"
---

# /funnel - Funnel & CRO

Access the funnel and conversion rate optimization department for funnel mapping, conversion optimization, A/B test planning, and landing page optimization. Spawns funnel-cro-specialist agent directly with full autonomy.

## Instructions

When the user runs `/funnel`, follow these steps:

### STEP 1: Determine Task Type

If the user provided an argument (e.g., `/funnel map`), proceed to STEP 2 with that selection.

Otherwise, use `AskUserQuestion` to present options:

```
AskUserQuestion({
  questions: [{
    question: "What funnel or conversion optimization work do you need?",
    header: "🔄 Funnel & CRO Department",
    options: [
      { label: "Funnel Mapping", value: "funnel-mapping", description: "Map your entire customer journey from awareness to purchase with stage metrics" },
      { label: "Conversion Optimization", value: "conversion-optimization", description: "Identify and fix conversion bottlenecks at each funnel stage" },
      { label: "A/B Test Plan", value: "ab-test-plan", description: "Design experiments to test headlines, CTAs, layouts, and offers" },
      { label: "Landing Page Optimization", value: "landing-page-optimization", description: "Optimize a landing page for maximum conversions — copy, layout, CTA, trust signals" },
      { label: "Funnel Audit", value: "funnel-audit", description: "Analyze your current funnel for leaks, drop-offs, and missed opportunities" },
      { label: "Lead Magnet Strategy", value: "lead-magnet-strategy", description: "Design irresistible lead magnets for each funnel stage" },
      { label: "Pricing Page Optimization", value: "pricing-page-optimization", description: "Optimize pricing page structure, tiers, framing, and CTA placement" },
      { label: "Checkout/Signup Flow", value: "checkout-signup-flow", description: "Streamline the purchase or signup flow to reduce abandonment" }
    ],
    multiSelect: false
  }]
})
```

### STEP 2: Argument Mapping

Map user argument or selection to task type:

| Argument | Task Type |
|----------|-----------|
| `map`, `mapping`, `journey` | `funnel-mapping` |
| `optimize`, `cro`, `conversion` | `conversion-optimization` |
| `test`, `ab-test`, `experiment` | `ab-test-plan` |
| `landing`, `landing-page`, `lp` | `landing-page-optimization` |
| `audit`, `review` | `funnel-audit` |
| `lead-magnet`, `magnet`, `leadgen` | `lead-magnet-strategy` |
| `pricing`, `price` | `pricing-page-optimization` |
| `checkout`, `signup`, `flow` | `checkout-signup-flow` |

Store the task type in a variable: `taskType`

### STEP 3: Gather Context

Use `AskUserQuestion` to collect required information:

**For all funnel tasks, ask:**

```
AskUserQuestion({
  questions: [
    {
      question: "What is your business model and primary conversion goal?",
      header: "Business Model & Goal",
      options: [
        { label: "SaaS / Subscription", value: "saas", description: "Free trial or freemium to paid subscription" },
        { label: "E-commerce", value: "ecommerce", description: "Product browsing to purchase" },
        { label: "Lead Generation", value: "lead-gen", description: "Visitor to qualified lead (form fill, demo request)" },
        { label: "Course / Info Product", value: "course", description: "Content to course/product purchase" },
        { label: "Marketplace", value: "marketplace", description: "Two-sided: buyers and sellers" },
        { label: "Agency / Services", value: "agency", description: "Visitor to consultation/inquiry" },
        { label: "Other", value: "other", description: "I'll describe my business model" }
      ],
      multiSelect: false
    },
    {
      question: "What is your website URL and current conversion rate (if known)?",
      header: "Current Performance",
      placeholder: "e.g., https://example.com - 2.5% conversion rate",
      allowFreeText: true
    }
  ]
})
```

Store responses in variables: `businessModel`, `websiteInfo`

**Additional context by task type:**

Use `AskUserQuestion` to gather task-specific details:

**For `funnel-mapping`:**
```
AskUserQuestion({
  questions: [{
    question: "Describe your current funnel stages, traffic sources, and key touchpoints (or type 'unknown' if you need help mapping this)",
    header: "Funnel Journey Details",
    placeholder: "e.g., Ads → Landing Page → Free Trial → Onboarding → Paid Subscription",
    allowFreeText: true
  }]
})
```

**For `conversion-optimization`:**
```
AskUserQuestion({
  questions: [{
    question: "Where is the biggest drop-off in your funnel? What is your current conversion benchmark?",
    header: "Drop-off Analysis",
    placeholder: "e.g., 60% drop-off between landing page and signup, current conversion 1.8%",
    allowFreeText: true
  }]
})
```

**For `ab-test-plan`:**
```
AskUserQuestion({
  questions: [{
    question: "What element do you want to test? What are your current baseline metrics and traffic volume?",
    header: "Test Hypothesis",
    placeholder: "e.g., Test headline variants, current CTR 3.2%, 10k visitors/month",
    allowFreeText: true
  }]
})
```

**For `landing-page-optimization`:**
```
AskUserQuestion({
  questions: [{
    question: "What is the landing page URL, current conversion rate, and offer/value proposition?",
    header: "Landing Page Details",
    placeholder: "e.g., https://example.com/lp - 1.5% conversion - Free trial signup",
    allowFreeText: true
  }]
})
```

**For `funnel-audit`:**
```
AskUserQuestion({
  questions: [{
    question: "Do you have analytics access? What is your current traffic volume and revenue per customer?",
    header: "Funnel Metrics Access",
    placeholder: "e.g., Google Analytics access available, 50k visitors/mo, $99 LTV",
    allowFreeText: true
  }]
})
```

**For `lead-magnet-strategy`:**
```
AskUserQuestion({
  questions: [{
    question: "What value can you offer for free? What are your target audience's main pain points?",
    header: "Lead Magnet Context",
    placeholder: "e.g., Industry report, audience struggles with low conversion rates",
    allowFreeText: true
  }]
})
```

**For `pricing-page-optimization`:**
```
AskUserQuestion({
  questions: [{
    question: "What are your current pricing tiers, competitor pricing, and pricing page URL (if available)?",
    header: "Pricing Strategy",
    placeholder: "e.g., $29/$99/$299 monthly, competitors at $49/$149/$399, pricing page URL",
    allowFreeText: true
  }]
})
```

**For `checkout-signup-flow`:**
```
AskUserQuestion({
  questions: [{
    question: "How many steps in your current flow? What is the abandonment rate and payment methods offered?",
    header: "Checkout Flow Analysis",
    placeholder: "e.g., 4 steps, 45% abandonment, Stripe + PayPal",
    allowFreeText: true
  }]
})
```

Store task-specific response in variable: `taskContext`

### STEP 4: Spawn Agent — EXPLICIT Task() Call

Create the agent spawn prompt based on task type:

**Build the worker prompt:**

```
FUNNEL & CRO SPECIALIST AGENT

ROLE: You are a Funnel & CRO Specialist focused on conversion optimization, funnel mapping, A/B testing, and checkout flow optimization.

TASK TYPE: {taskType}

BUSINESS CONTEXT:
- Business Model: {businessModel}
- Website/Performance: {websiteInfo}
- Task-Specific Context: {taskContext}

YOUR MISSION:
{task-specific mission below}

FUNNEL-MAPPING MISSION:
1. Map the complete customer journey from first touchpoint to conversion
2. Identify all funnel stages with entry/exit points
3. Estimate conversion rates at each stage (or analyze provided data)
4. Highlight drop-off points and optimization opportunities
5. Create visual funnel diagram (describe in text for Mermaid rendering)
6. Provide stage-by-stage recommendations

CONVERSION-OPTIMIZATION MISSION:
1. Analyze the conversion funnel for bottlenecks and leaks
2. Identify psychological friction points (trust, clarity, value)
3. Benchmark against industry standards for this business model
4. Recommend specific optimizations with expected lift
5. Prioritize fixes by impact vs. effort
6. Create implementation roadmap

AB-TEST-PLAN MISSION:
1. Design structured A/B test experiments
2. Define clear hypothesis, variants, and success criteria
3. Calculate required sample size for statistical significance
4. Specify test duration and traffic allocation
5. Detail what to measure and how to analyze results
6. Provide variant mockups or detailed descriptions

LANDING-PAGE-OPTIMIZATION MISSION:
1. Audit the landing page for conversion killers
2. Analyze copy, layout, CTA placement, trust signals, and value prop
3. Apply conversion best practices (clarity, urgency, social proof)
4. Recommend specific changes to headline, body, CTA, imagery
5. Suggest A/B test variants for key elements
6. Provide before/after optimization comparison

FUNNEL-AUDIT MISSION:
1. Conduct comprehensive funnel analysis
2. Map the entire journey with metrics at each stage
3. Identify leaks, drop-offs, and missed revenue opportunities
4. Benchmark against industry standards
5. Provide actionable recommendations with ROI estimates
6. Create prioritized optimization roadmap

LEAD-MAGNET-STRATEGY MISSION:
1. Design irresistible lead magnets for each funnel stage
2. Match lead magnet format to audience pain points (ebook, checklist, template, calculator)
3. Create compelling value propositions for each magnet
4. Design landing page structure for maximum opt-ins
5. Plan nurture sequence post-download
6. Provide implementation checklist

PRICING-PAGE-OPTIMIZATION MISSION:
1. Audit pricing page structure, tiers, and presentation
2. Analyze psychological pricing strategies (anchoring, decoy effect, framing)
3. Review CTA placement, tier differentiation, and feature clarity
4. Benchmark against competitor pricing pages
5. Recommend specific changes to pricing display and copy
6. Suggest A/B tests for pricing variants

CHECKOUT-SIGNUP-FLOW MISSION:
1. Map the current checkout/signup flow step-by-step
2. Identify friction points causing abandonment
3. Analyze form fields, trust signals, and progress indicators
4. Recommend flow simplification and optimization
5. Suggest micro-copy improvements and CTA optimization
6. Provide optimized flow diagram with before/after comparison

DELIVERABLE FORMAT:
Create a comprehensive markdown report saved to: output/reports/funnel-cro/{taskType}-{YYYY-MM-DD}.md

Structure:
# Funnel & CRO Report: {Task Type Title}

## Executive Summary
- Business model and goal
- Current state analysis
- Key findings (3-5 bullet points)
- Expected impact

## Current State Analysis
- Funnel stages and metrics (if available)
- Conversion rates and drop-off points
- Key bottlenecks identified

## Recommendations
### Priority 1: High Impact
- Specific changes with expected lift
- Implementation difficulty
- Resources required

### Priority 2: Medium Impact
- Additional optimizations
- Quick wins

### Priority 3: Long-term Optimizations
- Strategic improvements
- A/B test opportunities

## Visual Elements
- Funnel diagrams (describe for Mermaid rendering)
- Before/after comparisons
- Test variant mockups

## Implementation Roadmap
- Week 1-2 actions
- Week 3-4 actions
- Month 2-3 strategic initiatives

## Success Metrics
- KPIs to track
- Benchmarks and targets
- Measurement methodology

## Source Confidence
(web-verified: X, inferred: Y, unverified: Z, confidence: HIGH/MEDIUM/LOW)

## Next Steps
- Immediate actions
- Follow-up recommendations
- Suggested follow-up commands (/ads, /copy, /report)

---
*Generated by Funnel & CRO Specialist | 10x Vibe Marketer*

QUALITY STANDARDS:
- Be specific and actionable (no generic advice)
- Include data-driven insights and benchmarks
- Provide clear implementation steps
- Use conversion optimization frameworks (LIFT, AIDA, PAS, anxiety reduction)
- Reference proven CRO tactics (urgency, scarcity, social proof, clarity, value prop)
- Consider mobile vs. desktop optimization
- Address trust, clarity, and friction at every stage

===INJECTED CONTEXT (do NOT re-read these source files)===
[DOMAIN]: Funnel & CRO Core Capabilities: Conversion Optimization, Funnel Mapping, Landing Page Optimization, A/B Testing, Lead Gen Funnels, Sales Funnels, Checkout Optimization, Form Optimization, Bounce Rate Reduction
[BRAND VOICE]: {FILL IN from brand-kit/brand-voice.md, or "Not available"}
[HISTORICAL]: {FILL IN top 2-3 learnings from what-works.md, or "No data yet"}
===END INJECTED CONTEXT===

ANTI-HALLUCINATION: Mark unverified claims with [UNVERIFIED]. Do not invent statistics or URLs. Cite sources.

SAVE OUTPUT:
- Primary report: output/reports/funnel-cro/{taskType}-{YYYY-MM-DD}.md
- Create output/reports/funnel-cro/ directory if it doesn't exist
- Confirm file saved with absolute path

BEGIN WORK NOW.
```

**Spawn the agent using Task():**

```javascript
Task({
  subagent_type: "funnel-cro-specialist",
  description: `🔄 Funnel & CRO Dept — ${taskType}`,
  model: "sonnet",
  run_in_background: true,
  prompt: workerPrompt // the complete prompt built above
})
```

Inform the user:
```
🔄 **Funnel & CRO Specialist deployed**

Task: {taskType}
Business Model: {businessModel}
Context: {brief summary of taskContext}

The funnel-cro-specialist agent is analyzing your conversion funnel and preparing optimization recommendations. This will take 2-5 minutes.

Output will be saved to: output/reports/funnel-cro/{taskType}-{YYYY-MM-DD}.md
```

### STEP 5: Wait and Deliver

Monitor the Task() completion. When the agent finishes:

1. **Read the output file:**
```
output/reports/funnel-cro/{taskType}-{YYYY-MM-DD}.md
```

2. **Present the results to the user:**
- Show executive summary
- Highlight top 3 recommendations
- Display expected impact metrics
- Show the full file path

3. **Offer follow-up actions:**

```
✅ Funnel & CRO analysis complete!

📊 **Key Findings:**
{extract 3-5 key findings from the report}

📈 **Expected Impact:**
{show estimated conversion lift}

🎯 **Top Priority Actions:**
{list top 3 recommendations}

📁 **Full Report:** output/reports/funnel-cro/{taskType}-{YYYY-MM-DD}.md

**Suggested Next Steps:**
- `/report funnel` — Create visual funnel diagram (Mermaid/TLDraw)
- `/copy landing-page` — Write optimized landing page copy based on these recommendations
- `/ads` — Plan traffic campaigns to feed the optimized funnel
- `/email` — Build email nurture sequences for funnel stages
- `/track` — Review past conversion optimization performance data

Would you like to proceed with any of these follow-up actions?
```

## Examples

- `/funnel` — Show the funnel/CRO task menu
- `/funnel map` — Jump to funnel mapping
- `/funnel cro` — Jump to conversion optimization
- `/funnel ab-test` — Jump to A/B test planning
- `/funnel landing-page` — Jump to landing page optimization
- `/funnel audit` — Jump to funnel audit
- `/funnel pricing` — Jump to pricing page optimization
- `/funnel checkout` — Jump to checkout/signup flow optimization

## Task Type Reference

| Task Type | Description | Output |
|-----------|-------------|--------|
| `funnel-mapping` | Map customer journey stages with metrics | Funnel map + stage analysis |
| `conversion-optimization` | Fix bottlenecks and improve conversion rates | CRO audit + prioritized fixes |
| `ab-test-plan` | Design structured A/B experiments | Test plan + variants + success criteria |
| `landing-page-optimization` | Optimize LP for max conversions | LP audit + specific recommendations |
| `funnel-audit` | Comprehensive funnel analysis | Full audit + roadmap |
| `lead-magnet-strategy` | Design lead magnets for funnel stages | Lead magnet strategy + implementation |
| `pricing-page-optimization` | Optimize pricing structure and presentation | Pricing audit + A/B test ideas |
| `checkout-signup-flow` | Streamline checkout to reduce abandonment | Flow optimization + friction fixes |

## Agent Capabilities

The `funnel-cro-specialist` agent has expertise in:
- Conversion Rate Optimization (CRO) frameworks
- Funnel mapping and stage analysis
- A/B test design and statistical significance
- Landing page optimization (copy, layout, CTA, trust)
- Checkout flow optimization (form design, friction reduction)
- Pricing psychology and presentation
- Lead magnet strategy and opt-in optimization
- Mobile vs. desktop conversion optimization
- Trust signals, social proof, urgency tactics
- Analytics interpretation and benchmark comparison

## Quality Standards

All deliverables must meet these criteria:
- **Actionable:** Specific changes, not generic advice
- **Data-driven:** Include benchmarks, industry standards, ROI estimates
- **Structured:** Clear prioritization (high/medium/low impact)
- **Visual:** Diagrams, before/after comparisons, variant mockups
- **Measurable:** Define success metrics and tracking methodology
- **Implementable:** Step-by-step roadmap with timelines

---

*Developed by 10x.in*
