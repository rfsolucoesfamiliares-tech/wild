#!/usr/bin/env python3
"""Turn four reviewed transparent 2x2 aquatic swim sheets into runtime strips."""
from pathlib import Path
from PIL import Image
from process_river_otter_swim_v2 import main as process_river_otter_v2

ROOT = Path(__file__).resolve().parents[1]
SPECIES = ("ember-fox", "moss-badger", "river-otter", "amber-beetle")
CELL = (543, 724)
SAFE = (520, 660)


def split_sheet(sheet: Image.Image) -> list[Image.Image]:
    width, height = sheet.size
    boxes = (
        (0, 0, width // 2, height // 2),
        (width // 2, 0, width, height // 2),
        (0, height // 2, width // 2, height),
        (width // 2, height // 2, width, height),
    )
    frames: list[Image.Image] = []
    for box in boxes:
        cell = sheet.crop(box).convert("RGBA")
        alpha = cell.getchannel("A").point(lambda value: 255 if value > 8 else 0)
        content = alpha.getbbox()
        if content is None:
            raise ValueError(f"empty frame in {sheet.filename}: {box}")
        frames.append(cell.crop(content))
    return frames


def make_strip(species: str, version: str = "v1") -> tuple[Path, int]:
    source = ROOT / "assets/art/source_sheets" / f"{species}-swim-source-{version}.png"
    destination = ROOT / "assets/art/animation_sources" / f"{species}-swim-strip-{version}.png"
    sheet = Image.open(source).convert("RGBA")
    frames = split_sheet(sheet)
    max_width = max(frame.width for frame in frames)
    max_height = max(frame.height for frame in frames)
    scale = min(SAFE[0] / max_width, SAFE[1] / max_height)
    strip = Image.new("RGBA", (CELL[0] * 4, CELL[1]), (0, 0, 0, 0))
    for index, frame in enumerate(frames):
        size = (round(frame.width * scale), round(frame.height * scale))
        resized = frame.resize(size, Image.Resampling.LANCZOS)
        x = index * CELL[0] + (CELL[0] - size[0]) // 2
        y = (CELL[1] - size[1]) // 2
        strip.alpha_composite(resized, (x, y))
    strip.save(destination, format="PNG", optimize=True, compress_level=9)
    return destination, len(frames)


def main() -> None:
    for species in SPECIES:
        output, frames = make_strip(species, "v1")
        image = Image.open(output)
        if image.mode != "RGBA" or image.size != (CELL[0] * 4, CELL[1]):
            raise SystemExit(f"invalid strip dimensions/mode: {output}")
        print(f"{output.relative_to(ROOT)}: PASS ({frames} cells, {image.size[0]}x{image.size[1]})")
    # The original badger cycle remains in provenance; v2 improves pose contrast.
    output, frames = make_strip("moss-badger", "v2")
    image = Image.open(output)
    if image.mode != "RGBA" or image.size != (CELL[0] * 4, CELL[1]):
        raise SystemExit(f"invalid strip dimensions/mode: {output}")
    print(f"{output.relative_to(ROOT)}: PASS ({frames} cells, {image.size[0]}x{image.size[1]})")
    output, frames = make_strip("amber-beetle", "v2")
    image = Image.open(output)
    if image.mode != "RGBA" or image.size != (CELL[0] * 4, CELL[1]):
        raise SystemExit(f"invalid strip dimensions/mode: {output}")
    print(f"{output.relative_to(ROOT)}: PASS ({frames} cells, {image.size[0]}x{image.size[1]})")
    process_river_otter_v2()


if __name__ == "__main__":
    main()
