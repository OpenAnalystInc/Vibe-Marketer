#!/usr/bin/env python3
"""
10X Vibe Marketer — Web Scraper
Adapted from 10x Research-Skill by OpenAnalyst

Scrapes a website and downloads:
- HTML content
- Images (jpg, png, gif, webp, svg)
- CSS files
- JavaScript files
- Videos (if found)

Usage:
    python web_scraper.py --url "https://example.com" --depth 1
    python web_scraper.py --url "https://example.com/page" --images-only
    python web_scraper.py --url "https://example.com" --output ./custom-folder

Setup:
    pip install requests beautifulsoup4 pillow
"""

import argparse
import json
import os
import re
import sys
import hashlib
from pathlib import Path
from datetime import datetime
from urllib.parse import urljoin, urlparse, unquote
import mimetypes

# Add parent to path for imports
sys.path.insert(0, str(Path(__file__).parent))
from config import BASE_DIR, SCRAPED_DIR
from utils import generate_id, generate_timestamp, append_entry

# Supported file extensions
IMAGE_EXTENSIONS = {'.jpg', '.jpeg', '.png', '.gif', '.webp', '.svg', '.ico', '.bmp', '.tiff'}
VIDEO_EXTENSIONS = {'.mp4', '.webm', '.mov', '.avi', '.mkv'}
AUDIO_EXTENSIONS = {'.mp3', '.wav', '.ogg', '.m4a'}
DOC_EXTENSIONS = {'.pdf', '.doc', '.docx', '.xls', '.xlsx', '.ppt', '.pptx'}
STYLE_EXTENSIONS = {'.css'}
SCRIPT_EXTENSIONS = {'.js'}


def sanitize_folder_name(url: str) -> str:
    """Create a safe folder name from URL."""
    parsed = urlparse(url)
    domain = parsed.netloc.replace('www.', '')
    path = parsed.path.strip('/').replace('/', '_')

    # Clean up the name
    name = f"{domain}_{path}" if path else domain
    name = re.sub(r'[^\w\-_.]', '_', name)
    name = re.sub(r'_+', '_', name)

    # Add timestamp for uniqueness
    timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")
    return f"{name}_{timestamp}"


def get_file_extension(url: str, content_type: str = None) -> str:
    """Determine file extension from URL or content type."""
    parsed = urlparse(url)
    path = unquote(parsed.path)

    # Try to get from URL
    ext = Path(path).suffix.lower()
    if ext:
        return ext

    # Try from content type
    if content_type:
        ext = mimetypes.guess_extension(content_type.split(';')[0].strip())
        if ext:
            return ext

    return ''


def download_file(url: str, session, timeout: int = 30) -> tuple:
    """Download a file and return (content, content_type, success)."""
    try:
        response = session.get(url, timeout=timeout, stream=True)
        response.raise_for_status()

        content_type = response.headers.get('content-type', '')
        content = response.content

        return content, content_type, True
    except Exception as e:
        return None, str(e), False


