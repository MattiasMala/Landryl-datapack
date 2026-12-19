"""Turning the pictures of art/vfx/source into real pixel-art sprites.

The image models give pictures of about 1024 px with fake pixels of irregular size on a
nearly black background. These functions make a sprite out of one: cut the subject off the
background (a flood fill from the borders, so dark parts inside the subject stay), crop,
scale down by averaging, make the transparency hard, and snap the tones: to the five greys
of a ramp sprite (landryl/palette.py) or to a short palette for a coloured sprite.

tools/build_vfx_icons.py drives them, one call per sprite.
"""

from collections import Counter, deque

from PIL import Image

from landryl.palette import TONES

__all__ = [
    "remove_background",
    "crop_subject",
    "split_columns",
    "split_grid",
    "fit",
    "fit_scale",
    "snap_ramp",
    "limit_colours",
    "despeckle",
    "fill_holes",
    "outline",
    "lift_shadows",
    "icon",
    "MARK_GRIP",
    "MARK_JUDGED",
]

RAMP = sorted(TONES.values())  # 56, 108, 170, 214, 255


def remove_background(image: Image.Image, tolerance: int = 60, everywhere: bool = False) -> Image.Image:
    """The picture with the nearly black background made transparent.

    A flood fill walks from the border over every pixel whose brightest channel is at most
    `tolerance`, so dark pixels inside the subject (an eye socket, a crack) stay opaque.
    With `everywhere`, every dark pixel goes instead, even enclosed ones: for icons where a
    sealed pocket of background (the inside of a ring) must stay empty.
    """
    source = image.convert("RGBA")
    width, height = source.size
    pixels = source.load()

    if everywhere:
        source.putdata([(0, 0, 0, 0) if max(r, g, b) <= tolerance else (r, g, b, a) for r, g, b, a in source.getdata()])
        return source

    def dark(x: int, y: int) -> bool:
        r, g, b, a = pixels[x, y]
        return a == 0 or max(r, g, b) <= tolerance

    seen = bytearray(width * height)
    queue = deque()
    for x in range(width):
        for y in (0, height - 1):
            if not seen[y * width + x] and dark(x, y):
                seen[y * width + x] = 1
                queue.append((x, y))
    for y in range(height):
        for x in (0, width - 1):
            if not seen[y * width + x] and dark(x, y):
                seen[y * width + x] = 1
                queue.append((x, y))
    while queue:
        x, y = queue.popleft()
        pixels[x, y] = (0, 0, 0, 0)
        for nx, ny in ((x - 1, y), (x + 1, y), (x, y - 1), (x, y + 1)):
            if 0 <= nx < width and 0 <= ny < height and not seen[ny * width + nx] and dark(nx, ny):
                seen[ny * width + nx] = 1
                queue.append((nx, ny))
    return source


def crop_subject(image: Image.Image) -> Image.Image:
    """The picture cropped to its opaque pixels."""
    box = image.getchannel("A").getbbox()
    return image.crop(box) if box else image


def split_columns(image: Image.Image, parts: int) -> list[Image.Image]:
    """The picture cut into `parts` columns of equal width, each cropped to its subject.

    For a picture that holds the frames of an animation side by side.
    """
    width = image.width // parts
    return [crop_subject(image.crop((i * width, 0, (i + 1) * width, image.height))) for i in range(parts)]


def split_grid(image: Image.Image, columns: int, rows: int) -> list[Image.Image]:
    """The picture cut into a grid of equal cells, row by row, each cropped to its subject."""
    cell_w, cell_h = image.width // columns, image.height // rows
    return [
        crop_subject(image.crop((x * cell_w, y * cell_h, (x + 1) * cell_w, (y + 1) * cell_h)))
        for y in range(rows)
        for x in range(columns)
    ]


def fit_scale(subject: Image.Image, size: tuple[int, int], anchor: str = "center", margin: int = 1) -> float:
    """The shrink factor `fit` would use for this subject."""
    width, height = size
    box_w = width - 2 * margin if anchor != "right" else width - margin
    box_h = height - 2 * margin if anchor != "bottom" else height - margin
    return min(box_w / subject.width, box_h / subject.height)


