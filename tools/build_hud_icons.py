"""Build the Destiny-2-style HUD ability icons from the generated sheets.

Deterministic and re-runnable:

    uv run --project C:/Users/User/Documents/mcbeet-projects/beet python tools/build_hud_icons.py

Reads the AI-generated 3x3 sheets in ``art/hud/source/`` (white glyphs on
black), cuts each cell out, converts luminance to alpha and writes one
128x128 RGBA icon per skill-tree node to ``art/hud/icons/<category>/<key>.png``:
pure white RGB everywhere, the glyph lives in the alpha channel, centred,
the glyph's larger side covering ~84% of the square.

A few icons are drawn in code (HAND_DRAWN below) where the generated cell
did not read well; they go through the same normalisation pipeline.

Also writes ``art/hud/review.png``: every icon at 36x36 and 128x128 on a
dark grey background with its key, for human review.
"""

from __future__ import annotations

import math
from pathlib import Path

from PIL import Image, ImageDraw, ImageFont

ROOT = Path(__file__).resolve().parent.parent
SOURCE = ROOT / "art" / "hud" / "source"
ICONS = ROOT / "art" / "hud" / "icons"
REVIEW = ROOT / "art" / "hud" / "review.png"

ICON_SIZE = 128
FILL = 0.84  # the glyph's larger side covers 84% of the icon square

# ---------------------------------------------------------------------------
# Manifest: sheet file -> 9 (category, node_key) cells in row-major order.
# ---------------------------------------------------------------------------

SHEETS: dict[str, list[tuple[str, str]]] = {
    "abilities_acies.png": [
        ("acies", "puncture"), ("acies", "whirling_blades"), ("acies", "eviscerate"),
        ("acies", "blade_flurry"), ("acies", "riposte"), ("acies", "fan_of_knives"),
        ("acies", "shadowstep"), ("acies", "shadow_double"), ("acies", "umbral_blades"),
    ],
    "abilities_focus.png": [
        ("focus", "fireball"), ("focus", "flame_wall"), ("focus", "incinerate"),
        ("focus", "arcane_missiles"), ("focus", "blink"), ("focus", "arcane_orb"),
        ("focus", "smite"), ("focus", "sanctuary"), ("focus", "divine_ire"),
    ],
    "abilities_gladius.png": [
        ("gladius", "mortal_strike"), ("gladius", "sweeping_edge"), ("gladius", "sunder"),
        ("gladius", "judgment"), ("gladius", "consecration"), ("gladius", "divine_storm"),
        ("gladius", "wind_slash"), ("gladius", "dash_strike"), ("gladius", "rising_cut"),
    ],
    "abilities_gravis.png": [
        ("gravis", "leap_slam"), ("gravis", "bloodthirst"), ("gravis", "intimidating_cry"),
        ("gravis", "bull_rush"), ("gravis", "brace"), ("gravis", "challenge"),
        ("gravis", "fissure"), ("gravis", "ancestral_totem"), ("gravis", "thunderclap"),
    ],
    "abilities_hasta.png": [
        ("hasta", "harpoon"), ("hasta", "wildfire_trap"), ("hasta", "spearfield"),
        ("hasta", "reap"), ("hasta", "death_grip"), ("hasta", "soul_rend"),
        ("hasta", "riptide"), ("hasta", "whirlpool"), ("hasta", "storm_lance"),
    ],
    "abilities_telum.png": [
        ("telum", "piercing_shot"), ("telum", "sniper_s_mark"), ("telum", "barrage"),
        ("telum", "call_wolf"), ("telum", "hawk_strike"), ("telum", "kill_command"),
        ("telum", "explosive_arrow"), ("telum", "ballista"), ("telum", "blast_mine"),
    ],
    "ultimates_1.png": [
        ("acies", "death_sentence"), ("acies", "killing_spree"), ("acies", "nightfall"),
        ("focus", "meteor"), ("focus", "arcane_surge"), ("focus", "divine_hymn"),
        ("gladius", "bladestorm"), ("gladius", "avenging_wrath"), ("gladius", "hundred_cuts"),
    ],
    "ultimates_2.png": [
        ("gravis", "berserk"), ("gravis", "unbreakable"), ("gravis", "cataclysm"),
        ("hasta", "skewer"), ("hasta", "army_of_the_dead"), ("hasta", "tidal_wave"),
        ("telum", "snipe"), ("telum", "stampede"), ("telum", "blast_rain"),
    ],
}

CATEGORY_ORDER = ["acies", "focus", "gladius", "gravis", "hasta", "telum"]

