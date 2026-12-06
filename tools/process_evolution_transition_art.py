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


def remove_white_background(cell: Image.Image) -> Image.Image:
    frame = cell.convert("RGBA")
    width, height = frame.size
    pixels = frame.load()
    seen = bytearray(width * height)
    queue = deque()
    def near_white(x: int, y: int) -> bool:
        red, green, blue, _ = pixels[x, y]
        return min(red, green, blue) >= 238 and max(red, green, blue) - min(red, green, blue) <= 30
    for x in range(width):
        for y in (0, height - 1):
            if near_white(x, y):
                at = y * width + x
                if not seen[at]:
                    seen[at] = 1
                    queue.append(at)
    for y in range(height):
        for x in (0, width - 1):
            if near_white(x, y):
                at = y * width + x
                if not seen[at]:
                    seen[at] = 1
                    queue.append(at)
    while queue:
        at = queue.popleft()
        x, y = at % width, at // width
        pixels[x, y] = (0, 0, 0, 0)
        for ny in range(max(0, y - 1), min(height, y + 2)):
            for nx in range(max(0, x - 1), min(width, x + 2)):
                nxt = ny * width + nx
                if not seen[nxt] and near_white(nx, ny):
                    seen[nxt] = 1
                    queue.append(nxt)
    return frame


def process(form: str, version: int = 2) -> Path:
    source_version = 2 if (ROOT / "assets/art/source_sheets" / f"{form}-evolution-source-v2.png").is_file() else 1
    source = ROOT / "assets/art/source_sheets" / f"{form}-evolution-source-v{source_version}.png"
    sheet = Image.open(source).convert("RGBA")
    if sheet.getextrema()[-1] == (255, 255):
        sheet = remove_white_background(sheet)
    w, h = sheet.size
    cells = [clean_cell(sheet.crop(box)) for box in ((0, 0, w // 2, h // 2), (w // 2, 0, w, h // 2), (0, h // 2, w // 2, h), (w // 2, h // 2, w, h))]
    core_heights = []
    for original in cells:
        core = original.getchannel("A").crop((round(original.width * 0.25), 0, round(original.width * 0.75), original.height)).getbbox()
        if core is None:
            raise ValueError(f"{form} pose lacks central body pixels")
        core_heights.append(core[3] - core[1])
    target_core_height = min(
        340.0,
        *(SAFE[0] * core_heights[i] / cells[i].width for i in range(4)),
        *(SAFE[1] * core_heights[i] / cells[i].height for i in range(4)),
    )
    strip = Image.new("RGBA", (CELL[0] * 4, CELL[1]), (0, 0, 0, 0))
    for index, original in enumerate(cells):
        scale = min(target_core_height / core_heights[index], SAFE[0] / original.width, SAFE[1] / original.height)
        size = (round(original.width * scale), round(original.height * scale))
        frame = original.resize(size, Image.Resampling.LANCZOS)
        strip.alpha_composite(frame, (index * CELL[0] + (CELL[0] - size[0]) // 2, BASELINE - size[1]))
    out = ROOT / "assets/art/animation_sources" / f"{form}-evolution-transition-strip-v{version}.png"
    strip.save(out, optimize=True, compress_level=9)
    return out


if __name__ == "__main__":
    for form in FORMS:
        print(process(form, 2).relative_to(ROOT))
