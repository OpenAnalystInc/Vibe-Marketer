# Universal Integrations — 10x Reference

## Overview

10X Vibe Marketer dynamically detects and uses **ANY** integration the user configures. The orchestrator reads `.mcp.json` at runtime, discovers all available MCP servers and tools, and routes agents to use them when relevant to their task.

**MCP is not limited to databases.** Any MCP server — analytics, CMS, CRM, social media, design tools, file storage, AI services, custom APIs — can be added and used by agents.

---

## How Universal MCP Routing Works

```
┌─────────────────────────────────────────────────────────────┐
│  UNIVERSAL MCP DISCOVERY:                                    │
│                                                             │
│  1. Orchestrator reads .mcp.json at task start              │
│  2. Lists ALL configured MCP servers and their tools        │
│  3. Matches MCP capabilities to task requirements           │
│  4. Injects available MCPs into agent context               │
│  5. Agent uses MCP tools when they improve output quality   │
│                                                             │
│  RULE: Never hardcode which MCPs exist.                     │
│  RULE: Always discover dynamically from .mcp.json.          │
│  RULE: If an MCP fails, gracefully fall back.               │
│  RULE: Local files remain the DEFAULT data source.          │
│                                                             │
└─────────────────────────────────────────────────────────────┘
```

### Discovery Protocol

When a task begins, the orchestrator:

1. **Reads `.mcp.json`** to get all configured MCP servers
2. **Catalogs each server** by its name, type, and available tools
3. **Classifies capabilities** — database, search, file storage, design, analytics, social, CRM, AI, custom
4. **Injects context** into agent prompts listing available MCPs and when to use them
5. **Monitors usage** — tracks which MCPs agents actually used in `output/tracking/`

### Agent Prompt Template (Universal)

```
CONTEXT: You are a WORKER agent for the 10X Vibe Marketer agency (Developed by 10x.in).

AVAILABLE INTEGRATIONS (auto-discovered from .mcp.json):
{for each MCP in .mcp.json}
- [{server_name}] — {description of what this MCP provides}
  Tools: {list of available MCP tools}
{end for}

LOCAL TOOLS ALWAYS AVAILABLE:
- File system (Read, Write, Edit, Glob, Grep)
- Web search and fetch (WebSearch, WebFetch)
- Bash commands for CLI tools
- TLDraw SDK for visual canvas creation

MCP USAGE RULES:
1. Check if an MCP can enhance your output BEFORE starting work
2. Use MCP tools when user data would make outputs more specific and actionable
3. If an MCP tool fails, log the error and proceed with web research or local files
4. Always cite data sources in deliverables
5. Never assume an MCP exists — check availability first
6. Prefer specific MCP queries over broad ones for efficiency

TASK:
[Specific task description]
```

---

## Common MCP Server Types

The orchestrator understands these MCP categories and routes agents accordingly:

### DoltgreSQL Marketing Database (Built-in Primary)

**Category:** Database
**Status:** Auto-configured by `/setup`
**MCP Server:** `marketing-db` using `@modelcontextprotocol/server-postgres`

**What It Provides:**
- Version-controlled marketing intelligence database
- Campaign management with full audit history
- Marketing tactics library (216+ tactics from Scrapbook)
- Design template library (302+ Canva/Figma templates)
- Brand context, personas, and voice guidelines stored persistently
- Activity tracking and performance metrics
- Learnings system with proven/failed approaches
- Quality evaluation history
- Git-like branching for schema governance

**Agent Routing:** ALL agents (read access). Write access varies by role — see `references/database.md`.

**Connection:** `postgresql://postgres:tenx_marketer_2024@localhost:5432/postgres?sslmode=disable`

**Version Control:** Dolt provides Git-like features:
- `DOLT_BRANCH()`, `DOLT_CHECKOUT()`, `DOLT_COMMIT()`, `DOLT_MERGE()`
- Agents propose schema changes on branches — user approves via `/schema`
- Full audit trail of all data changes

