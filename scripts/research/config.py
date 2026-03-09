"""
10X Vibe Marketer — Research Module Configuration
Adapted from 10x Research-Skill by OpenAnalyst

Shared configuration for all research scripts.
"""

import os
from pathlib import Path

# Load .env file if present
ENV_FILE = Path(__file__).parent / ".env"
if ENV_FILE.exists():
    with open(ENV_FILE) as f:
        for line in f:
            line = line.strip()
            if line and not line.startswith('#') and '=' in line:
                key, value = line.split('=', 1)
                # Remove quotes if present
                value = value.strip().strip('"').strip("'")
                os.environ.setdefault(key.strip(), value)

# Base paths — project root (two levels up from scripts/research/)
BASE_DIR = Path(__file__).parent.parent.parent
DATA_DIR = BASE_DIR / "output"

# Research output directories
RESEARCH_DIR = DATA_DIR / "research"
SCRAPED_DIR = RESEARCH_DIR / "scraped"
CONSOLIDATED_DIR = RESEARCH_DIR / "consolidated"

# Content and assets
CONTENT_OUTPUT_DIR = DATA_DIR / "content"
ASSETS_DIR = DATA_DIR / "images" / "generated"

# Knowledge base
KNOWLEDGE_DIR = BASE_DIR / "knowledge"

# API Configuration
# Set your Gemini API key via environment variable
# Get your key from: https://aistudio.google.com/apikey
GEMINI_API_KEY = os.environ.get("GEMINI_API_KEY", "")

# Gemini Model for image generation
GEMINI_IMAGE_MODEL = "gemini-2.0-flash-exp"

# Default timezone
DEFAULT_TIMEZONE = "America/New_York"

# File paths
JSONL_FILES = {
    "assets": ASSETS_DIR / "assets.jsonl",
    "scraped": SCRAPED_DIR / "scraped.jsonl",
}
