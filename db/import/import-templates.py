"""
Import Canva & Figma Templates Excel into template_categories and design_templates tables.

Source: Copy of Canva & Figma Template Links.xlsx
Sheet: "Sheet1" — 1 header row + 301 data rows

Columns:
  0: 4:5 (Canva URL)
  1: 9:16 (Canva URL)
  2: 1:1 (Canva URL)
  3: Figma Files Title
  4: Figma Files Link

Auto-categorization:
  - Rows are grouped by "title rows" in col 3 (Figma Files Title).
  - A title row has a real title (not '.', not empty, not the header text).
  - All rows after a title row belong to that category until a new title appears.
  - Rows before any title go to "General Templates".

Known title -> slug mapping:
  "Top LinkedIn Ad Examples 2024"      -> linkedin-ads
  "Top 2024 Ecommerce Ad Examples"     -> ecommerce-ads
  "Top 2024 SaaS Ad Examples"          -> saas-ads
  "Free Pitch Deck Swipe Files"        -> pitch-decks
  "YC 2024 Landing Page Designs"       -> yc-landing-pages
"""

import argparse
import json
import os
import sys

import openpyxl
import psycopg2


DEFAULT_FILENAME = "Copy of Canva & Figma Template Links.xlsx"

DOWNLOADS_PATH = os.path.join(
    os.path.expanduser("~"), "Downloads", DEFAULT_FILENAME
)

TITLE_TO_SLUG = {
    "Top LinkedIn Ad Examples 2024": "linkedin-ads",
    "Top 2024 Ecommerce Ad Examples": "ecommerce-ads",
    "Top 2024 SaaS Ad Examples": "saas-ads",
    "Free Pitch Deck Swipe Files": "pitch-decks",
    "YC 2024 Landing Page Designs": "yc-landing-pages",
}

ASPECT_RATIO_USE_CASES = {
    "4:5": ["social_post", "ad_creative"],
    "9:16": ["story", "reel", "vertical_ad"],
    "1:1": ["social_post", "carousel", "ad_creative"],
}


def get_connection():
    """Create a database connection using environment variables with defaults."""
    return psycopg2.connect(
        host=os.environ.get("DB_HOST", "localhost"),
        port=int(os.environ.get("DB_PORT", "5432")),
        user=os.environ.get("DB_USER", "postgres"),
        password=os.environ.get("DB_PASSWORD", "tenx_marketer_2024"),
        dbname=os.environ.get("DB_NAME", "postgres"),
    )


def resolve_source_file(cli_path=None):
    """Resolve the source Excel file path.

    Priority:
      1. Explicit --file CLI argument
      2. Same directory as this script
      3. User's Downloads folder
    """
    if cli_path:
        if os.path.isfile(cli_path):
            return cli_path
        print(f"Error: specified file not found: {cli_path}")
        sys.exit(1)

    local_path = os.path.join(os.path.dirname(os.path.abspath(__file__)), DEFAULT_FILENAME)
    if os.path.isfile(local_path):
        return local_path

    if os.path.isfile(DOWNLOADS_PATH):
        return DOWNLOADS_PATH

    print(f"Error: source file not found in script directory or Downloads.")
    print(f"  Expected: {DEFAULT_FILENAME}")
    print(f"  Use --file to specify the path explicitly.")
    sys.exit(1)


def is_title_row(figma_title):
    """Check if a Figma Files Title value is a real group title."""
    if not figma_title:
        return False
    title = str(figma_title).strip()
    if title == "" or title == "." or title == "Figma Files Title":
        return False
    return title in TITLE_TO_SLUG


def get_category_id(cur, slug, category_cache):
    """Look up a template_categories ID by slug, using a cache."""
    if slug in category_cache:
        return category_cache[slug]
    cur.execute(
        "SELECT id FROM template_categories WHERE slug = %s;",
        (slug,),
    )
    row = cur.fetchone()
    if row:
        category_cache[slug] = row[0]
        return row[0]
    return None


def is_valid_url(value):
    """Check if a cell value looks like a valid URL."""
    if not value:
        return False
    val = str(value).strip()
    if not val or val == ".":
        return False
    return val.startswith("http://") or val.startswith("https://")