def extract_urls_from_html(html: str, base_url: str) -> dict:
    """Extract all URLs from HTML content."""
    try:
        from bs4 import BeautifulSoup
    except ImportError:
        return {"error": "beautifulsoup4 not installed"}

    soup = BeautifulSoup(html, 'html.parser')

    urls = {
        'images': set(),
        'stylesheets': set(),
        'scripts': set(),
        'videos': set(),
        'audio': set(),
        'links': set(),
        'other': set()
    }

    # Images
    for img in soup.find_all('img'):
        src = img.get('src') or img.get('data-src') or img.get('data-lazy-src')
        if src:
            urls['images'].add(urljoin(base_url, src))

        # Also check srcset
        srcset = img.get('srcset')
        if srcset:
            for item in srcset.split(','):
                src = item.strip().split()[0]
                if src:
                    urls['images'].add(urljoin(base_url, src))

    # Background images in style attributes
    for elem in soup.find_all(style=True):
        style = elem.get('style', '')
        bg_urls = re.findall(r'url\(["\']?([^"\')\s]+)["\']?\)', style)
        for bg_url in bg_urls:
            urls['images'].add(urljoin(base_url, bg_url))

    # Picture sources
    for source in soup.find_all('source'):
        src = source.get('srcset') or source.get('src')
        if src:
            for item in src.split(','):
                url = item.strip().split()[0]
                if url:
                    urls['images'].add(urljoin(base_url, url))

    # CSS files
    for link in soup.find_all('link', rel='stylesheet'):
        href = link.get('href')
        if href:
            urls['stylesheets'].add(urljoin(base_url, href))

    # JavaScript files
    for script in soup.find_all('script', src=True):
        src = script.get('src')
        if src:
            urls['scripts'].add(urljoin(base_url, src))

    # Videos
    for video in soup.find_all('video'):
        src = video.get('src')
        if src:
            urls['videos'].add(urljoin(base_url, src))
        for source in video.find_all('source'):
            src = source.get('src')
            if src:
                urls['videos'].add(urljoin(base_url, src))

    # Audio
    for audio in soup.find_all('audio'):
        src = audio.get('src')
        if src:
            urls['audio'].add(urljoin(base_url, src))
        for source in audio.find_all('source'):
            src = source.get('src')
            if src:
                urls['audio'].add(urljoin(base_url, src))

    # Links (for crawling)
    for a in soup.find_all('a', href=True):
        href = a.get('href')
        if href and not href.startswith(('#', 'javascript:', 'mailto:', 'tel:')):
            urls['links'].add(urljoin(base_url, href))

    # Convert sets to lists
    return {k: list(v) for k, v in urls.items()}


def extract_urls_from_css(css: str, base_url: str) -> list:
    """Extract image URLs from CSS content."""
    urls = set()

    # Find url() references
    url_pattern = re.findall(r'url\(["\']?([^"\')\s]+)["\']?\)', css)
    for url in url_pattern:
        if not url.startswith('data:'):
            urls.add(urljoin(base_url, url))

    return list(urls)


