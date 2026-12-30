from pathlib import Path

from PIL import Image, ImageChops, ImageDraw, ImageEnhance, ImageOps, ImageStat


ROOT = Path(__file__).resolve().parents[1]
SOURCE_ROOT = ROOT / "source-images"
OUTPUT_ROOT = ROOT / "wallpapers"
SIZE = (1920, 1080)

VARIANTS = {
    "RedStar-Forge-Dark": {
        "source": "art-directed/trellick-service-tower.jpg",
        "prefix": "redstar-forge-dark",
        "brightness": 0.72,
        "contrast": 1.28,
        "saturation": 0.72,
        "shadow": (7, 10, 12),
        "highlight": (211, 190, 150),
        "accent": (175, 18, 31, 218),
        "secondary": (207, 157, 63, 180),
        "left_scrim": (4, 7, 9),
        "crops": ((1.0, 0.35, 0.42), (1.18, 0.45, 0.42), (1.35, 0.58, 0.38)),
    },
    "RedStar-Forge-Light": {
        "source": "art-directed/brutalist-building-looking-up.jpg",
        "prefix": "redstar-forge-light",
        "brightness": 1.08,
        "contrast": 1.14,
        "saturation": 0.88,
        "shadow": (39, 28, 25),
        "highlight": (245, 235, 216),
        "accent": (194, 35, 35, 205),
        "secondary": (173, 123, 55, 150),
        "left_scrim": (246, 239, 225),
        "crops": ((1.0, 0.5, 0.5), (1.18, 0.42, 0.52), (1.35, 0.58, 0.5)),
    },
    "RedStar-Dark": {
        "source": "unsplash/brutalist-02.jpg",
        "prefix": "redstar-dark",
        "brightness": 0.68,
        "contrast": 1.34,
        "saturation": 0.64,
        "shadow": (8, 10, 12),
        "highlight": (232, 232, 224),
        "accent": (197, 12, 39, 220),
        "secondary": (105, 15, 28, 120),
        "left_scrim": (5, 7, 9),
        "crops": ((1.25, 0.25, 0.15), (1.35, 0.25, 0.18), (1.45, 0.4, 0.15)),
    },
    "RedStar-Light": {
        "source": "art-directed/uf-a-concrete-building.jpg",
        "prefix": "redstar-light",
        "brightness": 1.12,
        "contrast": 1.08,
        "saturation": 0.76,
        "shadow": (40, 38, 35),
        "highlight": (238, 238, 232),
        "accent": (201, 19, 43, 205),
        "secondary": (110, 110, 105, 100),
        "left_scrim": (242, 242, 237),
        "crops": ((1.0, 0.5, 0.5), (1.18, 0.42, 0.48), (1.35, 0.58, 0.5)),
    },
}


def crop_to_wallpaper(image: Image.Image, zoom: float, focal_x: float, focal_y: float) -> Image.Image:
    source_ratio = image.width / image.height
    target_ratio = SIZE[0] / SIZE[1]
    if source_ratio > target_ratio:
        width = int(image.height * target_ratio)
        left = int((image.width - width) * focal_x)
        image = image.crop((left, 0, left + width, image.height))
    else:
        height = int(image.width / target_ratio)
        top = (image.height - height) // 2
        image = image.crop((0, top, image.width, top + height))
    width = int(image.width / zoom)
    height = int(image.height / zoom)
    left = max(0, min(image.width - width, int((image.width - width) * focal_x)))
    top = max(0, min(image.height - height, int((image.height - height) * focal_y)))
    return image.crop((left, top, left + width, top + height)).resize(
        SIZE, Image.Resampling.LANCZOS
    )


def gradient_overlay(color, start_alpha, end_alpha, left_to_right=True):
    overlay = Image.new("RGBA", SIZE)
    draw = ImageDraw.Draw(overlay)
    for x in range(SIZE[0]):
        position = x / (SIZE[0] - 1)
        if not left_to_right:
            position = 1 - position
        alpha = int(start_alpha + (end_alpha - start_alpha) * position)
        draw.line((x, 0, x, SIZE[1]), fill=(*color, alpha))
    return overlay


def process(source: Image.Image, settings, crop, index: int) -> Image.Image:
    image = crop_to_wallpaper(source, *crop).convert("RGB")
    image = ImageEnhance.Brightness(image).enhance(settings["brightness"])
    image = ImageEnhance.Contrast(image).enhance(settings["contrast"])
    image = ImageEnhance.Color(image).enhance(settings["saturation"])

    gray = ImageOps.grayscale(image)
    mapped = ImageOps.colorize(gray, black=settings["shadow"], white=settings["highlight"])
    image = Image.blend(image, mapped, 0.58).convert("RGBA")

    left_scrim = gradient_overlay(settings["left_scrim"], 135, 0, left_to_right=True)
    image = Image.alpha_composite(image, left_scrim)

    draw = ImageDraw.Draw(image, "RGBA")
    draw.polygon([(SIZE[0], 0), (SIZE[0] - 480, 0), (SIZE[0], 260)], fill=settings["accent"])
    draw.line((SIZE[0] - 480, 0, SIZE[0], 260), fill=settings["secondary"], width=5)
    draw.line((SIZE[0] - 500, 0, SIZE[0], 280), fill=(255, 255, 255, 55), width=2)

    if index == 2:
        draw.polygon([(SIZE[0], SIZE[1]), (SIZE[0] - 350, SIZE[1]), (SIZE[0], SIZE[1] - 210)],
                     fill=settings["secondary"])
    elif index == 3:
        draw.rectangle((SIZE[0] - 24, 0, SIZE[0], SIZE[1]), fill=settings["accent"])

    return image.convert("RGB")


def main():
    for variant, settings in VARIANTS.items():
        source_path = SOURCE_ROOT / settings["source"]
        if not source_path.is_file():
            raise FileNotFoundError(f"Missing source image: {source_path}")
        with Image.open(source_path) as source:
            base_crops = [crop_to_wallpaper(source, *crop) for crop in settings["crops"]]
            difference = sum(ImageStat.Stat(ImageChops.difference(base_crops[0], base_crops[1])).mean) / 3
            if difference < 2:
                raise ValueError(f"Crops are not distinct for {variant}")
            for index, crop in enumerate(settings["crops"], start=1):
                result = process(source, settings, crop, index)
                output_dir = OUTPUT_ROOT / variant
                output_dir.mkdir(parents=True, exist_ok=True)
                output_path = output_dir / f"{settings['prefix']}-{index}.jpg"
                result.save(output_path, "JPEG", quality=92, optimize=True, progressive=True)
                print(f"{output_path}: {result.size}")


if __name__ == "__main__":
    main()
