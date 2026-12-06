#!/usr/bin/env python3
"""Normalize evolved reaction and aerial pose sheets into runtime strips."""
from pathlib import Path
from PIL import Image

ROOT = Path(__file__).resolve().parents[1]
SPECS = (
    ("cindercrest", "guard", "v1"),
    ("bramblefort", "guard", "v1"),
    ("cindercrest", "hit-reaction", "v1"),
    ("bramblefort", "hit-reaction", "v1"),
    ("tidecrest", "hit-reaction", "v1"),
    ("auricrystal", "hit-reaction", "v1"),
    ("tidecrest", "knockdown-recovery", "v1"),
    ("auricrystal", "knockdown-recovery", "v1"),
    ("cindercrest", "knockdown-recovery", "v1"),
    ("bramblefort", "knockdown-recovery", "v1"),
    ("cindercrest", "knockout", "v1"),
    ("bramblefort", "knockout", "v1"),
    ("tidecrest", "knockout", "v1"),
    ("auricrystal", "knockout", "v1"),
    ("cindercrest", "knockout", "v2"),
    ("bramblefort", "knockout", "v2"),
    ("tidecrest", "knockout", "v2"),
    ("auricrystal", "knockout", "v2"),
    ("cindercrest", "match-outcome", "v1"),
    ("bramblefort", "match-outcome", "v1"),
    ("tidecrest", "match-outcome", "v1"),
    ("auricrystal", "match-outcome", "v1"),
    ("cindercrest", "airborne", "v1"),
    ("bramblefort", "airborne", "v1"),
    ("tidecrest", "airborne", "v1"),
    ("auricrystal", "airborne", "v1"),
    ("cindercrest", "landing", "v1"),
    ("bramblefort", "landing", "v1"),
    ("tidecrest", "landing", "v1"),
    ("auricrystal", "landing", "v1"),
)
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
        bounds = frame.getchannel("A").point(lambda value: 255 if value >= 16 else 0).getbbox()
        if bounds is None:
            raise ValueError(f"empty evolved pose in {sheet.filename}: {box}")
        frames.append(frame.crop(bounds))
    return frames


def process(name: str, state: str, version: str) -> Path:
    source = ROOT / "assets/art/source_sheets" / f"{name}-{state}-source-{version}.png"
    output = ROOT / "assets/art/animation_sources" / f"{name}-{state}-strip-{version}.png"
    frames = split_sheet(Image.open(source))
    scale = min(SAFE[0] / max(frame.width for frame in frames), SAFE[1] / max(frame.height for frame in frames))
    strip = Image.new("RGBA", (CELL[0] * 4, CELL[1]), (0, 0, 0, 0))
    for index, original in enumerate(frames):
        size = (round(original.width * scale), round(original.height * scale))
        frame = original.resize(size, Image.Resampling.LANCZOS)
        x = index * CELL[0] + (CELL[0] - size[0]) // 2
        strip.alpha_composite(frame, (x, BASELINE - size[1]))
    strip.save(output, optimize=True, compress_level=9)
    return output


if __name__ == "__main__":
    for species, state, version in SPECS:
        result = process(species, state, version)
        print(f"{result.relative_to(ROOT)}: PASS")