def scrape_website(
    url: str,
    output_dir: str = None,
    images_only: bool = False,
    include_css: bool = True,
    include_js: bool = False,
    depth: int = 0,
    max_images: int = 100
) -> dict:
    """
    Scrape a website and download all assets.

    Args:
        url: Website URL to scrape
        output_dir: Custom output directory
        images_only: Only download images
        include_css: Download CSS files
        include_js: Download JavaScript files
        depth: How many levels deep to crawl (0 = just this page)
        max_images: Maximum number of images to download

    Returns:
        Dict with scrape results
    """
    try:
        import requests
        from bs4 import BeautifulSoup
    except ImportError:
        return {
            "success": False,
            "error": "Required packages not installed.\n\nRun: pip install -r scripts/research/requirements.txt"
        }

    # Create session with headers
    session = requests.Session()
    session.headers.update({
        'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36',
        'Accept': 'text/html,application/xhtml+xml,application/xml;q=0.9,image/webp,*/*;q=0.8',
        'Accept-Language': 'en-US,en;q=0.5',
    })

    # Create output directory
    folder_name = sanitize_folder_name(url)
    if output_dir:
        base_path = Path(output_dir)
    else:
        base_path = SCRAPED_DIR / folder_name

    base_path.mkdir(parents=True, exist_ok=True)

    # Create subdirectories
    dirs = {
        'images': base_path / 'images',
        'css': base_path / 'css',
        'js': base_path / 'js',
        'videos': base_path / 'videos',
        'audio': base_path / 'audio',
        'html': base_path / 'html',
    }

    for d in dirs.values():
        d.mkdir(exist_ok=True)

    results = {
        'url': url,
        'folder': str(base_path),
        'downloaded': {
            'html': [],
            'images': [],
            'css': [],
            'js': [],
            'videos': [],
            'audio': [],
        },
        'failed': [],
        'total_size': 0
    }

    # Download main page
    print(f"Fetching: {url}")
    content, content_type, success = download_file(url, session)

    if not success:
        return {
            "success": False,
            "error": f"Failed to fetch URL: {content_type}"
        }

    # Save HTML
    html_file = dirs['html'] / 'index.html'
    html_file.write_bytes(content)
    results['downloaded']['html'].append(str(html_file))
    results['total_size'] += len(content)

    # Parse HTML and extract URLs
    html_text = content.decode('utf-8', errors='ignore')
    extracted = extract_urls_from_html(html_text, url)

    # Also extract text content
    soup = BeautifulSoup(html_text, 'html.parser')

    # Remove script and style elements
    for element in soup(['script', 'style', 'nav', 'footer', 'header']):
        element.decompose()

    text_content = soup.get_text(separator='\n', strip=True)
    text_file = base_path / 'content.txt'
    text_file.write_text(text_content, encoding='utf-8')

    # Save metadata
    metadata = {
        'url': url,
        'scraped_at': generate_timestamp(),
        'title': soup.title.string if soup.title else '',
        'description': '',
        'extracted_urls': {k: len(v) for k, v in extracted.items()},
    }

    # Get meta description
    meta_desc = soup.find('meta', attrs={'name': 'description'})
    if meta_desc:
        metadata['description'] = meta_desc.get('content', '')

    # Download images
    print(f"Found {len(extracted['images'])} images")
    image_count = 0

    for img_url in extracted['images']:
        if image_count >= max_images:
            print(f"Reached max images limit ({max_images})")
            break

        try:
            print(f"  Downloading: {img_url[:80]}...")
            img_content, img_type, img_success = download_file(img_url, session, timeout=15)

            if img_success and img_content:
                ext = get_file_extension(img_url, img_type)
                if not ext or ext not in IMAGE_EXTENSIONS:
                    ext = '.jpg'

                # Create filename from URL hash
                filename = hashlib.md5(img_url.encode()).hexdigest()[:12] + ext
                filepath = dirs['images'] / filename

                filepath.write_bytes(img_content)
                results['downloaded']['images'].append({
                    'url': img_url,
                    'file': str(filepath),
                    'size': len(img_content)
                })
                results['total_size'] += len(img_content)
                image_count += 1
            else:
                results['failed'].append({'url': img_url, 'error': img_type})
        except Exception as e:
            results['failed'].append({'url': img_url, 'error': str(e)})

    # Download CSS if requested
    if include_css and not images_only:
        print(f"Found {len(extracted['stylesheets'])} stylesheets")
        for css_url in extracted['stylesheets']:
            try:
                css_content, css_type, css_success = download_file(css_url, session)

                if css_success and css_content:
                    filename = hashlib.md5(css_url.encode()).hexdigest()[:12] + '.css'
                    filepath = dirs['css'] / filename
                    filepath.write_bytes(css_content)
                    results['downloaded']['css'].append(str(filepath))
                    results['total_size'] += len(css_content)

                    # Extract images from CSS
                    css_text = css_content.decode('utf-8', errors='ignore')
                    css_images = extract_urls_from_css(css_text, css_url)
                    extracted['images'].extend(css_images)
            except Exception as e:
                results['failed'].append({'url': css_url, 'error': str(e)})

    # Download JS if requested
    if include_js and not images_only:
        print(f"Found {len(extracted['scripts'])} scripts")
        for js_url in extracted['scripts']:
            try:
                js_content, js_type, js_success = download_file(js_url, session)

                if js_success and js_content:
                    filename = hashlib.md5(js_url.encode()).hexdigest()[:12] + '.js'
                    filepath = dirs['js'] / filename
                    filepath.write_bytes(js_content)
                    results['downloaded']['js'].append(str(filepath))
                    results['total_size'] += len(js_content)
            except Exception as e:
                results['failed'].append({'url': js_url, 'error': str(e)})

    # Download videos
    if not images_only:
        for video_url in extracted['videos']:
            try:
                print(f"  Downloading video: {video_url[:60]}...")
                video_content, video_type, video_success = download_file(video_url, session, timeout=60)

                if video_success and video_content:
                    ext = get_file_extension(video_url, video_type)
                    if not ext:
                        ext = '.mp4'

                    filename = hashlib.md5(video_url.encode()).hexdigest()[:12] + ext
                    filepath = dirs['videos'] / filename
                    filepath.write_bytes(video_content)
                    results['downloaded']['videos'].append({
                        'url': video_url,
                        'file': str(filepath),
                        'size': len(video_content)
                    })
                    results['total_size'] += len(video_content)
            except Exception as e:
                results['failed'].append({'url': video_url, 'error': str(e)})

    # Save metadata
    metadata['results'] = {
        'images': len(results['downloaded']['images']),
        'css': len(results['downloaded']['css']),
        'js': len(results['downloaded']['js']),
        'videos': len(results['downloaded']['videos']),
        'failed': len(results['failed']),
        'total_size_kb': results['total_size'] // 1024
    }

    metadata_file = base_path / 'metadata.json'
    metadata_file.write_text(json.dumps(metadata, indent=2), encoding='utf-8')

    # Log to scraped.jsonl
    scrape_entry = {
        'id': generate_id('scrape'),
        'url': url,
        'folder': str(base_path),
        'scraped_at': generate_timestamp(),
        'images_count': len(results['downloaded']['images']),
        'total_size_kb': results['total_size'] // 1024,
        'title': metadata['title'],
    }

    scraped_log = SCRAPED_DIR / 'scraped.jsonl'
    append_entry(scraped_log, scrape_entry)

    return {
        'success': True,
        'url': url,
        'folder': str(base_path),
        'title': metadata['title'],
        'images_downloaded': len(results['downloaded']['images']),
        'css_downloaded': len(results['downloaded']['css']),
        'js_downloaded': len(results['downloaded']['js']),
        'videos_downloaded': len(results['downloaded']['videos']),
        'failed_downloads': len(results['failed']),
        'total_size': f"{results['total_size'] // 1024} KB",
        'content_file': str(text_file),
        'metadata_file': str(metadata_file)
    }