def fit(
    subject: Image.Image,
    size: tuple[int, int],
    anchor: str = "center",
    alpha_cut: int = 112,
    margin: int = 1,
    scale: float | None = None,
) -> Image.Image:
    """The subject scaled down by averaging into a sprite of `size`, with hard transparency.

    `anchor` places the subject in the sprite: "center", "bottom" (a standing sprite touches
    the ground), "right" (a sprite that looks to a side hugs its facing edge). The free side
    keeps `margin` pixels. `alpha_cut` is the coverage (0-255) a sprite pixel needs to be
    kept: lower keeps thin wisps, higher trims fringes. The frames of one animation share
    the smallest `scale` (see `fit_scale`), so the subject keeps one size while its sparks
    and wisps change.
    """
    width, height = size
    if scale is None:
        scale = fit_scale(subject, size, anchor, margin)
    new_w = max(1, round(subject.width * scale))
    new_h = max(1, round(subject.height * scale))

    # average each cell on premultiplied colours, so transparent background pulls no colour in
    premultiplied = Image.new("RGBA", subject.size)
    premultiplied.putdata([(r * a // 255, g * a // 255, b * a // 255, a) for r, g, b, a in subject.getdata()])
    small = premultiplied.resize((new_w, new_h), Image.Resampling.BOX)
    hard = [
        ((min(255, r * 255 // a), min(255, g * 255 // a), min(255, b * 255 // a), 255) if a >= alpha_cut else (0, 0, 0, 0))
        for r, g, b, a in small.getdata()
    ]
    cell = Image.new("RGBA", (new_w, new_h))
    cell.putdata(hard)

    x = (width - new_w) // 2 if anchor != "right" else width - margin - new_w
    y = (height - new_h) // 2 if anchor != "bottom" else height - new_h
    sprite = Image.new("RGBA", size)
    sprite.paste(cell, (x, y))
    return sprite


def snap_ramp(image: Image.Image, thresholds: tuple[int, int, int, int] = (82, 139, 192, 235)) -> Image.Image:
    """The sprite in the five greys of a ramp sprite (landryl/palette.py TONES).

    Each opaque pixel's luminance falls into one of five bins; `thresholds` are the four
    bin borders. Nudge them per sprite when a picture leans dark or washed out.
    """
    result = Image.new("RGBA", image.size)
    data = []
    for r, g, b, a in image.convert("RGBA").getdata():
        if not a:
            data.append((0, 0, 0, 0))
            continue
        luminance = (r * 54 + g * 183 + b * 19) // 256
        tone = RAMP[sum(luminance > border for border in thresholds)]
        data.append((tone, tone, tone, 255))
    result.putdata(data)
    return result


def limit_colours(image: Image.Image, count: int = 12) -> Image.Image:
    """The sprite with at most `count` flat colours, no dithering; transparency kept."""
    opaque = [(r, g, b) for r, g, b, a in image.convert("RGBA").getdata() if a]
    if len(set(opaque)) <= count:
        return image.convert("RGBA")
    chart = Image.new("RGB", (len(opaque), 1))
    chart.putdata(opaque)
    palette = chart.quantize(count, method=Image.Quantize.MEDIANCUT, dither=Image.Dither.NONE)
    colours = iter(palette.convert("RGB").getdata())
    result = Image.new("RGBA", image.size)
    result.putdata([(*next(colours), 255) if a else (0, 0, 0, 0) for r, g, b, a in image.convert("RGBA").getdata()])
    return result


def _components(opaque: set[tuple[int, int]]) -> list[set[tuple[int, int]]]:
    components, left = [], set(opaque)
    while left:
        queue = deque([left.pop()])
        component = {queue[0]}
        while queue:
            x, y = queue.popleft()
            for near in ((x - 1, y), (x + 1, y), (x, y - 1), (x, y + 1)):
                if near in left:
                    left.discard(near)
                    component.add(near)
                    queue.append(near)
        components.append(component)
    return components


def despeckle(image: Image.Image, smallest: int = 3) -> Image.Image:
    """The sprite without opaque islands of fewer than `smallest` pixels (stray dust)."""
    result = image.convert("RGBA")
    pixels = result.load()
    opaque = {(x, y) for x in range(result.width) for y in range(result.height) if pixels[x, y][3]}
    for component in _components(opaque):
        if len(component) < smallest:
            for x, y in component:
                pixels[x, y] = (0, 0, 0, 0)
    return result


def fill_holes(image: Image.Image, largest: int = 2) -> Image.Image:
    """The sprite with transparent holes of at most `largest` pixels filled.

    A hole (a transparent pocket that does not touch the border) takes the commonest colour
    around it. Real openings (an eye socket wanted empty) stay if they are bigger.
    """
    result = image.convert("RGBA")
    pixels = result.load()
    clear = {(x, y) for x in range(result.width) for y in range(result.height) if not pixels[x, y][3]}
    for component in _components(clear):
        if len(component) > largest or any(x in (0, result.width - 1) or y in (0, result.height - 1) for x, y in component):
            continue
        rim = Counter()
        for x, y in component:
            for nx, ny in ((x - 1, y), (x + 1, y), (x, y - 1), (x, y + 1)):
                if (nx, ny) not in component and 0 <= nx < result.width and 0 <= ny < result.height:
                    rim[pixels[nx, ny]] += 1
        for x, y in component:
            pixels[x, y] = rim.most_common(1)[0][0]
    return result


def outline(image: Image.Image, colour: tuple[int, int, int] | None = None) -> Image.Image:
    """The sprite with a 1 px outline in `colour` on the transparent side of the silhouette.

    Without `colour`, the darkest grey of the ramp. Use it where a sprite must read on a
    bright background and its scale left the margin free; the sprite must not already touch
    the edge on a side that gets outlined.
    """
    tone = colour or (RAMP[0], RAMP[0], RAMP[0])
    result = image.convert("RGBA")
    pixels = result.load()
    edge = set()
    for x in range(result.width):
        for y in range(result.height):
            if pixels[x, y][3]:
                continue
            if any(
                0 <= nx < result.width and 0 <= ny < result.height and pixels[nx, ny][3]
                for nx, ny in ((x - 1, y), (x + 1, y), (x, y - 1), (x, y + 1))
            ):
                edge.add((x, y))
    for x, y in edge:
        pixels[x, y] = (*tone, 255)
    return result


def lift_shadows(image: Image.Image, floor: int) -> Image.Image:
    """The sprite with its darkest tones lifted to at least `floor` brightness.

    A linear lift of every opaque pixel: black becomes `floor`, white stays white. For a
    frame that came out nearly black (the dim state of the trap) and would vanish on dark
    ground.
    """
    result = Image.new("RGBA", image.size)
    result.putdata(
        [
            (
                (floor + r * (255 - floor) // 255, floor + g * (255 - floor) // 255, floor + b * (255 - floor) // 255, a)
                if a
                else (0, 0, 0, 0)
            )
            for r, g, b, a in image.convert("RGBA").getdata()
        ]
    )
    return result


def icon(rows: list[str]) -> Image.Image:
    """A hand-drawn ramp sprite from rows of tone digits.

    `.` is transparent; `1`-`5` are the five greys of landryl/palette.py TONES, darkest to
    core. All rows must be as long as the first.
    """
    width, height = len(rows[0]), len(rows)
    if any(len(row) != width for row in rows):
        raise ValueError("every row of an icon must be as long as the first")
    result = Image.new("RGBA", (width, height))
    result.putdata(
        [(RAMP[int(cell) - 1],) * 3 + (255,) if cell != "." else (0, 0, 0, 0) for row in rows for cell in row]
    )
    return result


# Icons drawn by hand where the generated pictures did not read at 16x16.

# mark_grip: a small skull seen from the front
MARK_GRIP = [
    "................",
    "....11111111....",
    "...1444444441...",
    "..144444444441..",
    "..145444444541..",
    "..141144441141..",
    "..141144441141..",
    "..144444444441..",
    "..144441144441..",
    "...1444114441...",
    "....14444441....",
    "....14414411....",
    "....14414411....",
    ".....111111.....",
    "................",
    "................",
]

# mark_judged: a small war hammer under an open halo ring
MARK_JUDGED = [
    "................",
    ".....455554.....",
    "....4......4....",
    ".....444444.....",
    "................",
    "..111111111111..",
    "..145555555541..",
    "..144444444441..",
    "..111111111111..",
    "......1431......",
    "......1431......",
    "......1431......",
    "......1431......",
    "......1441......",
    ".......11.......",
    "................",
]