# Review sheet order per category: 3 ultimates first, then the 9 abilities.
ULTIMATES = {
    "acies": ["death_sentence", "killing_spree", "nightfall"],
    "focus": ["meteor", "arcane_surge", "divine_hymn"],
    "gladius": ["bladestorm", "avenging_wrath", "hundred_cuts"],
    "gravis": ["berserk", "unbreakable", "cataclysm"],
    "hasta": ["skewer", "army_of_the_dead", "tidal_wave"],
    "telum": ["snipe", "stampede", "blast_rain"],
}

# Single-icon source images (whole image = one glyph). They override the
# matching sheet cell: used where a sheet cell did not read well on review.
SINGLES: dict[str, tuple[str, str]] = {
    "single_snipe.png": ("telum", "snipe"),
}

# ---------------------------------------------------------------------------
# Hand-drawn glyphs (fallbacks where a generated cell did not read well).
# Each function draws white-on-black into a 512x512 "L" image; the result is
# normalised exactly like a generated cell.
# ---------------------------------------------------------------------------


def _canvas() -> tuple[Image.Image, ImageDraw.ImageDraw]:
    img = Image.new("L", (512, 512), 0)
    return img, ImageDraw.Draw(img)


HAND_DRAWN: dict[tuple[str, str], object] = {}


def hand_drawn(category: str, key: str):
    def register(fn):
        HAND_DRAWN[(category, key)] = fn
        return fn

    return register


def _rot(points, angle=0.0, offset=(256, 256), scale=1.0):
    """Rotate (clockwise, y down), scale and translate a point list."""
    a = math.radians(angle)
    ca, sa = math.cos(a), math.sin(a)
    ox, oy = offset
    return [(ox + (x * ca - y * sa) * scale, oy + (x * sa + y * ca) * scale) for x, y in points]


def _polys(draw, polys, angle=0.0, offset=(256, 256), scale=1.0, fill=255):
    """Draw several polygons sharing one rotation, offset and scale."""
    for pts in polys:
        draw.polygon(_rot(pts, angle, offset, scale), fill=fill)


def _band(draw, center, radius, a0, a1, width_at, steps=72, fill=255):
    """Solid band along a circle arc; width_at(t in 0..1) gives the width."""
    cx, cy = center
    outer, inner = [], []
    for i in range(steps + 1):
        t = i / steps
        th = math.radians(a0 + (a1 - a0) * t)
        w = width_at(t) / 2
        outer.append((cx + (radius + w) * math.cos(th), cy + (radius + w) * math.sin(th)))
        inner.append((cx + (radius - w) * math.cos(th), cy + (radius - w) * math.sin(th)))
    draw.polygon(outer + inner[::-1], fill=fill)


def _dagger_polys(blade_w=34, blade_len=210, guard_w=92, handle_len=92, pommel=30, handle_w=17):
    """A dagger pointing down (+y), origin on the guard line."""
    hb = -34 - handle_len  # handle bottom (top of the pommel area)
    return [
        # Blade: parallel edges, then a long taper to the tip.
        [(-blade_w, 0), (blade_w, 0), (blade_w, blade_len * 0.45), (0, blade_len), (-blade_w, blade_len * 0.45)],
        # Guard: a trapezoid wider than the blade.
        [(-guard_w, 0), (guard_w, 0), (guard_w - 22, -34), (-guard_w + 22, -34)],
        # Handle.
        [(-handle_w, -34), (handle_w, -34), (handle_w, hb), (-handle_w, hb)],
        # Pommel diamond.
        [(0, hb + 8), (pommel, hb + 8 - pommel), (0, hb + 8 - 2 * pommel), (-pommel, hb + 8 - pommel)],
    ]


@hand_drawn("acies", "blade_flurry")
def _blade_flurry():
    img, draw = _canvas()
    polys = _dagger_polys(blade_w=70, blade_len=230, guard_w=130, handle_len=90, pommel=34, handle_w=26)
    # Three speed lines trailing behind the pommel, parallel to the blade.
    for x, top, bottom in ((-110, -340, -210), (0, -410, -280), (110, -340, -210)):
        polys.append([(x - 28, top), (x + 28, top), (x + 28, bottom), (x - 28, bottom)])
    _polys(draw, polys, angle=-45, offset=(256, 256), scale=0.56)
    return img


