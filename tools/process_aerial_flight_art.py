#!/usr/bin/env python3
"""Normalize reviewed 2x2 flight pose sheets and the aerial course background."""
from pathlib import Path
from PIL import Image

ROOT = Path(__file__).resolve().parents[1]
SPECIES = ("ember-fox", "moss-badger", "river-otter", "amber-beetle")
CELL = (543, 724)
SAFE = (520, 660)


def split_sheet(sheet: Image.Image) -> list[Image.Image]:
    width, height = sheet.size
    boxes = ((0, 0, width // 2, height // 2), (width // 2, 0, width, height // 2),
             (0, height // 2, width // 2, height), (width // 2, height // 2, width, height))
    frames = []
    for box in boxes:
        cell = sheet.crop(box).convert("RGBA")
        alpha = cell.getchannel("A").point(lambda value: 255 if value > 8 else 0)
        bounds = alpha.getbbox()
        if bounds is None:
            raise ValueError(f"empty flight pose in {sheet.filename}: {box}")
        frames.append(cell.crop(bounds))
    return frames


def process_species(species: str) -> Path:
    source = ROOT / "assets/art/source_sheets" / f"{species}-flight-source-v1.png"
    output = ROOT / "assets/art/animation_sources" / f"{species}-flight-strip-v1.png"
    frames = split_sheet(Image.open(source))
    scale = min(SAFE[0] / max(frame.width for frame in frames), SAFE[1] / max(frame.height for frame in frames))
    strip = Image.new("RGBA", (CELL[0] * 4, CELL[1]), (0, 0, 0, 0))
    for index, frame in enumerate(frames):
        size = (round(frame.width * scale), round(frame.height * scale))
        frame = frame.resize(size, Image.Resampling.LANCZOS)
        strip.alpha_composite(frame, (index * CELL[0] + (CELL[0] - size[0]) // 2, (CELL[1] - size[1]) // 2))
    strip.save(output, optimize=True, compress_level=9)
    return output


def process_background() -> Path:
    source = ROOT / "assets/backgrounds/aerial-circuit-source-v1.png"
    output = ROOT / "assets/backgrounds/aerial-circuit-background-v1.png"
    image = Image.open(source).convert("RGB")
    scale = max(640 / image.width, 360 / image.height)
    image = image.resize((round(image.width * scale), round(image.height * scale)), Image.Resampling.LANCZOS)
    left = (image.width - 640) // 2
    top = (image.height - 360) // 2
    image.crop((left, top, left + 640, top + 360)).save(output, optimize=True, compress_level=9)
    return output


if __name__ == "__main__":
    for species in SPECIES:
        result = process_species(species)
        print(f"{result.relative_to(ROOT)}: PASS")
    result = process_background()
    print(f"{result.relative_to(ROOT)}: PASS")