**Fallback:** If unavailable, agents use file-based tracking in `output/tracking/`

### Database MCPs
**Route to:** Research Analyst, Strategy Planner, Funnel CRO Specialist
**Use for:** Customer data, product info, analytics, CRM records, conversion data

**Examples:**
- Supabase — PostgreSQL database queries
- PlanetScale — MySQL database queries
- Neon — Serverless PostgreSQL
- MongoDB — Document database queries
- Any custom database MCP

**Configuration:**
```json
{
  "mcpServers": {
    "my-database": {
      "command": "npx",
      "args": ["-y", "database-mcp-package"],
      "env": {
        "DATABASE_URL": "your-connection-string"
      }
    }
  }
}
```

### Vector/Search MCPs
**Route to:** Content Strategist, SEO Specialist, Research Analyst
**Use for:** Semantic search, content gap analysis, knowledge retrieval, similar content discovery

**Examples:**
- Pinecone — Vector database for semantic search
- Weaviate — Vector search engine
- Qdrant — Vector similarity search
- Elasticsearch — Full-text + vector search
- Algolia — Search-as-a-service

### CMS/Content MCPs
**Route to:** Content Strategist, Copywriter, Social Media Manager
**Use for:** Publishing content, managing editorial workflows, updating websites

**Examples:**
- WordPress — Blog/CMS management
- Contentful — Headless CMS
- Strapi — Open-source headless CMS
- Sanity — Structured content platform
- Ghost — Publishing platform

### Analytics MCPs
**Route to:** Research Analyst, SEO Specialist, Paid Ads Specialist
**Use for:** Traffic data, conversion metrics, campaign performance, user behavior

**Examples:**
- Google Analytics — Web analytics
- Plausible — Privacy-friendly analytics
- Mixpanel — Product analytics
- Amplitude — Behavioral analytics
- PostHog — Product analytics + session replay

### Social Media MCPs
**Route to:** Social Media Manager, Community Manager, Outreach PR Specialist
**Use for:** Posting content, engagement monitoring, audience analysis, scheduling

**Examples:**
- Buffer — Social media scheduling
- Hootsuite — Social management
- X/Twitter API — Direct posting/engagement
- LinkedIn API — Professional network

### Email/CRM MCPs
**Route to:** Email Marketer, Outreach PR Specialist, Community Manager
**Use for:** Sending emails, managing contacts, lead scoring, campaign tracking

**Examples:**
- Mailchimp — Email marketing
- SendGrid — Transactional email
- HubSpot — CRM + marketing
- Salesforce — CRM
- ActiveCampaign — Marketing automation

### Design/Asset MCPs
**Route to:** Brand Creative Director, Content Strategist, Social Media Manager
**Use for:** Creating designs, managing brand assets, generating images

**Examples:**
- Figma — Design collaboration
- Canva — Quick design creation
- Cloudinary — Image/video management
- DAM systems — Digital asset management

### AI/ML MCPs
**Route to:** Any agent needing AI enhancement
**Use for:** Image generation, text enhancement, translation, sentiment analysis

**Examples:**
- OpenAI — GPT/DALL-E tools
- Replicate — ML model inference
- Hugging Face — Model hub
- Stability AI — Image generation

### File Storage MCPs
**Route to:** Any agent needing external files
**Use for:** Downloading references, uploading deliverables, syncing assets

**Examples:**
- Mega CLI — Cloud file storage (see below)
- Google Drive — Cloud storage
- Dropbox — File sync
- S3/R2 — Object storage

### Custom/API MCPs
**Route to:** Based on API capability
**Use for:** Any custom integration the user builds

**Configuration pattern:**
```json
{
  "mcpServers": {
    "custom-api": {
      "command": "npx",
      "args": ["-y", "custom-mcp-package"],
      "env": {
        "API_KEY": "your-key",
        "API_URL": "https://api.example.com"
      }
    }
  }
}
```

---

## Claude in Chrome (Official Browser Integration)

