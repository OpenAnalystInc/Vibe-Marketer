#!/usr/bin/env python3
"""
10X Vibe Marketer — Image Generator
Adapted from 10x Research-Skill by OpenAnalyst

Uses the google-genai SDK for image generation with proper prompt engineering
for social media content.

Usage:
    python image_generator.py --prompt "description" --style "photorealistic" --platform "linkedin"

Setup:
    1. Get your API key from: https://aistudio.google.com/apikey
    2. Set environment variable: export GEMINI_API_KEY="your-api-key"
    3. Install: pip install google-genai pillow
"""

import argparse
import json
import os
import sys
import base64
from pathlib import Path
from datetime import datetime

# Add parent to path for imports
sys.path.insert(0, str(Path(__file__).parent))
from config import GEMINI_API_KEY, GEMINI_IMAGE_MODEL, ASSETS_DIR
from utils import generate_id, generate_timestamp, append_entry

# Platform dimensions mapping
PLATFORM_DIMENSIONS = {
    "linkedin": {"width": 1200, "height": 628, "aspect": "landscape"},
    "linkedin_carousel": {"width": 1080, "height": 1080, "aspect": "square"},
    "twitter": {"width": 1200, "height": 675, "aspect": "landscape"},
    "instagram": {"width": 1080, "height": 1080, "aspect": "square"},
    "instagram_portrait": {"width": 1080, "height": 1350, "aspect": "portrait"},
    "instagram_story": {"width": 1080, "height": 1920, "aspect": "portrait"},
    "tiktok": {"width": 1080, "height": 1920, "aspect": "portrait"},
    "facebook": {"width": 1200, "height": 630, "aspect": "landscape"},
    "pinterest": {"width": 1000, "height": 1500, "aspect": "portrait"},
    "youtube_thumbnail": {"width": 1280, "height": 720, "aspect": "landscape"},
    "default": {"width": 1024, "height": 1024, "aspect": "square"},
}

# Style prompt enhancements
STYLE_PROMPTS = {
    "photorealistic": "photorealistic, high resolution, professional photography, natural lighting, sharp focus, detailed",
    "illustration": "digital illustration, clean lines, vibrant colors, artistic style, professional artwork",
    "minimalist": "minimalist design, clean composition, simple shapes, elegant, modern aesthetic, white space",
    "3d_render": "3D render, volumetric lighting, octane render, high detail, realistic materials, professional 3D",
    "flat_design": "flat design, 2D vector style, bold colors, geometric shapes, modern graphic design",
    "abstract": "abstract art, creative composition, artistic interpretation, bold colors, contemporary art",
    "corporate": "corporate professional style, clean, business appropriate, modern, polished",
    "playful": "playful style, bright colors, fun, engaging, friendly, approachable",
    "luxury": "luxury aesthetic, elegant, sophisticated, premium feel, high-end, refined",
    "tech": "modern tech aesthetic, futuristic, digital, sleek, innovative, cutting-edge",
}


def enhance_prompt(base_prompt: str, style: str, platform: str = None) -> str:
    """Enhance the user's prompt with style and platform-specific optimizations."""

    # Get style enhancement
    style_enhancement = STYLE_PROMPTS.get(style, STYLE_PROMPTS["photorealistic"])

    # Get platform context
    platform_context = ""
    if platform:
        dims = PLATFORM_DIMENSIONS.get(platform, PLATFORM_DIMENSIONS["default"])
        if dims["aspect"] == "square":
            platform_context = "Compose for a square format with balanced, centered composition."
        elif dims["aspect"] == "portrait":
            platform_context = "Compose for vertical/portrait format with strong vertical elements."
        else:
            platform_context = "Compose for horizontal/landscape format with wide composition."

    # Build enhanced prompt
    enhanced = f"""Create a high-quality image: {base_prompt}

Style requirements: {style_enhancement}

{platform_context}

The image should be visually striking, professionally composed, and suitable for social media marketing. Ensure excellent lighting, clear subject focus, and brand-appropriate aesthetics."""

    return enhanced


