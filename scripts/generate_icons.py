#!/usr/bin/env python3
"""Generate PNG icons from SVG for browser extension using Playwright."""

import os
import sys


def generate_png(svg_path: str, output_path: str, size: int) -> None:
    """Convert SVG to PNG using Playwright browser screenshot."""
    try:
        from playwright.sync_api import sync_playwright

        # Get absolute path for file:// URL
        abs_svg_path = os.path.abspath(svg_path)
        file_url = f"file://{abs_svg_path}"

        with sync_playwright() as p:
            browser = p.chromium.launch()
            page = browser.new_page(viewport={"width": 128, "height": 128})

            # Navigate to SVG file
            page.goto(file_url)

            # Take screenshot at exact size with transparent background
            page.screenshot(path=output_path, clip={"x": 0, "y": 0, "width": 128, "height": 128}, omit_background=True)

            browser.close()

        # Resize to target size if different from 128
        if size != 128:
            from PIL import Image
            img = Image.open(output_path)
            img = img.resize((size, size), Image.Resampling.LANCZOS)
            img.save(output_path, 'PNG')

        print(f"Generated {output_path} ({size}x{size})")

    except ImportError as e:
        print(f"Error: {e}. Run: pip install playwright pillow && playwright install chromium")
        sys.exit(1)


def main():
    script_dir = os.path.dirname(os.path.abspath(__file__))
    project_root = os.path.dirname(script_dir)
    icons_dir = os.path.join(project_root, "icons")

    svg_path = os.path.join(icons_dir, "icon.svg")

    if not os.path.exists(svg_path):
        print(f"Error: SVG file not found at {svg_path}")
        sys.exit(1)

    sizes = [16, 48, 128]
    for size in sizes:
        output_path = os.path.join(icons_dir, f'icon{size}.png')
        generate_png(svg_path, output_path, size)

    print("All icons generated successfully!")


if __name__ == "__main__":
    main()
