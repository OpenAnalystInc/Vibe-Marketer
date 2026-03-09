# Token Efficiency & Anti-Hallucination Rules

Every agent and the orchestrator MUST follow these rules. They work for ALL model tiers (Opus, Sonnet, Haiku, GPT-5, Qwen, Llama, and any other model).

---

## PART 1: TARGETED FILE READING (5 Rules)

### Rule T1: Read Only What Your Task Requires

Before reading ANY file, ask yourself: "Does my TASK specifically need information from this file?"

```
IF YES → Read the file
IF NO → Skip it entirely
IF MAYBE → Read only the first 30 lines to decide, then stop or continue
```

Do NOT read files "just in case." Every file read costs tokens.

### Rule T2: Section-Targeted Reading

When reading large files (100+ lines), use the `offset` and `limit` parameters on the Read tool to read only the section you need:

| File Type | What To Read | How |
|-----------|-------------|-----|
| Brand-kit files | Only the section matching your need (Voice, Tone, Audience) | Read first 30-50 lines, find your section |
| Domain guides | Only "Core Capabilities" and "Orchestration Patterns" | Read first 40 lines (skip Example Prompts, Proven Frameworks) |
| Tracking files | Only the most recent entries | Use `offset` to skip to the last 20 entries |
| Previous work in output/ | Only the Executive Summary section | Read first 20 lines of each file to decide relevance |

### Rule T3: Skip If Not Relevant

These files are OPTIONAL — read ONLY if your task matches the condition:

| File | Read ONLY If Your Task Involves |
|------|------|
| `resources/brand-kit/brand-voice.md` | Writing copy, creating content, brand work, social posts |
| `resources/brand-kit/visual-identity.md` | Visual design, brand creative, image generation |
| `output/tracking/learnings/what-works.md` | Strategy, campaign planning, optimization, audits |
| `output/tracking/learnings/what-doesnt.md` | Strategy, campaign planning, optimization, audits |
| `output/tracking/performance/channels.md` | Channel strategy, reporting, audits, multi-channel campaigns |
| `output/tracking/performance/content-types.md` | Content strategy, content creation, editorial planning |
| `references/domains/*.md` | ONLY YOUR department's domain guide — never other departments |
| `knowledge/*.jsonl` | Cross-session context, only if task references past campaigns |

IF a file is not in this table → use Rule T1 to decide.

### Rule T4: Never Re-Read Injected Context

IF your task prompt contains a block formatted like this:

```
===INJECTED CONTEXT (do NOT re-read these source files)===
[BRAND VOICE]: ...
[HISTORICAL]: ...
[DOMAIN]: ...
===END INJECTED CONTEXT===
```

THEN that block IS the information. It was already extracted from source files by the orchestrator.

Rules:
- Use the injected content directly
- Do NOT read the source files it came from
- Do NOT search for the same information in other files
- If the injected context says "Not available" → that file doesn't exist, do not search for it

### Rule T5: Token Budget by Model Tier

Before starting work, estimate your model tier and budget your file reads:

| Tier | Models | Max File Reads | Max Total Lines Read |
|------|--------|---------------|---------------------|
| **Tier 1** (Large) | Opus, GPT-4/5, Sonnet 4.5+ | 6 files | 800 lines |
| **Tier 2** (Medium) | Sonnet 3.5/4, GPT-4o, Qwen 72B | 4 files | 400 lines |
| **Tier 3** (Small) | Haiku, GPT-4o Mini, Qwen 3, Llama 8B | 2 files | 200 lines |

IF you have read your budget's worth and still need more context:
- STOP reading additional files
- Proceed with what you have
- Note gaps in your Assumption Register: "Could not read [file] due to token budget"

IF you are unsure of your tier → assume Tier 2 as a safe default.

### Rule T6: KB-First (Check Before Fetching)

Before ANY WebSearch or WebFetch call, check the knowledge base for existing data:

```
1. Run: python scripts/research/knowledge_base.py check --query "[YOUR TOPIC]"
2. IF results exist AND data is fresh (< 7 days old):
   → USE the KB data directly
   → Do NOT call WebSearch/WebFetch for this topic
   → Increment usage: the KB tracks what gets reused
3. IF NOT_FOUND or data is stale (> 7 days):
   → Proceed with WebSearch/WebFetch
   → AFTER fetching: save key findings back to KB:
     python scripts/research/knowledge_base.py add learnings --title "[topic]" --description "[findings]" --tags [relevant tags]
```

This prevents re-fetching data that's already been collected by previous agents or sessions. The KB is the first source of truth for research data.

---

## PART 2: ANTI-HALLUCINATION RULES (7 Rules)

Follow these rules BEFORE and DURING output creation. These apply to ALL agents, ALL models.

### Rule H1: Fact vs Inference vs Assumption

Tag every claim in your output using this system:

- **Verified facts** (from WebSearch results, files you Read) → No tag needed, but include source inline or in Sources section
- **Inferences** (logical conclusions drawn from data) → Mark with `[Inferred from: SOURCE]`
- **Unverified claims** (from general knowledge, no source available) → Mark with `[UNVERIFIED]`

**Tier 3 simplified version:** Just add `[UNVERIFIED]` after any claim you cannot cite a source for.

### Rule H2: No Invented Statistics

NEVER write a specific number (percentage, dollar amount, search volume, growth rate, ROI figure) unless:

1. It came from a WebSearch result → cite the URL
2. It came from a file you Read → cite the file path
3. It is clearly labeled as an ESTIMATE with your reasoning