def generate_image(
    prompt: str,
    style: str = "photorealistic",
    platform: str = None,
    client_id: str = None,
    output_dir: str = None
) -> dict:
    """
    Generate an image using Google Gemini.

    Args:
        prompt: Image description
        style: Visual style (photorealistic, illustration, minimalist, etc.)
        platform: Target platform for dimension optimization
        client_id: Client identifier for organization
        output_dir: Output directory path

    Returns:
        Dict with asset info or error
    """

    # Check for API key
    if not GEMINI_API_KEY:
        return {
            "success": False,
            "error": "GEMINI_API_KEY environment variable not set.\n\nSetup:\n1. Get your key from: https://aistudio.google.com/apikey\n2. Add to scripts/research/.env: GEMINI_API_KEY=\"your-api-key\""
        }

    try:
        from google import genai
        from google.genai import types
    except ImportError:
        return {
            "success": False,
            "error": "google-genai package not installed.\n\nRun: pip install -r scripts/research/requirements.txt"
        }

    # Prepare output directory
    if output_dir:
        out_path = Path(output_dir)
    elif client_id:
        out_path = ASSETS_DIR / client_id
    else:
        out_path = ASSETS_DIR / "general"

    out_path.mkdir(parents=True, exist_ok=True)

    # Enhance prompt for better results
    enhanced_prompt = enhance_prompt(prompt, style, platform)

    try:
        # Initialize Gemini client
        client = genai.Client(api_key=GEMINI_API_KEY)

        image_data = None
        caption = None

        # Try Imagen 4 first (dedicated image model with separate quota)
        try:
            response = client.models.generate_images(
                model="imagen-4.0-fast-generate-001",
                prompt=enhanced_prompt,
                config=types.GenerateImagesConfig(
                    number_of_images=1,
                )
            )
            if response.generated_images:
                image_data = response.generated_images[0].image.image_bytes
                caption = "Generated with Imagen 4"
        except Exception:
            # Fall back to Gemini multimodal
            response = client.models.generate_content(
                model=GEMINI_IMAGE_MODEL,
                contents=enhanced_prompt,
                config=types.GenerateContentConfig(
                    response_modalities=["IMAGE", "TEXT"]
                )
            )

            for part in response.candidates[0].content.parts:
                if hasattr(part, 'inline_data') and part.inline_data:
                    image_data = part.inline_data.data
                elif hasattr(part, 'text') and part.text:
                    caption = part.text

        if not image_data:
            return {
                "success": False,
                "error": "No image generated in response. Try a different prompt."
            }

        # Decode and save image
        asset_id = generate_id("asset")
        filename = f"{asset_id}.png"
        filepath = out_path / filename

        # Decode base64 image data
        if isinstance(image_data, str):
            image_bytes = base64.b64decode(image_data)
        else:
            image_bytes = image_data

        with open(filepath, 'wb') as f:
            f.write(image_bytes)

        # Get dimensions
        dims = PLATFORM_DIMENSIONS.get(platform, PLATFORM_DIMENSIONS["default"])
        dimensions = f"{dims['width']}x{dims['height']}"

        # Create asset entry
        asset_entry = {
            "id": asset_id,
            "created_at": generate_timestamp(),
            "client_id": client_id,
            "type": "image",
            "filename": filename,
            "filepath": str(filepath),
            "source": "gemini",
            "prompt": prompt,
            "enhanced_prompt": enhanced_prompt,
            "style": style,
            "platform": platform,
            "dimensions": dimensions,
            "file_size": f"{len(image_bytes) // 1024}KB",
            "caption": caption,
            "tags": [],
            "used_in_posts": [],
            "status": "active"
        }

        # Log to assets.jsonl
        assets_file = ASSETS_DIR / "assets.jsonl"
        append_entry(assets_file, asset_entry)

        return {
            "success": True,
            "asset_id": asset_id,
            "filepath": str(filepath),
            "filename": filename,
            "dimensions": dimensions,
            "style": style,
            "caption": caption,
            "message": f"Image saved to {filepath}"
        }

    except Exception as e:
        error_msg = str(e)

        # Provide helpful error messages
        if "API_KEY" in error_msg or "401" in error_msg:
            error_msg = "Invalid API key. Please check your GEMINI_API_KEY."
        elif "quota" in error_msg.lower() or "429" in error_msg:
            error_msg = "API quota exceeded. Please wait or check your quota at https://aistudio.google.com"
        elif "safety" in error_msg.lower():
            error_msg = "Content blocked by safety filters. Try a different prompt."

        return {
            "success": False,
            "error": f"Image generation failed: {error_msg}"
        }


def main():
    parser = argparse.ArgumentParser(
        description="Generate images using Google Gemini",
        formatter_class=argparse.RawDescriptionHelpFormatter,
        epilog="""
Examples:
  python image_generator.py --prompt "modern office workspace" --platform linkedin
  python image_generator.py --prompt "team collaboration" --style illustration --client acme
  python image_generator.py --prompt "AI technology concept" --style tech --platform instagram

Styles available:
  photorealistic, illustration, minimalist, 3d_render, flat_design,
  abstract, corporate, playful, luxury, tech

Platforms available:
  linkedin, linkedin_carousel, twitter, instagram, instagram_portrait,
  instagram_story, tiktok, facebook, pinterest, youtube_thumbnail
        """
    )
    parser.add_argument("--prompt", required=True, help="Image description")
    parser.add_argument("--style", default="photorealistic",
                       choices=list(STYLE_PROMPTS.keys()),
                       help="Visual style for the image")
    parser.add_argument("--platform", choices=list(PLATFORM_DIMENSIONS.keys()),
                       help="Target platform for dimension optimization")
    parser.add_argument("--client", help="Client ID for organization")
    parser.add_argument("--output", help="Output directory path")

    args = parser.parse_args()

    result = generate_image(
        prompt=args.prompt,
        style=args.style,
        platform=args.platform,
        client_id=args.client,
        output_dir=args.output
    )

    print(json.dumps(result, indent=2))
    sys.exit(0 if result.get("success") else 1)


if __name__ == "__main__":
    main()
