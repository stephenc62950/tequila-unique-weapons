"""Draws the map icons: python tools/icons.py (needs Pillow)."""
from pathlib import Path
from PIL import Image, ImageDraw, ImageFilter

S = 8  # supersampling
DARK = (18, 21, 27, 255)
BLACK = (4, 4, 7, 255)
# Pistol pointing right, measured on the user's picture; 100 wide.
GUN = [(13.5, 0), (100, 0), (100, 25), (77, 25), (70.5, 39), (62, 45.5), (39.7, 45.5), (34, 66), (30, 69),
       (2, 69), (0, 65), (11.5, 36), (12.5, 30), (7, 21), (7.5, 15)]
HOLE = [(46, 25.5), (67, 25.5), (62, 37), (43, 38)]  # inside the trigger guard


def gun(box, colour, outline=0):
    x0, y0, w = (v * S for v in box)
    k = w / 100
    mask = Image.new("L", (128 * S, 128 * S), 0)
    d = ImageDraw.Draw(mask)
    d.polygon([(x0 + x * k, y0 + y * k) for x, y in GUN], fill=255)
    d.polygon([(x0 + x * k, y0 + y * k) for x, y in HOLE], fill=0)
    mask = mask.filter(ImageFilter.GaussianBlur(S)).point(lambda v: 255 if v > 127 else 0)  # rounds the corners
    layer = Image.new("RGBA", mask.size, (0, 0, 0, 0))
    if outline:
        grown = mask.resize((256, 256)).filter(ImageFilter.MaxFilter(outline * 4 + 1)).resize(mask.size, Image.BICUBIC)
        layer.paste(DARK, mask=grown)
    layer.paste(colour, mask=mask)
    return layer


def plate(colour, check=False):
    im = Image.new("RGBA", (128 * S, 128 * S), (0, 0, 0, 0))
    d = ImageDraw.Draw(im)
    d.rounded_rectangle([6 * S, 6 * S, 122 * S, 122 * S], 29 * S, fill=DARK)
    d.rounded_rectangle([12.6 * S, 12.6 * S, 115.4 * S, 115.4 * S], 23 * S, fill=colour)
    im.alpha_composite(gun((25, 37.5, 78), DARK if check else BLACK))
    if check:
        line = [(68 * S, 87 * S), (77.6 * S, 97.5 * S), (99.6 * S, 75.5 * S)]
        d.line(line, fill=DARK, width=int(6.5 * S), joint="curve")
        for x, y in line:
            r = 3.25 * S
            d.ellipse([x - r, y - r, x + r, y + r], fill=DARK)
    return im


ICONS = {
    "unique": gun((13, 28, 102), (252, 203, 68, 255), outline=6),
    "classic": plate((178, 128, 250, 255)),
    "premium": plate((242, 203, 72, 255)),
    "hunting": plate((126, 212, 148, 255)),
    "pawn": plate((95, 185, 242, 255)),
    "taken": plate((75, 216, 121, 255), check=True),
}
out = Path(__file__).resolve().parent.parent / "unique_weapons"
for name, im in ICONS.items():
    im.resize((128, 128), Image.LANCZOS).save(out / f"{name}.png")