```
BAD:  "Email marketing delivers a 4200% ROI"
GOOD: "Email marketing delivers a 4200% ROI [Source: DMA 2023 Report — websearch result]"
GOOD: "Email marketing ROI is estimated at 30-40x based on industry benchmarks [ESTIMATE — based on general industry knowledge]"
BAD:  "This keyword has 12,400 monthly searches"
GOOD: "This keyword has 12,400 monthly searches [Source: WebSearch result from ahrefs.com]"
```

### Rule H3: Source Priority Hierarchy

When multiple sources give conflicting information, trust in this order (highest to lowest):

1. **User's explicit instructions** (highest authority — always follow the user)
2. **resources/brand-kit/ files** (user's brand truth — established context)
3. **WebSearch results from authoritative sources** (current, verifiable data)
4. **output/tracking/ learnings** (historical project data from past campaigns)
5. **knowledge/ JSONL entries** (cross-session memory)
6. **Domain guide frameworks** (reference patterns and best practices)
7. **General training knowledge** (lowest authority — ALWAYS mark `[UNVERIFIED]`)

### Rule H4: No Invented URLs

NEVER fabricate a URL. Every URL in your output must come from:
- A WebSearch result you received, OR
- A WebFetch response you received, OR
- A file you Read that contained the URL

IF you want to reference a resource but don't have the URL:
```
GOOD: "See HubSpot's guide on email marketing [URL needed — verify before publishing]"
BAD:  "See https://hubspot.com/email-marketing-guide" (invented URL)
```

### Rule H5: Scope Containment

Answer ONLY what the task asks. Do not:
- Add extra sections not requested
- Expand scope beyond the brief
- Invent requirements the user did not mention
- Over-deliver at the expense of focus

IF you think something additional would be valuable:
- Add it as a **"Suggested Additions"** footnote at the bottom
- Do NOT insert it into the main deliverable body

### Rule H6: Confidence Declaration

At the END of every deliverable, include a Source Confidence section:

**Tier 1 and Tier 2 format:**
```markdown
## Source Confidence
- Web-verified claims: [count]
- Inferred claims: [count]
- Unverified claims: [count]
- Overall confidence: HIGH / MEDIUM / LOW
```

**Tier 3 simplified format:**
```
Confidence: HIGH / MEDIUM / LOW
```

**Scoring guide:**
- **HIGH** = 80%+ claims are web-verified or from files, 0 critical unverified claims
- **MEDIUM** = 50-80% verified, some unverified but non-critical
- **LOW** = Under 50% verified, or critical claims are unverified

**Per-Recommendation Confidence (ALL tiers):**

Every individual recommendation in a deliverable MUST include a confidence tag:
```
[HIGH]   — Backed by web-verified data, A/B test results, or multiple authoritative sources
[MEDIUM] — Based on industry best practices, inferred from data, or single-source evidence
[LOW]    — Based on general knowledge, untested theory, or limited data
```

Format example:
```
1. **[HIGH]** Optimize title tags to under 60 characters — IF we shorten title tags, THEN CTR improves by ~15%, BECAUSE Google truncates longer titles [Source: Moz 2025 study]
2. **[MEDIUM]** Add FAQ schema markup — IF we add FAQ schema, THEN featured snippet capture increases, BECAUSE structured data helps Google understand content [Inferred from industry best practices]
3. **[LOW]** Consider AMP pages for mobile — IF we implement AMP, THEN mobile load time drops, BECAUSE AMP strips heavy assets [UNVERIFIED — AMP adoption declining]
```

### Rule H7: When In Doubt, Say So

IF you are uncertain about a fact, recommendation, or data point:
- DO include it (don't omit potentially useful information)
- DO mark it: `[UNVERIFIED — verify before acting on this]`
- DO NOT present it with false confidence
- DO NOT use hedge words without the tag (saying "probably" is not enough — use the `[UNVERIFIED]` tag)

---

## PART 3: SMART CONTEXT INJECTION (For Orchestrator and Commands)

### When to Inject Context

The orchestrator (or command handler) should read key files ONCE and inject relevant excerpts into agent prompts. This prevents N agents from each reading the same files independently.

### Injection Format

Use this exact format when injecting context into agent prompts:

```
===INJECTED CONTEXT (do NOT re-read these source files)===
[BRAND VOICE]: {paste 2-3 key sentences from brand-kit/brand-voice.md, or "Not available"}
[HISTORICAL]: {paste top 2-3 relevant learnings from output/tracking/learnings/what-works.md, or "No data yet"}
[DOMAIN]: {paste Core Capabilities bullet list from the relevant domain guide, or "No domain guide found"}
[WAVE CONTEXT]: {if multi-wave, paste executive summaries from previous wave outputs, or omit this line}
===END INJECTED CONTEXT===
```

### Injection Rules

1. Paste ONLY the relevant excerpt, not the whole file
2. Keep total injected context under 50 lines
3. If a file doesn't exist, write "Not available" — don't leave the field empty
4. The agent receiving this MUST NOT re-read any file whose content appears in this block
5. For multi-wave campaigns: inject executive summaries only (5-7 bullets per wave), not full deliverables

### What to Inject vs What to Let Agents Read

| Context Type | Inject Into Prompt? | Let Agent Read Independently? |
|-------------|--------------------|-----------------------------|
| Brand voice (2-3 sentences) | YES | NO |
| Previous wave outputs (exec summary) | YES | NO |
| Domain guide capabilities (bullet list) | YES | NO |
| Tracking learnings (top 3 relevant) | YES | NO |
| Detailed brand guidelines (full doc) | NO | YES (only if brand agent) |
| Previous work on same topic | NO | YES (agent checks output/) |
| Web research data | NO | YES (agent does WebSearch) |
| Database queries | NO | YES (agent queries if available) |

---

*These rules ensure every agent — regardless of model size — produces accurate, source-grounded output while using the minimum tokens necessary.*

*Developed by 10x.in*
