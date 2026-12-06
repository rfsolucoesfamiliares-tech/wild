#!/usr/bin/env python3
"""Build the Android-ready 640x360 palette-reduced Rootstone arena background."""

from pathlib import Path
from PIL import Image

ROOT = Path(__file__).resolve().parents[1]
SOURCE = ROOT / "assets/backgrounds/rootstone-arena-source-v1.png"
OUTPUT = ROOT / "assets/backgrounds/rootstone-arena-background-v1.png"


def main() -> None:
    with Image.open(SOURCE) as source:
        rgb = source.convert("RGB").resize((640, 360), Image.Resampling.LANCZOS)
        indexed = rgb.quantize(colors=128, method=Image.Quantize.MEDIANCUT, dither=Image.Dither.FLOYDSTEINBERG)
        indexed.convert("RGB").save(OUTPUT, format="PNG", optimize=False, compress_level=9)
    with Image.open(OUTPUT) as result:
        assert result.size == (640, 360)
        assert result.mode == "RGB"
        assert len(result.getcolors(maxcolors=257) or []) <= 128
    print(f"process_rootstone_arena_background: PASS {OUTPUT.relative_to(ROOT)} 640x360 128-color palette")


if __name__ == "__main__":
    main()