def import_templates(file_path):
    """Import design templates from the Canva & Figma Templates Excel file."""
    print(f"Opening workbook: {file_path}")
    wb = openpyxl.load_workbook(file_path, read_only=True, data_only=True)
    ws = wb["Sheet1"]

    conn = get_connection()
    cur = conn.cursor()

    # Load existing source_urls for duplicate detection
    cur.execute("SELECT source_url FROM design_templates;")
    existing_urls = {row[0] for row in cur.fetchall()}

    category_cache = {}
    current_slug = "general-templates"
    current_category_name = "General Templates"
    sequence_counters = {}  # slug -> counter for auto_title

    inserted = 0
    skipped = 0
    categories_used = set()

    for row_idx, row in enumerate(ws.iter_rows(min_row=2, values_only=True), start=1):
        # Pad row to at least 5 columns
        row_data = list(row) + [None] * max(0, 5 - len(row or []))

        canva_45 = row_data[0]
        canva_916 = row_data[1]
        canva_11 = row_data[2]
        figma_title = row_data[3]
        figma_link = row_data[4]

        # Check if this row defines a new category
        figma_title_str = str(figma_title).strip() if figma_title else ""
        if is_title_row(figma_title):
            current_slug = TITLE_TO_SLUG[figma_title_str]
            current_category_name = figma_title_str

        # Get the category ID
        category_id = get_category_id(cur, current_slug, category_cache)
        if category_id:
            categories_used.add(current_slug)

        # Determine title for this row
        row_title = None
        if figma_title_str and figma_title_str != "." and figma_title_str != "Figma Files Title":
            row_title = figma_title_str

        # Process Canva URLs (3 aspect ratios)
        canva_urls = [
            ("4:5", canva_45),
            ("9:16", canva_916),
            ("1:1", canva_11),
        ]

        for aspect_ratio, url_value in canva_urls:
            if not is_valid_url(url_value):
                continue

            source_url = str(url_value).strip()
            if source_url in existing_urls:
                skipped += 1
                continue

            # Generate auto_title
            seq_key = f"{current_slug}-{aspect_ratio}"
            sequence_counters[seq_key] = sequence_counters.get(seq_key, 0) + 1
            auto_title = f"{current_category_name} - Template #{sequence_counters[seq_key]}"

            use_cases = json.dumps(ASPECT_RATIO_USE_CASES.get(aspect_ratio, []))

            cur.execute(
                """
                INSERT INTO design_templates
                    (category_id, title, auto_title, source_platform, source_url,
                     aspect_ratio, use_cases)
                VALUES (%s, %s, %s, %s, %s, %s, %s)
                """,
                (
                    category_id,
                    row_title,
                    auto_title,
                    "canva",
                    source_url,
                    aspect_ratio,
                    use_cases,
                ),
            )
            existing_urls.add(source_url)
            inserted += 1

        # Process Figma link
        if is_valid_url(figma_link):
            source_url = str(figma_link).strip()
            if source_url not in existing_urls:
                seq_key = f"{current_slug}-figma"
                sequence_counters[seq_key] = sequence_counters.get(seq_key, 0) + 1
                auto_title = f"{current_category_name} - Template #{sequence_counters[seq_key]}"

                use_cases = json.dumps(["reference", "swipe_file"])

                cur.execute(
                    """
                    INSERT INTO design_templates
                        (category_id, title, auto_title, source_platform, source_url,
                         aspect_ratio, use_cases)
                    VALUES (%s, %s, %s, %s, %s, %s, %s)
                    """,
                    (
                        category_id,
                        row_title,
                        auto_title,
                        "figma",
                        source_url,
                        "variable",
                        use_cases,
                    ),
                )
                existing_urls.add(source_url)
                inserted += 1
            else:
                skipped += 1

        if row_idx % 50 == 0:
            print(f"Processing row {row_idx}/301...")

    conn.commit()
    print(f"\nImport complete: Imported {inserted} templates in {len(categories_used)} categories")
    print(f"  Skipped (duplicates or empty): {skipped}")

    # Dolt version control commit
    print("Committing to Dolt...")
    cur.execute("SELECT DOLT_ADD('-A');")
    cur.execute(
        "SELECT DOLT_COMMIT('-m', %s);",
        (f"Import {inserted} design templates from Canva & Figma Template Links",),
    )
    conn.commit()
    print("Dolt commit successful.")

    cur.close()
    conn.close()
    wb.close()


def main():
    parser = argparse.ArgumentParser(
        description="Import Canva & Figma Templates Excel into design_templates table."
    )
    parser.add_argument(
        "--file",
        type=str,
        default=None,
        help="Path to the Canva & Figma Template Links Excel file (overrides default lookup).",
    )
    args = parser.parse_args()

    file_path = resolve_source_file(args.file)
    import_templates(file_path)


if __name__ == "__main__":
    main()
