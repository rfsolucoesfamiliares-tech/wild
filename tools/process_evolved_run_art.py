#!/usr/bin/env python3
"""Normalize reviewed evolution-specific running poses into runtime strips."""
from pathlib import Path
from PIL import Image

ROOT = Path(__file__).resolve().parents[1]
SPECS = ("cindercrest", "bramblefort", "tidecrest", "auricrystal")
CELL = (543, 724)
SAFE = (520, 640)
BASELINE = 676


def split_sheet(sheet: Image.Image) -> list[Image.Image]:
    width, height = sheet.size
    boxes = ((0, 0, width // 2, height // 2), (width // 2, 0, width, height // 2),
             (0, height // 2, width // 2, height), (width // 2, height // 2, width, height))
    frames = []
    for box in boxes:
        frame = sheet.crop(box).convert("RGBA")
        alpha = frame.getchannel("A")
        bounds = alpha.point(lambda value: 255 if value >= 16 else 0).getbbox()
        if bounds is None:
            raise ValueError(f"empty pose in {sheet.filename}: {box}")
        frames.append(frame.crop(bounds))
    return frames


def process(name: str) -> Path:
    source = ROOT / "assets/art/source_sheets" / f"{name}-run-source-v1.png"
    output = ROOT / "assets/art/animation_sources" / f"{name}-run-strip-v1.png"
    frames = split_sheet(Image.open(source))
    scale = min(SAFE[0] / max(frame.width for frame in frames), SAFE[1] / max(frame.height for frame in frames))
    strip = Image.new("RGBA", (CELL[0] * 4, CELL[1]), (0, 0, 0, 0))
    for index, original in enumerate(frames):
        size = (round(original.width * scale), round(original.height * scale))
        frame = original.resize(size, Image.Resampling.LANCZOS)
        x = index * CELL[0] + (CELL[0] - size[0]) // 2
        y = BASELINE - size[1]
        strip.alpha_composite(frame, (x, y))
    strip.save(output, optimize=True, compress_level=9)
    if name in {"tidecrest", "auricrystal"}:
        portrait_dir = ROOT / "assets/art/evolution_sources"
        portrait_dir.mkdir(parents=True, exist_ok=True)
        frames[0].save(portrait_dir / f"{name}-source.png", optimize=True, compress_level=9)
    return output


if __name__ == "__main__":
    for species in SPECS:
        result = process(species)
        print(f"{result.relative_to(ROOT)}: PASS")
