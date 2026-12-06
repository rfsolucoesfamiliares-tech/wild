#!/usr/bin/env python3
"""Clean generated four-pose evolution sheets into Android runtime strips."""
from collections import deque
from pathlib import Path
from PIL import Image

ROOT = Path(__file__).resolve().parents[1]
FORMS = ("cindercrest", "bramblefort", "tidecrest", "auricrystal")
CELL = (543, 724)
SAFE = (520, 640)
BASELINE = 676
THRESHOLD = 128


def clean_cell(cell: Image.Image) -> Image.Image:
    frame = cell.convert("RGBA")
    alpha = frame.getchannel("A")
    width, height = frame.size
    src = alpha.load()
    seen = bytearray(width * height)
    largest: list[int] = []
    for y in range(height):
        for x in range(width):
            at = y * width + x
            if seen[at] or src[x, y] < THRESHOLD:
                continue
            seen[at] = 1
            queue = deque([at])
            component: list[int] = []
            while queue:
                current = queue.popleft()
                component.append(current)
                px, py = current % width, current // width
                for ny in range(max(0, py - 1), min(height, py + 2)):
                    for nx in range(max(0, px - 1), min(width, px + 2)):
                        nxt = ny * width + nx
                        if not seen[nxt] and src[nx, ny] >= THRESHOLD:
                            seen[nxt] = 1
                            queue.append(nxt)
            if len(component) > len(largest):
                largest = component
    if not largest:
        raise ValueError("pose has no opaque creature pixels")
    keep = bytearray(width * height)
    xs, ys = [], []
    for at in largest:
        keep[at] = 1
        xs.append(at % width)
        ys.append(at // width)
    for y in range(max(0, min(ys) - 1), min(height, max(ys) + 2)):
        for x in range(max(0, min(xs) - 1), min(width, max(xs) + 2)):
            if keep[y * width + x] or src[x, y] == 0:
                continue
            if any(0 <= nx < width and 0 <= ny < height and keep[ny * width + nx]
                   for ny in range(y - 1, y + 2) for nx in range(x - 1, x + 2)):
                keep[y * width + x] = 1
                xs.append(x)
                ys.append(y)
    pixels = frame.load()
    for y in range(height):
        for x in range(width):
            if not keep[y * width + x]:
                pixels[x, y] = (0, 0, 0, 0)
    bounds = (max(0, min(xs) - 8), max(0, min(ys) - 8), min(width, max(xs) + 9), min(height, max(ys) + 9))
    return frame.crop(bounds)


def process(form: str) -> Path:
    source = ROOT / "assets/art/source_sheets" / f"{form}-evolution-source-v1.png"
    sheet = Image.open(source).convert("RGBA")
    w, h = sheet.size
    cells = [clean_cell(sheet.crop(box)) for box in ((0, 0, w // 2, h // 2), (w // 2, 0, w, h // 2), (0, h // 2, w // 2, h), (w // 2, h // 2, w, h))]
    scale = min(SAFE[0] / max(i.width for i in cells), SAFE[1] / max(i.height for i in cells))
    strip = Image.new("RGBA", (CELL[0] * 4, CELL[1]), (0, 0, 0, 0))
    for index, original in enumerate(cells):
        size = (round(original.width * scale), round(original.height * scale))
        frame = original.resize(size, Image.Resampling.LANCZOS)
        strip.alpha_composite(frame, (index * CELL[0] + (CELL[0] - size[0]) // 2, BASELINE - size[1]))
    out = ROOT / "assets/art/animation_sources" / f"{form}-evolution-transition-strip-v1.png"
    strip.save(out, optimize=True, compress_level=9)
    return out


if __name__ == "__main__":
    for form in FORMS:
        print(process(form).relative_to(ROOT))
