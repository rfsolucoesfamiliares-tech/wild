#!/usr/bin/env python3
"""Clean the generated 2x2 River Otter swim sheet and compose a 4x1 runtime strip."""
from collections import deque
from hashlib import sha256
from pathlib import Path
from PIL import Image

ROOT = Path(__file__).resolve().parents[1]
SOURCE = ROOT / "assets/art/source_sheets/river-otter-swim-source-v2.png"
OUTPUT = ROOT / "assets/art/animation_sources/river-otter-swim-strip-v2.png"
CELL = (543, 724)
SAFE = (520, 660)


def near_translucent_neutral_background(pixel: tuple[int, int, int, int]) -> bool:
    red, green, blue, alpha = pixel
    return alpha > 0 and alpha <= 180 and min(red, green, blue) >= 210 and max(red, green, blue) - min(red, green, blue) <= 35


def remove_connected_background(cell: Image.Image) -> Image.Image:
    pixels = cell.load()
    width, height = cell.size
    visited = bytearray(width * height)
    queue: deque[tuple[int, int]] = deque()
    for x in range(width):
        queue.append((x, 0))
        queue.append((x, height - 1))
    for y in range(1, height - 1):
        queue.append((0, y))
        queue.append((width - 1, y))
    while queue:
        x, y = queue.popleft()
        index = y * width + x
        if visited[index]:
            continue
        visited[index] = 1
        if not near_translucent_neutral_background(pixels[x, y]):
            continue
        pixels[x, y] = (0, 0, 0, 0)
        if x > 0:
            queue.append((x - 1, y))
        if x + 1 < width:
            queue.append((x + 1, y))
        if y > 0:
            queue.append((x, y - 1))
        if y + 1 < height:
            queue.append((x, y + 1))
    alpha = cell.getchannel("A")
    bbox = alpha.point(lambda value: 255 if value > 8 else 0).getbbox()
    if bbox is None:
        raise ValueError("connected background removal emptied a swim frame")
    return cell.crop(bbox)


def main() -> None:
    source = Image.open(SOURCE).convert("RGBA")
    if source.size != (1536, 1024):
        raise ValueError(f"expected generated 2x2 sheet at 1536x1024, got {source.size}")
    boxes = (
        (0, 0, 768, 512),
        (768, 0, 1536, 512),
        (0, 512, 768, 1024),
        (768, 512, 1536, 1024),
    )
    frames = [remove_connected_background(source.crop(box)) for box in boxes]
    frame_hashes = {sha256(frame.tobytes()).hexdigest() for frame in frames}
    if len(frame_hashes) != 4:
        raise ValueError("the source sheet must contain four genuinely distinct drawings")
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
    strip.save(OUTPUT, format="PNG", optimize=True, compress_level=9)
    check = Image.open(OUTPUT).convert("RGBA")
    cell_hashes = []
    for index in range(4):
        frame = check.crop((index * CELL[0], 0, (index + 1) * CELL[0], CELL[1]))
        if frame.getchannel("A").getextrema()[0] != 0 or frame.getchannel("A").getbbox() is None:
            raise ValueError(f"frame {index} must retain transparent padding and visible anatomy")
        cell_hashes.append(sha256(frame.tobytes()).hexdigest())
    if len(set(cell_hashes)) != 4:
        raise ValueError("the normalized runtime strip must retain four distinct frames")
    print(f"source={sha256(SOURCE.read_bytes()).hexdigest()}")
    print(f"output={OUTPUT.relative_to(ROOT)} {check.size} RGBA sha256={sha256(OUTPUT.read_bytes()).hexdigest()}")
    print(f"frames={len(set(cell_hashes))} distinct; background=connected translucent neutral pixels removed")


if __name__ == "__main__":
    main()
