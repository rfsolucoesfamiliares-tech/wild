#!/usr/bin/env python3
"""Deterministically crop and quantize the illustrated obstacle-course background."""
from pathlib import Path
from PIL import Image

ROOT = Path(__file__).resolve().parents[1]
SOURCE = ROOT / "assets/backgrounds/obstacle-course-source-v1.png"
OUTPUT = ROOT / "assets/backgrounds/obstacle-course-background-v1.png"
OBSTACLE_SHEET = ROOT / "assets/art/source_sheets/obstacle-course-obstacles-source-v1.png"
OBSTACLE_OUTPUTS = ROOT / "assets/art/obstacle-course-obstacles"


def process() -> Path:
    image = Image.open(SOURCE).convert("RGB")
    scale = max(640 / image.width, 360 / image.height)
    image = image.resize((round(image.width * scale), round(image.height * scale)), Image.Resampling.LANCZOS)
    left, top = (image.width - 640) // 2, (image.height - 360) // 2
    image = image.crop((left, top, left + 640, top + 360))
    image = image.quantize(colors=192, method=Image.Quantize.MEDIANCUT, dither=Image.Dither.NONE).convert("RGB")
    image.save(OUTPUT, optimize=True, compress_level=9)
    if image.size != (640, 360) or len(image.getcolors(maxcolors=193) or []) != 192:
        raise SystemExit("obstacle background must be RGB 640x360 with 192 colors")
    print(f"{OUTPUT.relative_to(ROOT)}: PASS (640x360, 192 colors)")
    return OUTPUT


def process_obstacle_sprites() -> dict[str, Path]:
    image = Image.open(OBSTACLE_SHEET).convert("RGBA")
    width, height = image.size
    boxes = {
        "log": (0, 0, width // 2, height // 2),
        "branch": (width // 2, 0, width, height // 2),
        "boulder": (0, height // 2, width // 2, height),
        "berries": (width // 2, height // 2, width, height),
    }
    outputs = {}
    for name, box in boxes.items():
        cell = image.crop(box).convert("RGBA")
        alpha = cell.getchannel("A").point(lambda value: 255 if value > 8 else 0)
        bounds = alpha.getbbox()
        if bounds is None:
            raise ValueError(f"empty sprite in source sheet: {name}")
        sprite = cell.crop(bounds)
        scale = min(240 / sprite.width, 240 / sprite.height)
        size = (round(sprite.width * scale), round(sprite.height * scale))
        sprite = sprite.resize(size, Image.Resampling.LANCZOS)
        canvas = Image.new("RGBA", (256, 256), (0, 0, 0, 0))
        canvas.alpha_composite(sprite, ((256 - size[0]) // 2, (256 - size[1]) // 2))
        output = OBSTACLE_OUTPUTS / f"{name}-v1.png"
        canvas.save(output, optimize=True, compress_level=9)
        outputs[name] = output
    return outputs


if __name__ == "__main__":
    process()
    for name, path in process_obstacle_sprites().items():
        print(f"{path.relative_to(ROOT)}: PASS ({name}, 256x256 RGBA)")
