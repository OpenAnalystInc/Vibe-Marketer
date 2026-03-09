"""
ID Generator - Generate unique IDs for entries
"""

from datetime import datetime
import random
import string


def generate_id(prefix: str) -> str:
    """
    Generate a unique ID with format: prefix_YYYYMMDD_XXX

    Args:
        prefix: Type prefix (e.g., 'idea', 'post', 'task')

    Returns:
        Unique ID string
    """
    date_part = datetime.now().strftime("%Y%m%d")
    random_part = ''.join(random.choices(string.ascii_lowercase + string.digits, k=4))
    return f"{prefix}_{date_part}_{random_part}"


def generate_timestamp() -> str:
    """Generate ISO format timestamp."""
    return datetime.now().isoformat() + "Z"
