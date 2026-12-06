#!/usr/bin/env python3
"""Normalize generated evolved idle sheets into clean, deterministic runtime strips."""
from collections import deque
from pathlib import Path
from PIL import Image

ROOT = Path(__file__).resolve().parents[1]
SPECIES = ("cindercrest", "bramblefort", "tidecrest", "auricrystal")
CELL = (543, 724)
SAFE = (520, 640)
BASELINE = 676


def main_component(frame: Image.Image) -> Image.Image:
    frame = frame.convert("RGBA")
    alpha = frame.getchannel("A")
    width, height = frame.size
    source = alpha.load()
    seen = bytearray(width * height)
    best: list[int] = []
    for y in range(height):
        for x in range(width):
            at = y * width + x
            if seen[at] or source[x, y] < 24:
                continue
            seen[at] = 1
            queue = deque([at])
            component: list[int] = []
            while queue:
                pixel = queue.popleft()
                component.append(pixel)
                px, py = pixel % width, pixel // width
                for ny in range(max(0, py - 1), min(height, py + 2)):
                    for nx in range(max(0, px - 1), min(width, px + 2)):
                        nxt = ny * width + nx
                        if not seen[nxt] and source[nx, ny] >= 24:
                            seen[nxt] = 1
                            queue.append(nxt)
            if len(component) > len(best):
                best = component
    if not best:
        raise ValueError("empty frame")
    keep = bytearray(width * height)
    xs, ys = [], []
    for at in best:
        keep[at] = 1
        x, y = at % width, at // width
        xs.append(x)
        ys.append(y)
    # Retain antialiased boundary pixels attached to the main opaque component.
    for y in range(max(0, min(ys) - 1), min(height, max(ys) + 2)):
        for x in range(max(0, min(xs) - 1), min(width, max(xs) + 2)):
            if keep[y * width + x]:
                continue
            if source[x, y] > 0 and any(
                0 <= nx < width and 0 <= ny < height and keep[ny * width + nx]
                for ny in range(y - 1, y + 2) for nx in range(x - 1, x + 2)
            ):
                keep[y * width + x] = 1
                xs.append(x)
                ys.append(y)
    result = frame.copy()
    pixels = result.load()
    for y in range(height):
        for x in range(width):
            if not keep[y * width + x]:
                pixels[x, y] = (0, 0, 0, 0)
    box = (max(0, min(xs) - 8), max(0, min(ys) - 8), min(width, max(xs) + 9), min(height, max(ys) + 9))
    return result.crop(box)


def split(sheet: Image.Image) -> list[Image.Image]:
    width, height = sheet.size
    boxes = ((0, 0, width // 2, height // 2), (width // 2, 0, width, height // 2),
             (0, height // 2, width // 2, height), (width // 2, height // 2, width, height))
    return [main_component(sheet.crop(box)) for box in boxes]


def process(name: str) -> Path:
    source = ROOT / "assets/art/source_sheets" / f"{name}-idle-source-v1.png"
    target = ROOT / "assets/art/animation_sources" / f"{name}-idle-strip-v1.png"
    frames = split(Image.open(source))
    largest = max(frame.width for frame in frames)
    tallest = max(frame.height for frame in frames)
    scale = min(SAFE[0] / largest, SAFE[1] / tallest)
    strip = Image.new("RGBA", (CELL[0] * 4, CELL[1]), (0, 0, 0, 0))
    for index, original in enumerate(frames):
        size = (round(original.width * scale), round(original.height * scale))
        frame = original.resize(size, Image.Resampling.LANCZOS)
        x = index * CELL[0] + (CELL[0] - size[0]) // 2
        strip.alpha_composite(frame, (x, BASELINE - size[1]))
    strip.save(target, optimize=True, compress_level=9)
    return target


if __name__ == "__main__":
    for species in SPECIES:
        output = process(species)
        print(f"{output.relative_to(ROOT)}: PASS")
