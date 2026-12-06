#!/usr/bin/env python3
"""Normalize four evolved anatomy-specific dodge sheets into transparent runtime strips."""
from collections import deque
from pathlib import Path

from PIL import Image

ROOT = Path(__file__).resolve().parents[1]
FORMS = ("cindercrest", "bramblefort", "tidecrest", "auricrystal")
CELL = (543, 724)
SAFE = (520, 640)
BASELINE = 676
OPAQUE_THRESHOLD = 128


def keep_main_character(cell: Image.Image) -> Image.Image:
    """Keep the dominant opaque character and its one-pixel antialiased boundary."""
    frame = cell.convert("RGBA")
    alpha = frame.getchannel("A")
    width, height = frame.size
    src = alpha.load()
    seen = bytearray(width * height)
    largest: list[int] = []
    for y in range(height):
        for x in range(width):
            at = y * width + x
            if seen[at] or src[x, y] < OPAQUE_THRESHOLD:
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
                        if not seen[nxt] and src[nx, ny] >= OPAQUE_THRESHOLD:
                            seen[nxt] = 1
                            queue.append(nxt)
            if len(component) > len(largest):
                largest = component
    if not largest:
        raise ValueError(f"no opaque character component in {frame.filename}")

    keep = bytearray(width * height)
    xs: list[int] = []
    ys: list[int] = []
    for at in largest:
        keep[at] = 1
        xs.append(at % width)
        ys.append(at // width)

    # Restore antialiased pixels directly adjacent to the opaque sprite. This removes
    # the low-alpha atmospheric halos without erasing the illustrated outline.
    for y in range(max(0, min(ys) - 1), min(height, max(ys) + 2)):
        for x in range(max(0, min(xs) - 1), min(width, max(xs) + 2)):
            if keep[y * width + x] or src[x, y] <= 0:
                continue
            if any(
                0 <= nx < width and 0 <= ny < height and keep[ny * width + nx]
                for ny in range(y - 1, y + 2)
                for nx in range(x - 1, x + 2)
            ):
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


def cut_cells(sheet: Image.Image) -> list[Image.Image]:
    width, height = sheet.size
    boxes = (
        (0, 0, width // 2, height // 2),
        (width // 2, 0, width, height // 2),
        (0, height // 2, width // 2, height),
        (width // 2, height // 2, width, height),
    )
    return [keep_main_character(sheet.crop(box)) for box in boxes]


def process(form: str) -> Path:
    source = ROOT / "assets/art/source_sheets" / f"{form}-dodge-source-v1.png"
    output = ROOT / "assets/art/animation_sources" / f"{form}-dodge-strip-v1.png"
    frames = cut_cells(Image.open(source))
    scale = min(SAFE[0] / max(frame.width for frame in frames), SAFE[1] / max(frame.height for frame in frames))
    strip = Image.new("RGBA", (CELL[0] * 4, CELL[1]), (0, 0, 0, 0))
    for index, original in enumerate(frames):
        size = (round(original.width * scale), round(original.height * scale))
        frame = original.resize(size, Image.Resampling.LANCZOS)
        strip.alpha_composite(frame, (index * CELL[0] + (CELL[0] - size[0]) // 2, BASELINE - size[1]))
    strip.save(output, optimize=True, compress_level=9)
    return output


if __name__ == "__main__":
    for form in FORMS:
        print(f"{process(form).relative_to(ROOT)}: PASS")
