<!-- AUTO-GENERATED from .claude/ — DO NOT EDIT DIRECTLY. Run: npm run sync:opencode -->

---
description: "Generate marketing images with Gemini AI"
---

# /image-gen - AI Image Generation

Generate marketing images using Google Gemini AI. Supports 10 visual styles and 11 platform-optimized dimensions. Images are saved locally and logged to the asset registry.

## Instructions

When the user runs `/image-gen`, use the Gemini image generator to create images.

### Step 1: Get Image Description

If no prompt argument given, ask:

```
AskUserQuestion:
  question: "What image would you like to generate?"
  header: "Image Type"
  options:
    - label: "Social media post image"
      description: "Platform-optimized image for LinkedIn, Instagram, Twitter, etc."
    - label: "Blog/article header"
      description: "Wide-format header image for blog posts or articles"
    - label: "Ad creative"
      description: "Eye-catching image for paid advertising campaigns"
    - label: "Brand visual"
      description: "Brand-aligned visual for marketing materials"
```

### Step 2: Choose Style

```
AskUserQuestion:
  question: "What visual style?"
  header: "Style"
  options:
    - label: "Photorealistic (Recommended)"
      description: "Professional photography look — natural, high-res, detailed"
    - label: "Illustration"
      description: "Digital illustration — clean lines, vibrant colors"
    - label: "Minimalist"
      description: "Clean, simple, elegant — lots of white space"
    - label: "Corporate"
      description: "Business-appropriate — polished, professional, modern"
```

### Step 3: Choose Platform

```
AskUserQuestion:
  question: "Which platform is this for? (Optimizes dimensions)"
  header: "Platform"
  options:
    - label: "LinkedIn (1200x628)"
      description: "Landscape format for LinkedIn posts"
    - label: "Instagram (1080x1080)"
      description: "Square format for Instagram feed"
    - label: "Twitter (1200x675)"
      description: "Landscape format for Twitter/X posts"
    - label: "Default (1024x1024)"
      description: "General-purpose square image"
```

### Step 4: Generate Image

```bash
python scripts/research/image_generator.py --prompt "{description}" --style "{style}" --platform "{platform}"
```

### Step 5: Deliver Result

Report:
- Generated image file path
- Dimensions
- Style used
- Asset ID (for future reference)

### Arguments

| Argument | Example | Description |
|----------|---------|-------------|
| `{prompt}` | `/image-gen modern office workspace` | Generate with default settings |
| `--style {style}` | `/image-gen sunset --style illustration` | Specify visual style |
| `--platform {platform}` | `/image-gen team photo --platform linkedin` | Optimize for platform |

### Available Styles

photorealistic, illustration, minimalist, 3d_render, flat_design, abstract, corporate, playful, luxury, tech

### Available Platforms

linkedin, linkedin_carousel, twitter, instagram, instagram_portrait, instagram_story, tiktok, facebook, pinterest, youtube_thumbnail

### Prerequisites

1. Gemini API key: Get from https://aistudio.google.com/apikey
2. Add to `scripts/research/.env`: `GEMINI_API_KEY="your-key"`
3. Python packages: `pip install -r scripts/research/requirements.txt`

### Output Location

`output/images/generated/`

---

*Developed by 10x.in*
