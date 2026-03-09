# SEO Audit Report - Sample Output

**Client/Website:** www.acmewidgets.com
**Date:** 2026-02-06
**Prepared by:** 10X Vibe Marketer - SEO Specialist Agent

> **Note:** This is a sample output demonstrating what the SEO Specialist agent produces. Data is illustrative.

---

## Executive Summary

Acme Widgets' website shows moderate SEO health with a score of 62/100. The site has solid domain authority (DA 38) and a growing backlink profile, but is held back by significant technical issues and missed on-page optimization opportunities. Core Web Vitals fail on mobile for 60% of key pages, and 34 pages have missing or duplicate meta descriptions.

The biggest quick win is fixing the 12 broken internal links and updating title tags on the top 20 traffic pages -- these changes alone could drive a 15-20% improvement in organic click-through rates within 30 days.

**Overall SEO Health Score:** 62/100

| Category | Score | Status |
|----------|-------|--------|
| Technical SEO | 55/100 | Needs Work |
| On-Page SEO | 60/100 | Needs Work |
| Off-Page SEO | 72/100 | Good |
| Content Quality | 58/100 | Needs Work |
| Keyword Strategy | 65/100 | Needs Work |

---

## Technical SEO

### Crawlability & Indexation

| Check | Status | Details |
|-------|--------|---------|
| robots.txt | Pass | Properly configured, no unintended blocks |
| XML Sitemap | Fail | Sitemap includes 45 404 pages and 12 redirected URLs |
| Crawl errors | 67 errors | 45 404s, 12 redirect chains, 10 server errors |
| Indexed pages | 234 of 312 | 78 pages not indexed (thin content or noindex tags) |
| Canonical tags | Fail | 23 pages missing canonical tags, 8 with self-referencing errors |
| Duplicate content | 15 issues | 15 pages with substantially similar content (product variations) |

### Site Speed & Core Web Vitals

| Metric | Mobile | Desktop | Target | Status |
|--------|--------|---------|--------|--------|
| LCP | 4.2s | 2.1s | < 2.5s | Fail (mobile) |
| FID | 180ms | 45ms | < 100ms | Fail (mobile) |
| CLS | 0.18 | 0.05 | < 0.1 | Fail (mobile) |
| Page Load Time | 5.8s | 2.9s | < 3s | Fail (mobile) |

**Root Cause:** Unoptimized hero images (average 1.2MB), render-blocking JavaScript (3 third-party scripts), and no lazy loading on below-fold images.

### Mobile Usability

| Check | Status | Details |
|-------|--------|---------|
| Mobile-friendly test | Pass | Overall mobile-friendly |
| Viewport configuration | Pass | Properly set |
| Tap target sizing | Fail | 8 pages have tap targets too close together (navigation menu) |
| Font readability | Pass | Base font 16px, adequate contrast |

---

## On-Page SEO

### Title Tags - Top Pages

| Page | Current Title | Length | Issues |
|------|--------------|--------|--------|
| Homepage | Acme Widgets | 13 chars | Too short, no value proposition |
| /products | Products - Acme | 15 chars | Generic, no keywords |
| /blog/widget-guide | The Complete Guide to Widgets in 2026 | 37 chars | Good |
| /about | About Us | 8 chars | Too short, no brand or keywords |
| /pricing | Pricing | 7 chars | Too short |

**Issues Found:** 20 pages with titles under 30 characters, 8 pages with duplicate titles, 5 pages missing titles entirely.

### Meta Descriptions

**Issues Found:** 34 pages with missing meta descriptions, 12 pages with duplicate descriptions, 15 pages with descriptions over 160 characters.

### Internal Linking

- Total internal links: 1,847
- Orphan pages: 23 (no internal links pointing to them)
- Pages with excessive links: 2 (footer has 120+ links)
- Broken internal links: 12

---

## Keyword Analysis

### Current Rankings (Top Performers)

| Keyword | Position | Volume | URL | Trend |
|---------|----------|--------|-----|-------|
| acme widgets | #1 | 1,200/mo | / | Stable |
| industrial widgets | #8 | 3,400/mo | /products | Up +3 |
| widget sizing guide | #4 | 890/mo | /blog/widget-guide | Up +2 |
| custom widgets | #15 | 2,100/mo | /custom | Down -4 |
| widget manufacturer | #22 | 4,500/mo | /about | Stable |

### Quick Win Keywords (Positions 4-15)

| Keyword | Current Pos. | Volume | Action |
|---------|-------------|--------|--------|
| industrial widgets | #8 | 3,400/mo | Optimize title tag + add internal links |
| widget sizing guide | #4 | 890/mo | Add FAQ schema + update content |
| best widget brands | #11 | 1,600/mo | Create dedicated comparison page |
| widget installation | #14 | 2,200/mo | Expand existing thin page to full guide |

---

## Action Items

### Critical (Fix Immediately)

| # | Issue | Impact | Effort |
|---|-------|--------|--------|
| 1 | Fix 12 broken internal links | High | Low |
| 2 | Clean sitemap (remove 404s and redirects) | High | Low |
| 3 | Add missing canonical tags to 23 pages | High | Low |

### High Priority (Fix This Month)

| # | Issue | Impact | Effort |
|---|-------|--------|--------|
| 1 | Optimize Core Web Vitals on mobile (images, JS) | High | Medium |
| 2 | Rewrite title tags for top 20 pages | High | Low |
| 3 | Write meta descriptions for 34 pages | Medium | Low |
| 4 | Fix duplicate content on 15 product variation pages | High | Medium |

### Quick Wins (Top 10)

| # | Action | Expected Impact | Timeline |
|---|--------|----------------|----------|
| 1 | Fix 12 broken internal links | Improved crawl efficiency | This week |
| 2 | Rewrite homepage title tag | 15-25% CTR improvement | This week |
| 3 | Add meta descriptions to top 10 traffic pages | 10-15% CTR improvement | This week |
| 4 | Compress hero images (1.2MB to ~200KB) | 1-2s LCP improvement | This week |
| 5 | Add FAQ schema to widget sizing guide | Featured snippet opportunity | This week |
| 6 | Internal link to 23 orphan pages | Improved indexation | This week |
| 7 | Remove render-blocking third-party JS | FID improvement | Next week |
| 8 | Implement lazy loading on images | Page speed improvement | Next week |
| 9 | Optimize "custom widgets" page title + content | Recover lost rankings | Next week |
| 10 | Create "best widget brands" comparison page | New keyword #11 to top 5 | Next week |

---

## Next Steps

1. Implement the 10 quick wins this week to capture immediate gains.
2. Schedule a technical sprint to fix Core Web Vitals (biggest systemic issue).
3. Re-audit in 90 days to measure progress against the 62/100 baseline.

**Recommended follow-up:** Run `/campaign content-calendar` to build a content plan targeting the keyword gaps identified.

---

*Developed by 10x.in*