@hand_drawn("acies", "fan_of_knives")
def _fan_of_knives():
    img, draw = _canvas()
    # Solid fan sector opening upward from the bottom centre.
    draw.pieslice((256 - 190, 486 - 190, 256 + 190, 486 + 190), 194, 346, fill=255)
    # Rib cuts so the sector reads as an open fan.
    for a in (219, 244, 296, 321):
        th = math.radians(a)
        draw.line(
            (256 + 30 * math.cos(th), 486 + 30 * math.sin(th), 256 + 205 * math.cos(th), 486 + 205 * math.sin(th)),
            fill=0,
            width=22,
        )
    # One throwing knife pointing up in front of the fan, tall enough to
    # clear it: first a black outline to separate it, then the white knife.
    knife = _dagger_polys(blade_w=34, blade_len=230, guard_w=80, handle_len=84, pommel=28)
    _polys(draw, knife, angle=180, offset=(256, 232), scale=1.32, fill=0)
    _polys(draw, knife, angle=180, offset=(256, 232), scale=1.08, fill=255)
    return img


@hand_drawn("acies", "umbral_blades")
def _umbral_blades():
    img, draw = _canvas()
    # One crescent blade orbiting a small solid dot: a 270-degree band,
    # pointed at both ends, widest in the middle.
    _band(draw, (256, 256), 168, -45, 225, lambda t: 96 * math.sin(math.pi * t) ** 0.8)
    draw.ellipse((256 - 52, 256 - 52, 256 + 52, 256 + 52), fill=255)
    return img


@hand_drawn("acies", "killing_spree")
def _killing_spree():
    img, draw = _canvas()
    # One large dagger pointing down-left with a bold lightning zigzag
    # blink trail behind it.
    polys = _dagger_polys(blade_w=70, blade_len=270, guard_w=140, handle_len=90, pommel=42, handle_w=26)
    polys.append([
        (80, -430), (-70, -270), (-10, -270), (-100, -120),
        (50, -290), (-10, -290), (150, -430),
    ])
    _polys(draw, polys, angle=45, offset=(256, 256), scale=0.54)
    return img


@hand_drawn("acies", "shadow_double")
def _shadow_double():
    img, draw = _canvas()
    # One hooded bust; the right half dissolves into horizontal bars.
    draw.polygon(
        [
            (256, 40), (330, 96), (348, 196), (316, 262), (448, 352),
            (466, 476), (46, 476), (64, 352), (196, 262), (164, 196),
            (182, 96),
        ],
        fill=255,
    )
    # Notches between head and shoulders so the head reads as a head.
    draw.polygon([(316, 262), (380, 306), (330, 330), (300, 290)], fill=0)
    draw.polygon([(196, 262), (132, 306), (182, 330), (212, 290)], fill=0)
    for y in range(120, 474, 64):
        draw.rectangle((264, y, 512, y + 30), fill=0)
    return img


@hand_drawn("focus", "arcane_missiles")
def _arcane_missiles():
    img, draw = _canvas()
    # One seeking missile: a thick curved tail that shows it turning,
    # ending in a large bold kite head flying up and to the right.
    _band(draw, (340, 340), 150, 150, 250, lambda t: 30 + 50 * t)
    head = [(0, -185), (85, -15), (0, 55), (-85, -15)]
    draw.polygon(_rot(head, angle=70, offset=(327, 185), scale=1.0), fill=255)
    return img


@hand_drawn("gladius", "divine_storm")
def _divine_storm():
    img, draw = _canvas()
    # One broad sword pointing down inside a full ring of short rays.
    sword = _dagger_polys(blade_w=60, blade_len=250, guard_w=130, handle_len=70, pommel=36, handle_w=24)
    _polys(draw, sword, angle=0, offset=(256, 190), scale=0.62)
    for k in range(8):
        th = k * 45 + 22.5
        ray = [(-32, -185), (32, -185), (13, -265), (-13, -265)]
        _polys(draw, [ray], angle=th, offset=(256, 256), scale=1.0)
    return img


@hand_drawn("hasta", "army_of_the_dead")
def _army_of_the_dead():
    img, draw = _canvas()
    # One large hooded shade: ragged cloak, black face opening, skull.
    hood = [(256, 36), (352, 150), (396, 300), (420, 400)]
    ragged = [
        (420, 400), (388, 476), (356, 410), (322, 476), (288, 410),
        (256, 476), (224, 410), (190, 476), (156, 410), (124, 476), (92, 400),
    ]
    left = [(116, 300), (160, 150)]
    draw.polygon(hood + ragged + left, fill=255)
    # Face opening.
    draw.ellipse((150, 96, 362, 352), fill=0)
    draw.rectangle((150, 224, 362, 352), fill=0)
    # Skull: cranium, jaw, hollow eyes, nose.
    draw.ellipse((178, 122, 334, 268), fill=255)
    draw.polygon([(196, 240), (316, 240), (296, 330), (216, 330)], fill=255)
    draw.ellipse((204, 184, 248, 228), fill=0)
    draw.ellipse((264, 184, 308, 228), fill=0)
    draw.polygon([(256, 232), (276, 266), (236, 266)], fill=0)
    for x in (232, 256, 280):
        draw.line((x, 286, x, 330), fill=0, width=10)
    return img


