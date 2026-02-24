import sys
import re
from pathlib import Path


def slugify(text):
    text = text.lower().strip()
    text = re.sub(r"[^\w\s-]", "", text)
    text = re.sub(r"[\s_]+", "-", text)
    text = re.sub(r"-+", "-", text)
    return text


def main():
    if len(sys.argv) != 5:
        print("Usage: python write_copy.py <product_name> <formal_copy> <casual_copy> <punchy_copy>")
        sys.exit(1)

    product_name = sys.argv[1]
    formal_copy  = sys.argv[2]
    casual_copy  = sys.argv[3]
    punchy_copy  = sys.argv[4]

    slug = slugify(product_name)
    docs_dir = Path(__file__).parent.parent / "docs"
    output_path = docs_dir / f"{slug}.md"

    content = f"""# {product_name}

## Formal

{formal_copy}

## Casual

{casual_copy}

## Punchy

{punchy_copy}
"""

    docs_dir.mkdir(parents=True, exist_ok=True)
    output_path.write_text(content, encoding="utf-8")

    print(f"Copy written to: {output_path}")


if __name__ == "__main__":
    main()
