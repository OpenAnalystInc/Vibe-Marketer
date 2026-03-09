# Research Orchestration Patterns — 10X Vibe Marketer

## Pattern 7: Platform Research Swarm

Fan-out across multiple platforms, then merge results through the research lead.

```
CMO (orchestrator)
    |
    |-- AskUserQuestion: "Which platforms?" (multiSelect)
    |
    +-- User approves: Platform A, B, C
    |
    +-- PARALLEL SPAWN:
    |   |
    |   +-- platform-A agent (background) --> output/research/A/
    |   +-- platform-B agent (background) --> output/research/B/
    |   +-- platform-C agent (background) --> output/research/C/
    |
    +-- WAIT for all agents to complete
    |
    +-- SPAWN: research-analyst (consolidation)
    |   |
    |   +-- Read all platform outputs
    |   +-- Synthesize cross-platform report
    |   +-- Save to output/research/consolidated/
    |
    +-- SPAWN: quality-judge (evaluation)
    |
    +-- DELIVER: summary + file paths + recommendations
```

**Use when:** User asks for multi-platform research, trending topics, competitive intelligence
**Scale:** 1-13 platform agents simultaneously
**Duration:** Depends on platform count. ~1 min per platform + consolidation

---

## Pattern 8: Deep Research Pipeline

Research feeds into department execution — research first, then act.

```
Phase 1: RESEARCH
    CMO --> platform agents (parallel) --> research lead --> quality gate

Phase 2: STRATEGY
    CMO --> strategy-planner (reads consolidated research)

Phase 3: EXECUTION
    CMO --> department agents (reads research + strategy)
    SEO, Content, Social, Ads, Email, etc.

Phase 4: QUALITY
    CMO --> quality-judge (evaluates all outputs)
```

**Use when:** User wants end-to-end campaign informed by real-time data
**Example:** "Research SaaS trends, then create a content strategy and write 5 blog posts"
**Duration:** Multi-phase, can take 5-15 minutes depending on scope

---

## Pattern 9: Single Platform Deep Dive

Intensive research on one platform only — no consolidation needed.

```
CMO --> platform-{name} agent --> quality-judge --> deliver
```

**Use when:** User specifies a single platform (e.g., "What's trending on LinkedIn?")
**Note:** Skip the consolidation phase — deliver the platform report directly

---

## Pattern 10: Research-Informed Content Creation

Quick research, then immediate content creation.

```
Phase 1: Quick Research (2-3 platforms, WebSearch only)
    CMO --> platform agents --> research lead

Phase 2: Content Brief
    CMO --> content-strategist (reads research)

Phase 3: Content Creation
    CMO --> copywriter + social-media-manager (reads brief + research)
```

**Use when:** "Create LinkedIn posts about trending AI topics"
**Note:** Use WebSearch-only mode for speed

---

## Pattern Selection Guide

| User Intent | Pattern | Platforms | Agents |
|------------|---------|-----------|--------|
| "Research {topic} on {platforms}" | Pattern 7 | User-selected | Platform + Research Lead |
| "Deep research on {topic}" | Pattern 7 (all) | All relevant | All platform + Research Lead |
| "What's trending on {platform}?" | Pattern 9 | Single | Single platform |
| "Research and create content" | Pattern 10 | Auto-selected | Platform + Content + Copy |
| "Full campaign with research" | Pattern 8 | Auto-selected | Platform + All departments |

---

*Developed by 10x.in*
