# Browser Tools Reference — 10X Vibe Marketer Research

## Available Browser Tools

### 1. Claude in Chrome (`/chrome`) — Official Anthropic Integration

The primary browser tool. Uses the user's real Chrome browser with all logged-in sessions.

**Setup:**
1. Install the [Claude in Chrome extension](https://chromewebstore.google.com/detail/claude/fcoeoabgfenejglbffodgkkbkcdhcgfn) (v1.0.36+)
2. Claude Code v2.0.73+
3. Direct Anthropic plan (Pro, Max, Team, or Enterprise)

**Invoke:** `/chrome` within a Claude Code session, or `claude --chrome` from terminal

**Capabilities:**
- Navigate to any page (including authenticated pages)
- Click, type, fill forms
- Read console errors and DOM state
- Take screenshots
- Extract structured data from web pages
- Multi-tab workflows
- Works with all logged-in platforms (LinkedIn, Google Ads, Instagram, Facebook, etc.)

**When to use:**
- Platform requires authentication (LinkedIn feed, Google Ads dashboard, Instagram logged-in features)
- Need to interact with page elements (search, filter, scroll)
- Need screenshots as evidence
- Platform blocks automated/headless access

### 2. WebSearch — Built-in Claude Code Tool

Always available, no setup needed. Searches the web and returns results.

**Capabilities:**
- Search any topic with up-to-date results
- Domain filtering (include/exclude specific sites)
- Returns URLs, titles, and snippets

**When to use:**
- Quick topic research (fastest method)
- Finding recent articles, news, trends
- Public data that doesn't require login
- First attempt before escalating to /chrome

### 3. WebFetch — Built-in Claude Code Tool

Always available, no setup needed. Fetches and reads content from URLs.

**Capabilities:**
- Fetch any public URL
- Converts HTML to readable markdown
- Process content with prompts
- 15-minute cache for repeated access

**When to use:**
- Reading specific articles or pages
- Extracting data from known URLs
- Following up on WebSearch results
- Scraping public profile data

---

## Tool Selection Logic for Platform Agents

```
Research Task
    |
    v
Start with WebSearch + WebFetch
    |
    +-- Sufficient data? --> YES --> Done
    |
    +-- NO: Need login or interaction?
            |
            +-- YES --> Use /chrome (if available)
            |           |
            |           +-- /chrome available? --> YES --> Browse
            |           |
            |           +-- NO --> Note limitation, use available data
            |
            +-- NO --> Try WebFetch with specific URLs
                        |
                        +-- Blocked? --> Note limitation, proceed
```

---

## Platform-Specific Tool Recommendations

| Platform | Recommended Tool | Why |
|----------|-----------------|-----|
| LinkedIn | /chrome (logged in) | Feed data, company pages, and search require auth for full data |
| Twitter/X | WebSearch | Most data is publicly searchable via web |
| Reddit | WebSearch + WebFetch | Almost entirely public, great for scraping |
| Instagram | /chrome (logged in) | Explore page and hashtag data require login for full access |
| Facebook | /chrome (logged in) | Groups and pages need authentication |
| Google Ads | /chrome (Google login) | Ad dashboards require Google account |
| Google Keywords | WebSearch | SERP data, Trends, autocomplete are all public |
| YouTube | WebSearch + WebFetch | Video data, channels, trending are mostly public |
| Pinterest | WebSearch + WebFetch | Search results and pins are mostly public |
| TikTok | /chrome (logged in) | Full trending data requires login |
| Quora | WebSearch + WebFetch | Questions and answers are mostly public |
| Medium | WebSearch + WebFetch | Articles are mostly public (some paywalled) |
| Product Hunt | WebSearch + WebFetch | Fully public — daily launches, trending |

---

## Important Notes

- **No third-party browser tools** — we use only Anthropic's official Claude in Chrome integration
- **WebSearch + WebFetch are always available** — no installation required
- **Claude in Chrome requires the Chrome extension** — if not installed, agents fall back gracefully
- **Never force browser interactions** — always start with WebSearch, escalate only if needed
- **Rate limiting** — don't make excessive rapid requests to any single platform

---

*Developed by 10x.in*
