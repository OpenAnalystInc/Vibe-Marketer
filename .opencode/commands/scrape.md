<!-- AUTO-GENERATED from .claude/ — DO NOT EDIT DIRECTLY. Run: npm run sync:opencode -->

---
description: "Web scraping — download website assets for analysis"
---

# /scrape - Web Scraping

Scrape a website and download all its assets (HTML, images, CSS, JavaScript, videos). Uses the Python web scraper to download and organize content locally for analysis.

## Instructions

When the user runs `/scrape`, use the web scraper Python script to download website content.

### Step 1: Get URL

If no URL argument given, ask:

```
AskUserQuestion:
  question: "What URL would you like to scrape?"
  header: "Scrape Type"
  options:
    - label: "Full page scrape"
      description: "Download HTML, images, CSS, and all assets from a page"
    - label: "Images only"
      description: "Download only images from a page"
    - label: "Content extraction"
      description: "Extract text content and metadata only"
```

### Step 2: Execute Scrape

Run the scraper:
```bash
python scripts/research/web_scraper.py --url "{url}" [--images-only] [--max-images 50]
```

### Step 3: Deliver Results

Report:
- Total assets downloaded (images, CSS, JS, videos)
- Total download size
- Output folder path
- Content file path (extracted text)
- Metadata file path

### Arguments

| Argument | Example | Description |
|----------|---------|-------------|
| `{url}` | `/scrape https://example.com` | Scrape a specific URL |
| `--images-only` | `/scrape https://example.com --images-only` | Download images only |
| `--max-images {n}` | `/scrape https://example.com --max-images 20` | Limit image downloads |

### Prerequisites

Python packages: `pip install -r scripts/research/requirements.txt`

### Output Location

`output/research/scraped/{domain}_{timestamp}/`

---

*Developed by 10x.in*