@hand_drawn("hasta", "spearfield")
def _spearfield():
    img, draw = _canvas()
    # One broad spear tip rising out of a ground ring.
    draw.ellipse((70, 350, 442, 486), fill=255)
    draw.ellipse((102, 376, 410, 460), fill=0)
    draw.polygon([(256, 30), (352, 250), (256, 320), (160, 250)], fill=255)
    draw.rectangle((232, 290, 280, 440), fill=255)
    # Mid-rib cut in the blade.
    draw.line((256, 80, 256, 250), fill=0, width=14)
    return img


@hand_drawn("telum", "barrage")
def _barrage():
    img, draw = _canvas()
    # One arrow flying down-right, two repeat chevrons behind it on the
    # same axis.
    polys = [
        # Shaft and head.
        [(-32, -130), (32, -130), (32, 110), (-32, 110)],
        [(-95, 90), (95, 90), (0, 230)],
        # Fletching.
        [(-80, -210), (0, -130), (0, -60), (-80, -140)],
        [(80, -210), (0, -130), (0, -60), (80, -140)],
        # Two chevrons pointing along the flight direction.
        [(-95, -300), (0, -215), (95, -300), (95, -230), (0, -145), (-95, -230)],
        [(-95, -430), (0, -345), (95, -430), (95, -360), (0, -275), (-95, -360)],
    ]
    _polys(draw, polys, angle=-45, offset=(256, 256), scale=0.56)
    return img


@hand_drawn("telum", "blast_rain")
def _blast_rain():
    img, draw = _canvas()
    # One arrow falling straight down into a bold spiky burst.
    star = []
    for i in range(16):
        r = 142 if i % 2 == 0 else 60
        th = math.radians(i * 22.5 - 90)
        star.append((256 + r * math.cos(th), 370 + r * math.sin(th)))
    draw.polygon(star, fill=255)
    draw.rectangle((232, 20, 280, 280), fill=255)
    draw.polygon([(180, 250), (332, 250), (256, 360)], fill=255)
    draw.polygon([(176, 10), (232, 66), (232, 130), (176, 74)], fill=255)
    draw.polygon([(336, 10), (280, 66), (280, 130), (336, 74)], fill=255)
    return img


@hand_drawn("telum", "stampede")
def _stampede():
    img, draw = _canvas()
    # One charging horned beast head in profile, head lowered, speed
    # lines behind it.
    draw.polygon(
        [
            (176, 140), (340, 120), (404, 168), (490, 290), (478, 350),
            (396, 366), (340, 420), (252, 412), (190, 352), (176, 300),
        ],
        fill=255,
    )
    # Horn curving forward and up from the brow.
    _band(draw, (360, 110), 108, 12, 95, lambda t: 56 - 44 * t)
    # Eye and open-mouth cuts.
    draw.polygon([(300, 206), (348, 222), (312, 258), (276, 232)], fill=0)
    draw.polygon([(490, 310), (404, 330), (348, 408), (420, 400), (470, 352)], fill=0)
    # Speed lines behind the head.
    for y in (170, 250, 330):
        draw.rectangle((40, y, 140, y + 32), fill=255)
    return img




# ---------------------------------------------------------------------------
# Pipeline
# ---------------------------------------------------------------------------


def luminance_to_alpha(cell: Image.Image) -> Image.Image:
    """White-on-black 'L' image -> alpha channel with anti-aliased edges."""
    lo, hi = 24, 200
    lut = [0] * 256
    for v in range(256):
        a = (v - lo) / (hi - lo)
        lut[v] = max(0, min(255, round(a * 255)))
    return cell.point(lut)


def crop_glyph(alpha: Image.Image) -> Image.Image | None:
    """Bounding box of the meaningful glyph pixels (ignoring faint noise)."""
    solid = alpha.point(lambda v: 255 if v >= 96 else 0)
    bbox = solid.getbbox()
    if bbox is None:
        return None
    return alpha.crop(bbox)