**Category:** Browser / Research
**Status:** Optional — install Chrome extension for authenticated platform browsing
**No MCP needed** — this is a native Claude Code integration

### What It Provides
- Real-time browsing of any website using the user's logged-in Chrome browser
- Access to authenticated platforms (LinkedIn, Twitter, Instagram, Facebook, Google Ads, etc.)
- Screenshot capture of key findings
- Data extraction from dynamic pages that WebSearch/WebFetch can't access

### Setup
1. Install [Claude in Chrome](https://chromewebstore.google.com/detail/claude/fcoeoabgfenejglbffodgkkbkcdhcgfn) from Chrome Web Store
2. Ensure Claude Code v2.0.73+ is installed
3. Requires direct Anthropic plan (not available via API keys from third parties)
4. Invoke via `/chrome` or `claude --chrome`

### Agent Routing
All 13 platform research agents can use Claude in Chrome when:
- The target platform requires authentication
- WebSearch/WebFetch returns insufficient data
- The user has the platform logged in on their Chrome browser

### Tool Selection Logic (for all platform agents)
```
1. Try WebSearch + WebFetch first (fastest, no setup needed)
2. If data requires authentication or deeper browsing → use /chrome
3. If /chrome not available → note limitation in output, proceed with available data
```

### Fallback
If Chrome extension is not installed, all research agents gracefully fall back to WebSearch + WebFetch. No errors, no warnings after the initial one-time setup check.

---

## Pre-Configured Integration Guides

### Supabase (PostgreSQL Database)

**What It Provides:**
- Customer data, product catalogs, analytics
- User behavior data for persona development
- Existing content inventory for audits
- CRM data for outreach campaigns

**MCP Configuration:**
```bash
claude mcp add-json "supabase" '{"type":"stdio","command":"npx","args":["-y","supabase-mcp"],"env":{"SUPABASE_URL":"https://your-project.supabase.co","SUPABASE_ANON_KEY":"your-anon-key","SUPABASE_SERVICE_KEY":"your-service-role-key"}}'
```

**Windows `.mcp.json`:**
```json
{
  "mcpServers": {
    "supabase": {
      "command": "cmd",
      "args": ["/c", "npx", "-y", "supabase-mcp"],
      "env": {
        "SUPABASE_URL": "https://your-project.supabase.co",
        "SUPABASE_ANON_KEY": "your-anon-key",
        "SUPABASE_SERVICE_KEY": "your-service-role-key"
      }
    }
  }
}
```

**Agent Usage:**
```
KNOWLEDGE BASE: Supabase is connected.
- Query customer segments: Use MCP tool to run SQL queries
- Fetch product data: Query products table for content creation
- Pull analytics: Get conversion data for funnel analysis
- Access CRM: Query contacts for outreach campaigns
```

---

### Pinecone (Vector Database)

**What It Provides:**
- Semantic search over company knowledge base
- Find similar content/topics for gap analysis
- Match customer queries to existing content
- Embed and retrieve marketing assets by meaning

**MCP Configuration:**
```bash
claude mcp add-json "pinecone" '{"type":"stdio","command":"npx","args":["-y","@pinecone-database/mcp"],"env":{"PINECONE_API_KEY":"your-api-key"}}'
```

**Windows `.mcp.json`:**
```json
{
  "mcpServers": {
    "pinecone": {
      "command": "cmd",
      "args": ["/c", "npx", "-y", "@pinecone-database/mcp"],
      "env": {
        "PINECONE_API_KEY": "your-api-key"
      }
    }
  }
}
```

**Agent Usage:**
```
KNOWLEDGE BASE: Pinecone is connected.
- Search for relevant content: Query vectors by topic/keyword
- Find content gaps: Check what topics aren't covered
- Match user intent: Find similar queries and their best answers
- Retrieve brand guidelines: Search for tone/voice references
```

---

### Mega CLI (Cloud File Storage)

**What It Provides:**
- Access to cloud-stored marketing assets
- Download reference documents, brand kits, style guides
- Upload generated deliverables to cloud storage
- Sync output folders with Mega cloud

**Installation:**

| Platform | Command |
|----------|---------|
| Windows | Download from https://mega.io/cmd or `choco install megacmd` |
| macOS | `brew install --cask megacmd` |
| Linux | `sudo snap install mega-cmd` or `sudo apt install megacmd` |

**Authentication:**
```bash
mega-login user@email.com yourpassword
mega-whoami  # Verify
```

**Key Commands for Agents:**
```bash
mega-ls /path/                    # List files
mega-get /path/file ./local/      # Download
mega-put ./local/file /path/      # Upload
mega-find / --pattern="*.pdf"     # Search
mega-sync ./output/ /cloud/path/  # Sync
```

---

## Adding ANY New MCP Server

Users can add any MCP server in 3 steps:

1. **Edit `.mcp.json`** in the project root:
```json
{
  "mcpServers": {
    "your-server-name": {
      "command": "npx",
      "args": ["-y", "your-mcp-package"],
      "env": {
        "API_KEY": "your-key"
      }
    }
  }
}
```

2. **Or use Claude Code CLI:**
```bash
claude mcp add-json "server-name" '{"command":"npx","args":["-y","package-name"]}'
```

3. **The orchestrator auto-discovers it** — No restart needed. Next task will detect the new MCP.

---

## Integration Detection (for /setup Command)

The `/setup` command auto-detects available integrations:

```
┌─────────────────────────────────────────────────────────────┐
│  DETECTION CHECKS:                                          │
│                                                             │
│  .mcp.json:                                                 │
│  • Parse all configured MCP servers                        │
│  • Test connectivity for each                              │
│  • Report available vs. failing servers                    │
│                                                             │
│  TLDraw SDK:                                                │
│  • Check node_modules/tldraw exists                        │
│  • Verify tldraw-cli works (npx tldraw-cli --version)     │
│                                                             │
│  Mega CLI:                                                  │
│  • Check mega-ls command exists                            │
│  • Check mega-whoami returns logged-in user                │
│  • If missing: Guide installation per platform             │
│                                                             │
│  Node.js / npm:                                             │
│  • Check versions                                          │
│  • Required for TLDraw SDK and MCP servers                 │
│                                                             │
└─────────────────────────────────────────────────────────────┘
```

---

## Orchestrator MCP Routing Rules

The orchestrator uses these rules to route MCP tools to agents:

| Agent | Gets MCP Access When... |
|-------|------------------------|
| SEO Specialist | Analytics MCP, Search MCP, or CMS MCP is configured |
| Copywriter | CMS MCP, AI MCP (for research), or Design MCP is configured |
| Content Strategist | CMS MCP, Analytics MCP, Search MCP, or Social MCP is configured |
| Social Media Manager | Social MCP, Analytics MCP, or Design MCP is configured |
| Email Marketer | Email/CRM MCP, Analytics MCP, or Database MCP is configured |
| Research Analyst | Database MCP, Analytics MCP, Search MCP — any data MCP |
| Strategy Planner | Analytics MCP, Database MCP — any data MCP |
| Paid Ads Specialist | Analytics MCP, Social MCP, or custom Ads MCP |
| Brand Creative Director | Design MCP, Asset MCP, or CMS MCP |
| Funnel CRO Specialist | Analytics MCP, Database MCP, or A/B testing MCP |
| Outreach PR Specialist | Email MCP, CRM MCP, Social MCP, or outreach MCP |
| Community Manager | Social MCP, CRM MCP, or community platform MCP |
| Quality Judge | All MCPs (for verification and data validation) |
| Platform Research Agents (13) | Claude in Chrome (native), WebSearch + WebFetch (always available) |

**The orchestrator passes only RELEVANT MCPs to each agent.** An SEO agent doesn't need the email MCP. A copywriter doesn't need the analytics MCP (usually). This keeps agent context focused and efficient.

---

*Developed by 10x.in*