def main():
    parser = argparse.ArgumentParser(
        description="Scrape website and download all assets",
        formatter_class=argparse.RawDescriptionHelpFormatter,
        epilog="""
Examples:
  python web_scraper.py --url "https://example.com"
  python web_scraper.py --url "https://example.com/blog" --images-only
  python web_scraper.py --url "https://example.com" --max-images 50
  python web_scraper.py --url "https://example.com" --include-js

Output Structure:
  output/research/scraped/[domain]_[timestamp]/
    +-- content.txt       # Extracted text content
    +-- metadata.json     # Page metadata
    +-- html/
    |   +-- index.html    # Original HTML
    +-- images/           # Downloaded images
    +-- css/              # Stylesheets
    +-- js/               # JavaScript (if --include-js)
    +-- videos/           # Videos (if found)
        """
    )
    parser.add_argument("--url", required=True, help="URL to scrape")
    parser.add_argument("--output", help="Custom output directory")
    parser.add_argument("--images-only", action="store_true", help="Only download images")
    parser.add_argument("--include-js", action="store_true", help="Also download JavaScript files")
    parser.add_argument("--no-css", action="store_true", help="Skip CSS files")
    parser.add_argument("--max-images", type=int, default=100, help="Maximum images to download (default: 100)")

    args = parser.parse_args()

    result = scrape_website(
        url=args.url,
        output_dir=args.output,
        images_only=args.images_only,
        include_css=not args.no_css,
        include_js=args.include_js,
        max_images=args.max_images
    )

    print(json.dumps(result, indent=2))
    sys.exit(0 if result.get('success') else 1)


if __name__ == "__main__":
    main()
