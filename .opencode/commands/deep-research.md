<!-- AUTO-GENERATED from .claude/ — DO NOT EDIT DIRECTLY. Run: npm run sync:opencode -->

---
description: "Multi-platform real-time research across up to 13 platforms"
---

# /deep-research - Multi-Platform Real-Time Research

Launch research across up to 13 platforms simultaneously.

## Instructions

Follow these steps IN ORDER. Do NOT skip steps.

### STEP 1: Determine Research Topic

IF the user provided an argument (e.g., `/deep-research SaaS marketing`), use that as the topic and skip to STEP 2.

OTHERWISE, use AskUserQuestion:

```
AskUserQuestion({
  questions: [{
    question: "What topic would you like to research across platforms?",
    header: "Topic",
    options: [
      { label: "Industry trends", description: "What's trending in your industry right now" },
      { label: "Competitor analysis", description: "What competitors are doing across platforms" },
      { label: "Content ideas", description: "What content is performing well on each platform" },
      { label: "Audience insights", description: "What your target audience is discussing and asking" }
    ],
    multiSelect: false
  }]
})
```

### STEP 2: Select Platforms

```
AskUserQuestion({
  questions: [{
    question: "Which platforms should I research? I'll deploy a specialist agent for each.",
    header: "Platforms",
    options: [
      { label: "All major platforms", description: "LinkedIn, Twitter, Reddit, YouTube, Instagram, Google Keywords (6 platforms)" },
      { label: "B2B focused", description: "LinkedIn, Twitter, Google Keywords, Medium, Product Hunt (5 platforms)" },
      { label: "B2C focused", description: "Instagram, TikTok, Pinterest, YouTube, Facebook, Reddit (6 platforms)" },
      { label: "Let me choose", description: "I'll pick specific platforms" }
    ],
    multiSelect: false
  }]
})
```

IF "Let me choose" selected:

```
AskUserQuestion({
  questions: [{
    question: "Select the platforms to research:",
    header: "Platforms",
    options: [
      { label: "LinkedIn", description: "B2B trends, professional content" },
      { label: "Twitter/X", description: "Real-time trends, public sentiment" },
      { label: "Reddit", description: "Community discussions, pain points" },
      { label: "YouTube", description: "Video trends, tutorials" }
    ],
    multiSelect: true
  }]
})
```

### Platform Agent Reference

| Platform | Agent | Emoji | Model |
|---|---|---|---|
| LinkedIn | platform-linkedin | 🔗 | sonnet |
| Twitter/X | platform-twitter | 🐦 | sonnet |
| Reddit | platform-reddit | 🟠 | sonnet |
| Instagram | platform-instagram | 📸 | sonnet |
| Facebook | platform-facebook | 👤 | sonnet |
| Google Ads | platform-google-ads | 💲 | sonnet |
| Google Keywords | platform-google-keywords | 🔎 | sonnet |
| YouTube | platform-youtube | ▶️ | sonnet |
| Pinterest | platform-pinterest | 📌 | sonnet |
| TikTok | platform-tiktok | 🎵 | sonnet |
| Quora | platform-quora | ❓ | haiku |
| Medium | platform-medium | 📝 | haiku |
| Product Hunt | platform-producthunt | 🚀 | haiku |

### STEP 3: Spawn Platform Agents

For EACH selected platform, spawn an agent using this template:

```
Task(
  subagent_type = "platform-[name]",
  description = "[emoji] [Platform] Research — [topic]",
  model = "[sonnet or haiku — see table above]",
  run_in_background = True,
  prompt = """CONTEXT: You are a WORKER agent for the 10X Vibe Marketer agency (Developed by 10x.in).
You are the [PLATFORM] Research Specialist.
PLATFORM: win32
PROJECT_ROOT: C:\\Users\\Anit\\Downloads\\Vibe-Marketer

RULES:
- Complete ONLY the research task below
- Use WebSearch and WebFetch as primary tools
- Do NOT spawn sub-agents or call TaskCreate/TaskUpdate
- Save to: output/research/[platform]/YYYY-MM-DD-[platform]-[topic].md
- Include source URLs for all data points

STEP-BY-STEP:
1. WebSearch: "[TOPIC] site:[platform-url]" — find relevant discussions
2. WebSearch: "[TOPIC] [platform] trends 2026" — find trend data
3. WebSearch: "[TOPIC] [platform] best practices" — find best practices
4. WebFetch any promising URLs for deeper data
5. Extract: trending topics, engagement metrics, key content, audience insights
6. Write report with all sections filled in
7. Save to output/research/[platform]/
8. Report: file path + 3-5 key findings with source URLs

TOPIC: [RESEARCH TOPIC]
"""
)
```

Spawn ALL selected platform agents AT THE SAME TIME (parallel, all in background).

### STEP 4: Consolidate Findings

After ALL platform agents complete:

1. Read each platform agent's output file
2. Spawn the research-analyst to consolidate:

```
Task(
  subagent_type = "research-analyst",
  description = "📊 Research Dept — consolidate platform findings",
  model = "opus",
  run_in_background = True,
  prompt = """CONTEXT: You are the Research Lead for 10X Vibe Marketer (Developed by 10x.in).

STEP-BY-STEP:
1. Read ALL platform research files:
   [LIST EACH FILE PATH HERE]
2. Identify cross-platform themes and patterns
3. Rank insights by significance and frequency
4. Create consolidated report with:
   - Executive summary (top 5 cross-platform insights)
   - Platform-by-platform highlights
   - Cross-platform patterns
   - Strategic recommendations
5. Save to: output/research/consolidated/YYYY-MM-DD-research-[topic].md
6. Report: file path + executive summary

ORIGINAL QUERY: [user's research topic]
"""
)
```

### STEP 5: Quality Check

```
Task(
  subagent_type = "quality-judge",
  description = "⚖️ Quality Review — research report",
  model = "sonnet",
  run_in_background = True,
  prompt = """Evaluate the consolidated research report.
Read: [consolidated report path]
Score on: Accuracy, Completeness, Actionability, Relevance, Quality, 10x Factor
Save evaluation to: output/reports/YYYY-MM-DD-eval-research.md
"""
)
```

### STEP 6: Deliver Results

Present to user:
1. Executive summary with top 5 cross-platform insights
2. File paths to all platform reports and consolidated report
3. Quality score
4. Suggested follow-up commands:
   - `/content` to create content based on research findings
   - `/strategy` to build strategy from insights
   - `/social` to create platform-specific posts

### Examples

- `/deep-research` — Interactive wizard
- `/deep-research SaaS pricing trends` — Research across recommended platforms
- `/deep-research AI tools` — Research AI tools across all platforms

---

*Developed by 10x.in*
