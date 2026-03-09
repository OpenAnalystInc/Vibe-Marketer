"""
Import Scrapbook Bundle Excel into the marketing_tactics table.

Source: Scrapbook_Bundle_All_Rights_Reserved_Scrapbook_2024.2024-9-23 (1) (1).xlsx
Sheet: "Airtable Extractor" — 1 header row + 216 data rows

Column mapping:
  0: Tactic           -> tactic_name
  1: Description/Hypothesis -> description (also hypothesis)
  2: Image            -> image_urls (JSONB array, comma-split)
  3: Tactic Type      -> tactic_type ('Traffic' or 'Conversion')
  4: Page Type (if Conversion) -> page_type
  5: Tags             -> tags (JSONB array, comma-split, trimmed)
  6: Effort           -> effort_level ('Low', 'Medium', 'High')
  7: Dev needed       -> dev_needed (boolean)
"""

import argparse
import json
import os
import sys

import openpyxl
import psycopg2


DEFAULT_FILENAME = "Scrapbook_Bundle_All_Rights_Reserved_Scrapbook_2024.2024-9-23 (1) (1).xlsx"

DOWNLOADS_PATH = os.path.join(
    os.path.expanduser("~"), "Downloads", DEFAULT_FILENAME
)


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


def parse_image_urls(raw_value):
    """Parse image URLs from a cell value into a JSON array."""
    if not raw_value:
        return json.dumps([])
    urls = [u.strip() for u in str(raw_value).split(",") if u.strip()]
    return json.dumps(urls)


def parse_tags(raw_value):
    """Parse tags from a cell value into a JSON array."""
    if not raw_value:
        return json.dumps([])
    tags = [t.strip() for t in str(raw_value).split(",") if t.strip()]
    return json.dumps(tags)


def normalize_effort(raw_value):
    """Normalize effort level: 'Moderate' -> 'Medium'."""
    if not raw_value:
        return None
    effort = str(raw_value).strip()
    if effort.lower() == "moderate":
        return "Medium"
    return effort


def parse_dev_needed(raw_value):
    """Convert Yes/No to boolean."""
    if not raw_value:
        return None
    val = str(raw_value).strip().lower()
    if val in ("yes", "true", "1"):
        return True
    if val in ("no", "false", "0"):
        return False
    return None


def import_scrapbook(file_path):
    """Import marketing tactics from the Scrapbook Bundle Excel file."""
    print(f"Opening workbook: {file_path}")
    wb = openpyxl.load_workbook(file_path, read_only=True, data_only=True)
    ws = wb["Airtable Extractor"]

    conn = get_connection()
    cur = conn.cursor()

    # Check for existing tactics to handle duplicates
    cur.execute("SELECT tactic_name FROM marketing_tactics;")
    existing = {row[0] for row in cur.fetchall()}

    inserted = 0
    skipped = 0
    total = 0

    for row_idx, row in enumerate(ws.iter_rows(min_row=2, values_only=True), start=1):
        total += 1

        tactic_name = str(row[0]).strip() if row[0] else None
        if not tactic_name:
            skipped += 1
            continue

        if tactic_name in existing:
            skipped += 1
            print(f"  Skipped (duplicate): {tactic_name}")
            continue

        description = str(row[1]).strip() if row[1] else None
        image_urls = parse_image_urls(row[2] if len(row) > 2 else None)
        tactic_type = str(row[3]).strip() if (len(row) > 3 and row[3]) else None
        page_type = str(row[4]).strip() if (len(row) > 4 and row[4]) else None
        tags = parse_tags(row[5] if len(row) > 5 else None)
        effort_level = normalize_effort(row[6] if len(row) > 6 else None)
        dev_needed = parse_dev_needed(row[7] if len(row) > 7 else None)

        cur.execute(
            """
            INSERT INTO marketing_tactics
                (tactic_name, description, hypothesis, image_urls, tactic_type,
                 page_type, tags, effort_level, dev_needed)
            VALUES (%s, %s, %s, %s, %s, %s, %s, %s, %s)
            """,
            (
                tactic_name,
                description,
                description,  # hypothesis is the same as description
                image_urls,
                tactic_type,
                page_type,
                tags,
                effort_level,
                dev_needed,
            ),
        )
        existing.add(tactic_name)
        inserted += 1

        if inserted % 25 == 0 or inserted == 216:
            print(f"Imported {inserted}/216 tactics")

    conn.commit()
    print(f"\nImport complete: {inserted} inserted, {skipped} skipped, {total} rows processed.")

    # Dolt version control commit
    print("Committing to Dolt...")
    cur.execute("SELECT DOLT_ADD('-A');")
    cur.execute(
        "SELECT DOLT_COMMIT('-m', %s);",
        ("Import 216 marketing tactics from Scrapbook Bundle",),
    )
    conn.commit()
    print("Dolt commit successful.")

    cur.close()
    conn.close()
    wb.close()


def main():
    parser = argparse.ArgumentParser(
        description="Import Scrapbook Bundle Excel into marketing_tactics table."
    )
    parser.add_argument(
        "--file",
        type=str,
        default=None,
        help="Path to the Scrapbook Bundle Excel file (overrides default lookup).",
    )
    args = parser.parse_args()

    file_path = resolve_source_file(args.file)
    import_scrapbook(file_path)


if __name__ == "__main__":
    main()
