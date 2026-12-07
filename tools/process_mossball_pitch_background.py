#!/usr/bin/env python3
"""Build the Android-ready 640x360 Mossball meadow pitch texture."""

from pathlib import Path
from PIL import Image

ROOT = Path(__file__).resolve().parents[1]
SOURCE = ROOT / "assets/backgrounds/mossball-pitch-source-v1.png"
OUTPUT = ROOT / "assets/backgrounds/mossball-pitch-background-v1.png"


def main() -> None:
    with Image.open(SOURCE) as source:
        rgb = source.convert("RGB").resize((640, 360), Image.Resampling.LANCZOS)
        indexed = rgb.quantize(colors=192, method=Image.Quantize.MEDIANCUT, dither=Image.Dither.FLOYDSTEINBERG)
        indexed.convert("RGB").save(OUTPUT, format="PNG", optimize=False, compress_level=9)
    with Image.open(OUTPUT) as result:
        colors = len(result.getcolors(maxcolors=193) or [])
        assert result.size == (640, 360)
        assert result.mode == "RGB"
        assert 170 < colors <= 192, f"pitch texture should retain rich color variation, got {colors}"
    print(f"process_mossball_pitch_background: PASS {OUTPUT.relative_to(ROOT)} 640x360 {colors}-color palette")


if __name__ == "__main__":
    main()
