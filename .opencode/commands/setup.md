<!-- AUTO-GENERATED from .claude/ — DO NOT EDIT DIRECTLY. Run: npm run sync:opencode -->

---
description: "First-time setup and configuration"
---

# /setup - First-Time Setup & Interactive Wizard

Run the first-time setup for 10X Vibe Marketer. On first run, launches an interactive wizard where users choose their database, marketing focus, visual tools, tracking preferences, and more. Then creates output directories, installs dependencies, configures the database, and initializes the system.

## Instructions

When the user runs `/setup`, invoke the `10x-setup` skill to perform the full setup process.

### First Run (Not Initialized)

The setup runs in 2 phases:

**Phase 1: Interactive Wizard** — Ask the user their preferences:
1. Business type (SaaS, E-commerce, Agency, Local Business, Creator, Startup, Enterprise)
2. Database choice (DoltgreSQL Docker, DoltgreSQL Binary, File-only, Decide later)
3. Data import (tactics, templates, both, or start empty)
4. Marketing focus areas (multi-select: SEO, Content, Social, Ads, Email, Branding, Funnel, Research)
5. Campaign style (Product launches, Content-driven, Lead gen, Brand awareness, E-commerce, Community)
6. Visual reports (TLDraw, Mermaid, Both, Text-only) and tracking level (Full, Minimal, Off)
7. Research preferences (Full 13-platform research, Basic research, Skip research)

All preferences saved to `user-preferences.json` (project root).

**Phase 2: Technical Setup** — Based on wizard choices:
1. Detect platform (Windows, macOS, Linux)
2. Create output directories
3. Install local dependencies (skip TLDraw if visuals = text-only)
4. Setup database (only if user chose DoltgreSQL; skip if file-only)
5. Import marketing data (only if user selected)
6. Validate plugin structure (5 skills, 26 agents, 27 commands)
7. Check external tools (Node.js, npm, Docker, Mega CLI)
8. Check Agent Teams (Mac/Linux only)
9. Initialize tracking system (based on tracking level preference)
10. Write setup log
11. Display personalized welcome with recommended commands for their business type

### If Invoked with Arguments

- `/setup --force` — Re-run wizard + full setup even if already initialized
- `/setup --preferences` — Re-run wizard only (change preferences without reinstalling)
- `/setup --status` — Show current configuration dashboard

### Important Notes

- Every question uses AskUserQuestion with multiple-choice options — never open-ended
- The user should feel like they're designing their own marketing agency
- Nothing is force-installed — everything is based on user choice
- Setup NEVER forces a database — file-only is a first-class option
- Preferences can be changed anytime via `/setup --preferences`
- User preferences are read by all agents to personalize their behavior

---

*Developed by 10x.in*