def normalise(alpha_glyph: Image.Image) -> Image.Image:
    """Centre the glyph on a 128x128 pure-white RGBA icon at FILL coverage."""
    w, h = alpha_glyph.size
    target = FILL * ICON_SIZE
    scale = target / max(w, h)
    nw = max(1, round(w * scale))
    nh = max(1, round(h * scale))
    resized = alpha_glyph.resize((nw, nh), Image.LANCZOS)
    out_alpha = Image.new("L", (ICON_SIZE, ICON_SIZE), 0)
    out_alpha.paste(resized, ((ICON_SIZE - nw) // 2, (ICON_SIZE - nh) // 2))
    icon = Image.new("RGBA", (ICON_SIZE, ICON_SIZE), (255, 255, 255, 0))
    icon.putalpha(out_alpha)
    return icon


def cut_cell(sheet: Image.Image, index: int) -> Image.Image:
    """Cell `index` (row-major 3x3) as an 'L' image, gutters trimmed."""
    w, h = sheet.size
    r, c = divmod(index, 3)
    cw, ch = w / 3, h / 3
    # Trim 3% off each cell edge so a neighbour glyph bleeding over the
    # third-lines never lands in this cell's bounding box.
    mx, my = cw * 0.03, ch * 0.03
    box = (round(c * cw + mx), round(r * ch + my), round((c + 1) * cw - mx), round((r + 1) * ch - my))
    return sheet.convert("L").crop(box)


def build_icons() -> dict[tuple[str, str], Image.Image]:
    icons: dict[tuple[str, str], Image.Image] = {}
    for sheet_name, cells in SHEETS.items():
        sheet = Image.open(SOURCE / sheet_name)
        for index, (category, key) in enumerate(cells):
            if (category, key) in HAND_DRAWN:
                continue
            alpha = luminance_to_alpha(cut_cell(sheet, index))
            glyph = crop_glyph(alpha)
            if glyph is None:
                raise SystemExit(f"{sheet_name} cell {index} ({category}/{key}): no glyph found")
            icons[(category, key)] = normalise(glyph)
    for file_name, (category, key) in SINGLES.items():
        if (category, key) in HAND_DRAWN:
            continue
        alpha = luminance_to_alpha(Image.open(SOURCE / file_name).convert("L"))
        glyph = crop_glyph(alpha)
        if glyph is None:
            raise SystemExit(f"{file_name} ({category}/{key}): no glyph found")
        icons[(category, key)] = normalise(glyph)
    for (category, key), fn in HAND_DRAWN.items():
        img = fn()
        glyph = crop_glyph(luminance_to_alpha(img))
        if glyph is None:
            raise SystemExit(f"hand-drawn {category}/{key}: empty drawing")
        icons[(category, key)] = normalise(glyph)
    return icons


def write_icons(icons: dict[tuple[str, str], Image.Image]) -> None:
    for category in CATEGORY_ORDER:
        folder = ICONS / category
        folder.mkdir(parents=True, exist_ok=True)
        wanted = {key for cat, key in icons if cat == category}
        for stray in folder.glob("*"):
            if stray.stem not in wanted:
                stray.unlink()
    for (category, key), icon in sorted(icons.items()):
        icon.save(ICONS / category / f"{key}.png")


def build_review(icons: dict[tuple[str, str], Image.Image]) -> None:
    bg = (0x20, 0x24, 0x2C, 255)
    font = ImageFont.load_default()
    cell_w, cell_h = 180, 196
    per_cat = 12  # 3 ultimates + 9 abilities
    width = cell_w * len(CATEGORY_ORDER)
    height = cell_h * per_cat + 28
    sheet = Image.new("RGBA", (width, height), bg)
    draw = ImageDraw.Draw(sheet)
    for col, category in enumerate(CATEGORY_ORDER):
        x0 = col * cell_w
        draw.text((x0 + 8, 6), category.upper(), fill=(255, 255, 255, 255), font=font)
        keys = ULTIMATES[category] + [
            key
            for cells in SHEETS.values()
            for cat, key in cells
            if cat == category and key not in ULTIMATES[category]
        ]
        for row, key in enumerate(keys):
            icon = icons[(category, key)]
            y0 = 28 + row * cell_h
            sheet.alpha_composite(icon, (x0 + 8, y0 + 8))
            small = icon.resize((36, 36), Image.LANCZOS)
            sheet.alpha_composite(small, (x0 + 140, y0 + 8))
            draw.text((x0 + 8, y0 + 140), key, fill=(200, 205, 215, 255), font=font)
            if row < 3:
                draw.text((x0 + 140, y0 + 48), "ULT", fill=(240, 190, 90, 255), font=font)
    sheet.save(REVIEW)


def main() -> None:
    icons = build_icons()
    expected = 6 * 12
    if len(icons) != expected:
        raise SystemExit(f"expected {expected} icons, built {len(icons)}")
    write_icons(icons)
    build_review(icons)
    print(f"wrote {len(icons)} icons to {ICONS} and review sheet {REVIEW}")


if __name__ == "__main__":
    main()
