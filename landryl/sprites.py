"""The effect sprites drawn by code (art/vfx/README.md, table "Sprites drawn by code").

One function per sprite returns its frames as PIL RGBA images, drawn pixel by pixel from
geometry: distance to a curve, angle along an arc, seeded noise. All are ramp sprites: greys
only (R = G = B) in the five tones of landryl/palette.py, alpha 0 or 255, no anti-aliasing.
Fades use thinner shapes, darker tones, dashes and ordered dithering, never partial alpha.
`SPRITES` maps sprite name to function; `PARTICLES` holds the 16x16 pure-white particle
textures. tools/build_vfx.py writes everything into art/vfx/.
"""

import random
from functools import partial

import numpy as np
from PIL import Image

from landryl.palette import TONES

SHADOW, EDGE, MAIN, LIGHT, CORE = (TONES[k] for k in ("shadow", "edge", "main", "light", "core"))

# 4x4 Bayer matrix as thresholds in (0, 1): `mask & (_bayer(w, h) > share)` drops `share`
# of the pixels in an ordered pattern.
_BAYER = (np.array([[0, 8, 2, 10], [12, 4, 14, 6], [3, 11, 1, 9], [15, 7, 13, 5]]) + 0.5) / 16.0


def _bayer(width: int, height: int) -> np.ndarray:
    return np.tile(_BAYER, ((height + 3) // 4, (width + 3) // 4))[:height, :width]


def _image(tones: np.ndarray) -> Image.Image:
    """A tone array (0 = transparent, else a grey) as an RGBA image."""
    grey = tones.astype(np.uint8)
    alpha = np.where(tones > 0, 255, 0).astype(np.uint8)
    return Image.fromarray(np.dstack([grey, grey, grey, alpha]), "RGBA")


def _grid(width: int, height: int) -> tuple[np.ndarray, np.ndarray]:
    """The centre coordinates of every pixel."""
    y, x = np.mgrid[0:height, 0:width]
    return x + 0.5, y + 0.5


def _polar(size: int) -> tuple[np.ndarray, np.ndarray]:
    """Distance and angle (degrees, 0 = up, positive = right) from the centre of a square."""
    xx, yy = _grid(size, size)
    dx, dy = xx - size / 2, yy - size / 2
    return np.hypot(dx, dy), np.degrees(np.arctan2(dx, -dy))


def _point(size: int, angle: float, radius: float) -> tuple[float, float]:
    """The point at `radius` pixels from the centre, towards `angle` (0 = up, + = right)."""
    a = np.radians(angle)
    return size / 2 + radius * np.sin(a), size / 2 - radius * np.cos(a)


def _shift(mask: np.ndarray, down: int, right: int) -> np.ndarray:
    """The mask moved by (down, right), new pixels empty."""
    out = np.zeros_like(mask)
    h, w = mask.shape
    ys = slice(max(down, 0), h + min(down, 0))
    xs = slice(max(right, 0), w + min(right, 0))
    out[ys, xs] = mask[slice(max(-down, 0), h + min(-down, 0)), slice(max(-right, 0), w + min(-right, 0))]
    return out


def _erode(mask: np.ndarray, steps: int = 1) -> np.ndarray:
    """The mask without its outer `steps` pixels (the canvas border counts as filled)."""
    for _ in range(steps):
        padded = np.pad(mask, 1, mode="edge")
        mask = padded[1:-1, 1:-1] & padded[:-2, 1:-1] & padded[2:, 1:-1] & padded[1:-1, :-2] & padded[1:-1, 2:]
    return mask


def _polyline(width: int, height: int, points: list[tuple[float, float]]) -> tuple[np.ndarray, np.ndarray]:
    """Distance of every pixel to the polyline, and the position 0-1 along it of the
    nearest point."""
    xx, yy = _grid(width, height)
    best = np.full((height, width), 1e9)
    pos = np.zeros((height, width))
    lengths = [np.hypot(x1 - x0, y1 - y0) for (x0, y0), (x1, y1) in zip(points, points[1:])]
    total = sum(lengths) or 1.0
    run = 0.0
    for ((x0, y0), (x1, y1)), length in zip(zip(points, points[1:]), lengths):
        vx, vy = x1 - x0, y1 - y0
        t = np.clip(((xx - x0) * vx + (yy - y0) * vy) / (length * length or 1.0), 0.0, 1.0)
        d = np.hypot(xx - (x0 + t * vx), yy - (y0 + t * vy))
        closer = d < best
        best[closer] = d[closer]
        pos[closer] = (run + t[closer] * length) / total
        run += length
    return best, pos


def _stamp(tones: np.ndarray, x: float, y: float, tone: int, size: int = 1) -> None:
    """`size` x `size` pixels at (x, y), clipped at the canvas edge."""
    h, w = tones.shape
    xi, yi = int(round(x - size / 2)), int(round(y - size / 2))
    tones[max(yi, 0):max(yi + size, 0), max(xi, 0):max(xi + size, 0)] = tone


def _arc_band(size: int, radius, start: float, sweep: float, direction: int, depth_of):
    """A band inside the circle `radius`: from angle `start`, `sweep` degrees towards
    `direction` (+1 = clockwise). `depth_of(t)` is the band depth in px at position t.
    Returns (band mask, position 0-1, distance inward from the outer edge, depth)."""
    r, ang = _polar(size)
    t = ((direction * (ang - start)) % 360.0) / sweep
    depth = depth_of(np.clip(t, 0.0, 1.0))
    d_out = radius - r
    band = (t <= 1.0) & (d_out >= 0) & (d_out <= depth)
    return band, t, d_out, depth


def _cut_tones(tones, band, t, d_out, depth) -> None:
    """The tone structure of a cut: core on the outer (leading) edge, a light band, the
    main body, a darker inner edge."""
    tones[band] = MAIN
    tones[band & (depth - d_out <= 1.0) & (depth >= 3.0) & (d_out > 2.2)] = EDGE
    tones[band & (d_out <= 2.2) & (depth >= 5.0)] = LIGHT
    tones[band & (d_out <= 1.1)] = np.where(depth[band & (d_out <= 1.1)] >= 2.5, CORE, LIGHT)


# --- cuts -----------------------------------------------------------------------------------


def slash() -> list[Image.Image]:
    """A blade cut from above: a crescent on a circle of radius 30, right to left."""
    frames = []
    # frame 0: thin arc +75..+35, bright head at the leading (+35) end
    tones = np.zeros((64, 64))
    band, t, d_out, _ = _arc_band(64, 30.0, 75, 40, -1, lambda t: 1.4 + 2.4 * np.sin(np.pi * t) ** 0.8)
    tones[band] = LIGHT
    tones[band & (t < 0.25)] = MAIN
    tones[band & (t > 0.7)] = CORE
    frames.append(_image(tones))
    # frame 1: +75..-20, thick
    tones = np.zeros((64, 64))
    band, t, d_out, depth = _arc_band(64, 30.0, 75, 95, -1, lambda t: 5.5 * np.sin(np.pi * t) ** 0.75 + 0.5)
    _cut_tones(tones, band, t, d_out, depth)
    frames.append(_image(tones))
    # frame 2: the whole arc +75..-75, thickest in the middle, pointed ends, core outside
    tones = np.zeros((64, 64))
    band, t, d_out, depth = _arc_band(64, 30.0, 75, 150, -1, lambda t: 7.0 * np.sin(np.pi * t) ** 0.6)
    _cut_tones(tones, band, t, d_out, depth)
    frames.append(_image(tones))
    # frame 3: +30..-75, thinner, the tail broken into dashes
    tones = np.zeros((64, 64))
    band, t, d_out, depth = _arc_band(64, 30.0, 30, 105, -1, lambda t: 4.0 * np.sin(np.pi * t) ** 0.7 + 0.3)
    band &= (t > 0.45) | ((t * 22.0) % 2.0 < 1.1)  # the tail breaks up
    tones[band] = MAIN
    tones[band & (t < 0.3)] = EDGE
    tones[band & (d_out <= 1.2) & (t > 0.35)] = LIGHT
    tones[band & (d_out <= 1.0) & (t > 0.75)] = CORE
    frames.append(_image(tones))
    # frame 4: a few wisps near the end of the swing
    tones = np.zeros((64, 64))
    bay = _bayer(64, 64)
    for radius, start, sweep, tone in ((30.0, -40, 16, MAIN), (27.0, -48, 20, EDGE), (29.5, -64, 11, EDGE)):
        band, t, d_out, _ = _arc_band(64, radius, start, sweep, -1, lambda t: 1.0 + 1.1 * np.sin(np.pi * t))
        tones[band & (bay > 0.22)] = tone
    frames.append(_image(tones))
    return frames


def spin() -> list[Image.Image]:
    """A cut all around: an arc growing clockwise from ahead into a full ring."""
    frames = []
    r, ang = _polar(64)
    a = ang % 360.0  # 0 ahead, clockwise
    for sweep in (120.0, 240.0):
        tones = np.zeros((64, 64))
        band, t, d_out, depth = _arc_band(64, 29.0, 0, sweep, 1, lambda t: 1.0 + 5.0 * t ** 1.2)
        _cut_tones(tones, band, t, d_out, depth)
        hx, hy = _point(64, sweep, 26.5)  # a bright head at the leading end
        head = np.hypot(_grid(64, 64)[0] - hx, _grid(64, 64)[1] - hy) <= 3.2
        tones[head] = LIGHT
        tones[head & (r > 27.0)] = CORE
        frames.append(_image(tones))
    # frame 2: the full ring with a bright head
    tones = np.zeros((64, 64))
    band = (r <= 29.0) & (r >= 23.0)
    d_out = 29.0 - r
    tones[band] = MAIN
    tones[band & (29.0 - r >= 5.0)] = EDGE
    tones[band & (d_out <= 1.8)] = LIGHT
    head = band & (a >= 315.0)
    tones[head & (d_out <= 3.5)] = LIGHT
    tones[head & (d_out <= 1.8)] = CORE
    frames.append(_image(tones))
    # frame 3: thinner, broken into 7 dashes
    tones = np.zeros((64, 64))
    band = (r <= 29.5) & (r >= 26.8) & ((a * 7.0 / 360.0) % 1.0 < 0.62)
    tones[band] = MAIN
    tones[band & (r >= 28.4)] = LIGHT
    frames.append(_image(tones))
    # frame 4: sparse dots
    tones = np.zeros((64, 64))
    rng = random.Random(41)
    for _ in range(11):
        x, y = _point(64, rng.uniform(0, 360), rng.uniform(27, 31))
        _stamp(tones, x, y, rng.choice((MAIN, EDGE, EDGE)), rng.choice((1, 1, 2)))
    frames.append(_image(tones))
    return frames


def cross() -> list[Image.Image]:
    """Two cuts crossing in an X: tapered streaks with a white core."""
    across = [(26.5, 5.5), (5.5, 26.5)]  # the first cut, top right to bottom left
    down = [(5.5, 5.5), (26.5, 26.5)]
    frames = []
    for cuts, scale, bright in (([across], 1.0, True), ([across, down], 1.0, True), ([across, down], 0.65, False)):
        tones = np.zeros((32, 32))
        for points in cuts:
            dist, pos = _polyline(32, 32, points)
            hw = (0.35 + 1.3 * np.sin(np.pi * pos) ** 0.7) * scale
            m = dist <= hw
            tones[m] = LIGHT if bright else MAIN
            tones[m & ((pos < 0.12) | (pos > 0.88))] = MAIN if bright else EDGE
            if bright:
                tones[m & (dist <= 0.55) & (pos > 0.2) & (pos < 0.8)] = CORE
            else:
                tones[m & (dist <= 0.5) & (pos > 0.25) & (pos < 0.75)] = LIGHT
        frames.append(_image(tones))
    tones = np.zeros((32, 32))  # frame 3: sparse dashes
    for points in (across, down):
        dist, pos = _polyline(32, 32, points)
        m = (dist <= 0.6) & ((pos * 9.0) % 1.0 < 0.45)
        tones[m] = np.where((pos[m] * 9.0).astype(int) % 2 == 0, MAIN, EDGE)
    frames.append(_image(tones))
    return frames


def claw() -> list[Image.Image]:
    """Three curved claw marks, top right to bottom left, the middle one longest."""
    u = 1 / np.sqrt(2)

    def mark(offset: float, length: float) -> list[tuple[float, float]]:
        cx, cy = 16.0 + offset * u, 16.0 + offset * u
        points = []
        for i in range(13):
            t = i / 12
            along = (0.5 - t) * length
            bow = 2.6 * np.sin(np.pi * t)
            points.append((cx + along * u + bow * u, cy - along * u + bow * u))
        return points

    marks = [mark(-7.5, 19), mark(0, 24), mark(7.5, 17)]
    frames = []
    for chosen, scale, bright in ((marks[:2], 1.0, True), (marks, 1.0, True), (marks, 0.7, False)):
        tones = np.zeros((32, 32))
        for points in chosen:
            dist, pos = _polyline(32, 32, points)
            hw = (0.3 + 1.15 * np.sin(np.pi * pos) ** 0.8) * scale
            m = dist <= hw
            tones[m] = LIGHT if bright else MAIN
            tones[m & ((pos < 0.15) | (pos > 0.85))] = MAIN if bright else EDGE
            if bright:
                tones[m & (dist <= 0.5) & (pos > 0.25) & (pos < 0.75)] = CORE
        frames.append(_image(tones))
    tones = np.zeros((32, 32))  # frame 3: dashes
    for points in marks:
        dist, pos = _polyline(32, 32, points)
        m = (dist <= 0.55) & ((pos * 7.0) % 1.0 < 0.5)
        tones[m] = np.where((pos[m] * 7.0).astype(int) % 2 == 0, EDGE, MAIN)
    frames.append(_image(tones))
    return frames


def blades() -> list[Image.Image]:
    """Three shadow blades circling the caster, from above; two frames shimmer."""
    frames = []
    for f in range(2):
        tones = np.zeros((64, 64))
        for k in range(3):
            start = 15.0 + 120.0 * k
            band, t, d_out, depth = _arc_band(64, 27.5, start, 50.0, 1,
                                              lambda t: 5.0 * np.sin(np.pi * t) ** 0.7)
            tones[band] = MAIN
            tones[band & (depth - d_out <= 1.0) & (depth >= 3.0) & (d_out > 1.6)] = EDGE
            tones[band & (d_out <= 1.6) & (depth >= 4.0)] = LIGHT
            tones[band & (d_out <= 0.9) & (t > 0.25)] = CORE  # the cutting edge, outer side
            tones[band & (t > 0.86)] = LIGHT  # the sharp leading tip
            tones[band & (t > 0.93)] = CORE
            glint = 0.42 + 0.2 * f  # a glint that moves between the frames
            tones[band & (np.abs(t - glint) < 0.045) & (d_out <= 2.4)] = CORE
            sweep = 15.0 + 7.0 * f  # the dashed trail, one step longer in frame 1
            trail, tt, _, _ = _arc_band(64, 26.5, start - 5.0 - sweep, sweep, 1,
                                        lambda t: 1.6 + 0.0 * t)
            dash = trail & ((tt * 3.0) % 1.0 < 0.55)
            tones[dash] = EDGE
            tones[dash & (tt > 0.66)] = MAIN
        frames.append(_image(tones))
    return frames


# --- impacts and twinkles -------------------------------------------------------------------


def _rays(size: int, directions: list[float], r0: float, r1: float, width: float) -> tuple[np.ndarray, np.ndarray]:
    """Strokes pointing out from the centre: mask and position 0-1 along each stroke."""
    mask = np.zeros((size, size), dtype=bool)
    pos = np.zeros((size, size))
    for angle in directions:
        dist, t = _polyline(size, size, [_point(size, angle, r0), _point(size, angle, r1)])
        m = dist <= width * (1.0 - t) + 0.4
        mask |= m
        pos[m] = np.maximum(pos[m], t[m])
    return mask, pos


def burst() -> list[Image.Image]:
    """An impact: a star that pops, then its rays leave the centre and scatter."""
    r, _ = _polar(32)
    axes = [0.0, 90.0, 180.0, 270.0]
    diagonals = [45.0, 135.0, 225.0, 315.0]
    frames = []
    tones = np.zeros((32, 32))  # frame 0: a small four-point star
    m, _ = _rays(32, axes, 0, 6, 1.7)
    tones[m] = LIGHT
    tones[r <= 1.7] = CORE
    frames.append(_image(tones))
    tones = np.zeros((32, 32))  # frame 1: an eight-point star, white core
    m, t = _rays(32, axes, 0, 10, 2.1)
    tones[m] = LIGHT
    m2, _ = _rays(32, diagonals, 0, 7.5, 1.7)
    tones[m2] = LIGHT
    tones[(m | m2) & (r <= 4.5)] = CORE
    frames.append(_image(tones))
    tones = np.zeros((32, 32))  # frame 2: the rays leave the centre
    m, t = _rays(32, axes + diagonals, 6, 13, 1.5)
    tones[m] = LIGHT
    tones[m & (t > 0.65)] = MAIN
    frames.append(_image(tones))
    tones = np.zeros((32, 32))  # frame 3: further, thinner, darker
    m, t = _rays(32, axes + diagonals, 10, 15, 0.9)
    tones[m] = MAIN
    tones[m & (t > 0.6)] = EDGE
    frames.append(_image(tones))
    tones = np.zeros((32, 32))  # frame 4: a few dots
    rng = random.Random(7)
    for angle in (10, 80, 130, 200, 265, 340):
        x, y = _point(32, angle + rng.uniform(-8, 8), rng.uniform(13.5, 15))
        _stamp(tones, x, y, EDGE if rng.random() < 0.7 else MAIN)
    frames.append(_image(tones))
    return frames


def spark() -> list[Image.Image]:
    """A twinkle: a cross that grows into a thin star, then only the tips."""
    frames = []
    tones = np.zeros((16, 16))  # frame 0: a cross of 3 px
    for dx, dy in ((0, 0), (1, 0), (-1, 0), (0, 1), (0, -1)):
        tones[8 + dy, 8 + dx] = LIGHT
    tones[8, 8] = CORE
    frames.append(_image(tones))
    tones = np.zeros((16, 16))  # frame 1: a four-point star of 7 px, white centre
    for i in range(1, 4):
        for dx, dy in ((i, 0), (-i, 0), (0, i), (0, -i)):
            tones[8 + dy, 8 + dx] = LIGHT
    for dx, dy in ((1, 1), (1, -1), (-1, 1), (-1, -1)):
        tones[8 + dy, 8 + dx] = MAIN
    tones[8, 8] = CORE
    frames.append(_image(tones))
    tones = np.zeros((16, 16))  # frame 2: a thin star of 11 px
    for i in range(1, 6):
        tone = LIGHT if i <= 2 else MAIN
        for dx, dy in ((i, 0), (-i, 0), (0, i), (0, -i)):
            tones[8 + dy, 8 + dx] = tone
    tones[8, 8] = LIGHT
    frames.append(_image(tones))
    tones = np.zeros((16, 16))  # frame 3: four dots at the tips
    for dx, dy in ((5, 0), (-5, 0), (0, 5), (0, -5)):
        tones[8 + dy, 8 + dx] = EDGE
    frames.append(_image(tones))
    return frames


def heal() -> list[Image.Image]:
    """Healing motes: three plus signs and a few dots, rising and twinkling."""
    pluses = [(10, 25, 2), (21, 29, 1), (16, 33, 1)]  # x, start y, arm length
    dots = [(7, 30), (24, 33), (13, 37), (27, 26)]
    twinkle = (LIGHT, CORE, LIGHT, MAIN, LIGHT)
    frames = []
    for f in range(5):
        tones = np.zeros((32, 32))
        for i, (x, y0, arm) in enumerate(pluses):
            if f == 4 and i == 2:
                continue  # fewer motes at the end
            y = y0 - 3 * f
            tone = MAIN if f == 4 else twinkle[(f + 2 * i) % 5]
            for d in range(1, arm + 1):
                for dx, dy in ((d, 0), (-d, 0), (0, d), (0, -d)):
                    if 0 <= y + dy < 32:
                        tones[y + dy, x + dx] = tone
            if 0 <= y < 32:
                tones[y, x] = CORE if tone in (CORE, LIGHT) and f < 4 else tone
        for j, (x, y0) in enumerate(dots):
            if (f + j) % 4 == 3 or (f == 4 and j > 1):
                continue  # blinking, and fewer at the end
            y = y0 - 3 * f
            if 0 <= y < 32:
                tones[y, x] = EDGE if f == 4 else MAIN
        frames.append(_image(tones))
    return frames


# --- beams ----------------------------------------------------------------------------------


def _bar(width: int, height: int, widths: np.ndarray) -> np.ndarray:
    """A vertical bar: per-row pixel widths, centred."""
    x = np.arange(width)[None, :]
    w = np.asarray(widths).astype(int)[:, None]
    start = width // 2 - w // 2
    return (x >= start) & (x < start + w)


def thrust() -> list[Image.Image]:
    """A piercing needle from the bottom centre, detaching and fading upward."""
    y = np.arange(64)
    cd = np.abs(np.arange(16)[None, :] - 7.5)  # column distance from the middle
    frames = []
    tones = np.zeros((64, 16))  # frame 0: a short bright needle near the start
    w = np.where(y >= 45, 1 + (y - 45) * 3 // 19 + 1, 0)
    m = _bar(16, 64, w)
    tones[m] = LIGHT
    tones[m & (cd < 1.0) & (y[:, None] > 52)] = CORE
    frames.append(_image(tones))
    tones = np.zeros((64, 16))  # frame 1: almost the full length, core line
    w = np.where(y >= 3, np.clip(1 + (y - 3) * 4 // 61 + 1, 1, 4), 0)
    m = _bar(16, 64, w)
    tones[m] = MAIN
    tones[m & (y[:, None] > 20)] = LIGHT
    tones[m & (cd < 1.0) & (y[:, None] > 14)] = CORE
    frames.append(_image(tones))
    tones = np.zeros((64, 16))  # frame 2: detached, in the far two thirds, thinner
    w = np.where((y >= 1) & (y <= 42), np.clip((y + 12) // 18 + 1, 1, 3), 0)
    m = _bar(16, 64, w)
    tones[m] = MAIN
    tones[m & (cd < 1.0) & (y[:, None] > 12) & (y[:, None] <= 40)] = LIGHT
    frames.append(_image(tones))
    tones = np.zeros((64, 16))  # frame 3: faint dashes near the top
    for x, y0, length, tone in ((8, 2, 4, MAIN), (7, 10, 3, EDGE), (8, 16, 2, EDGE)):
        tones[y0:y0 + length, x] = tone
    frames.append(_image(tones))
    return frames


def beam() -> list[Image.Image]:
    """A beam of energy, uniform along its length (it is stretched in game)."""
    y = np.arange(64)
    cd = np.abs(np.arange(16)[None, :] - 7.5)
    frames = []
    tones = np.zeros((64, 16))  # frame 0: a thin bright line
    tones[_bar(16, 64, np.full(64, 2))] = LIGHT
    frames.append(_image(tones))
    tones = np.zeros((64, 16))  # frame 1: 8 px wide, core of 4, rippled edge
    w = 8 + 2 * (np.sin(2 * np.pi * y / 16.0) > 0.55)
    m = _bar(16, 64, w)
    tones[m] = MAIN
    tones[m & (cd < 3.0)] = LIGHT
    tones[m & (cd < 2.0)] = CORE
    frames.append(_image(tones))
    tones = np.zeros((64, 16))  # frame 2: 12 px wide, core of 6
    w = 12 + 2 * (np.sin(2 * np.pi * (y + 5) / 16.0) > 0.55) - 2 * (np.sin(2 * np.pi * y / 16.0) < -0.75)
    m = _bar(16, 64, w)
    tones[m] = MAIN
    tones[m & (cd < 4.0)] = LIGHT
    tones[m & (cd < 3.0)] = CORE
    frames.append(_image(tones))
    tones = np.zeros((64, 16))  # frame 3: 6 px, chipped and broken
    w = np.full(64, 6)
    w[(y + 4) % 16 < 3] = 4  # chipped edges
    m = _bar(16, 64, w)
    m &= ~((y[:, None] % 16 >= 11) & (y[:, None] % 16 <= 12))  # gaps
    tones[m] = MAIN
    tones[m & (cd < 1.0)] = LIGHT
    frames.append(_image(tones))
    tones = np.zeros((64, 16))  # frame 4: a thin dashed line
    m = _bar(16, 64, np.full(64, 2)) & (y[:, None] % 8 < 5)
    tones[m] = MAIN
    tones[m & (y[:, None] % 8 == 4)] = EDGE
    frames.append(_image(tones))
    return frames


def bolt() -> list[Image.Image]:
    """A lightning bolt from the bottom centre to the top, a new zig-zag every frame."""
    frames = []
    for f, (body, core) in enumerate(((1.6, 0.7), (1.4, 0.55), (1.3, 0.5), (0.65, 0.0))):
        rng = random.Random(77 + f * 13)
        points = [(8.0, 63.5)]
        side = rng.choice((-1, 1))
        yy = 63.5
        while yy > 11:
            yy -= rng.uniform(6, 11)
            jog = rng.uniform(1.0, 6.0) if rng.random() < 0.3 else rng.uniform(3.5, 6.5)
            points.append((min(13.5, max(2.0, 8.0 + side * jog + rng.uniform(-1.0, 1.0))), yy))
            if rng.random() > 0.22:  # mostly zig-zag, sometimes a jog on the same side
                side = -side
        points.append((8.0, 0.5))
        dist, pos = _polyline(16, 64, points)
        tones = np.zeros((64, 16))
        if f < 3:
            for _ in range(rng.randint(1, 2)):  # a short branch behind the bolt
                bx, by = points[rng.randint(1, len(points) - 2)]
                ex = min(14.5, max(1.0, bx + rng.choice((-1, 1)) * rng.uniform(3.5, 6.0)))
                bdist, _ = _polyline(16, 64, [(bx, by), (ex, by + rng.uniform(5, 9))])
                tones[bdist <= 0.8] = MAIN
            tones[dist <= body] = LIGHT
            tones[dist <= core] = CORE
        else:  # the last frame: thinner and broken
            m = (dist <= body) & ((pos * 22.0) % 1.0 < 0.65)
            tones[m] = MAIN
            tones[m & (dist <= 0.3) & (pos > 0.3) & (pos < 0.7)] = LIGHT
        frames.append(_image(tones))
    return frames


def knife() -> list[Image.Image]:
    """A throwing knife pointing up: a leaf blade, a cross guard, a dark grip."""
    tones = np.zeros((32, 16))
    x = np.arange(16)
    blade = [1, 1, 2, 3, 4, 5, 5, 5, 5, 5, 4, 4, 3, 3, 2, 2, 1]  # widths, rows 1-17
    for i, w in enumerate(blade):
        y = 1 + i
        cols = np.where((x >= 8 - w // 2) & (x < 8 - w // 2 + w))[0]
        tones[y, cols] = MAIN
        if w > 1:
            tones[y, cols[-1]] = EDGE  # the darker right side
        if w >= 4:
            tones[y, cols[-2]] = EDGE
        tones[y, cols[0]] = CORE if 3 <= i <= 12 else LIGHT  # the white left edge
    tones[1, 8] = CORE  # the tip
    tones[18, 5:12] = LIGHT  # the cross guard
    tones[19, 5:12] = EDGE
    for y in range(20, 28):  # the grip, dark tones
        tones[y, 7:10] = EDGE
        tones[y, 9] = SHADOW
    tones[22, 7:10] = SHADOW  # wrapping bands
    tones[25, 7:10] = SHADOW
    tones[28, 6:10] = EDGE  # the pommel
    tones[28, 6] = MAIN
    tones[29, 7:9] = SHADOW
    return [_image(tones)]


# --- standing -------------------------------------------------------------------------------


def pillar() -> list[Image.Image]:
    """A pillar of light falling from above, flaring on the ground, breaking into streaks."""
    y = np.arange(96)
    xx, yy = _grid(32, 96)
    cd = np.abs(np.arange(32)[None, :] - 15.5)
    flare = (((xx - 16) / 12.5) ** 2 + ((95.5 - yy) / 6.5) ** 2) <= 1.0
    flare_core = (((xx - 16) / 7.5) ** 2 + ((95.5 - yy) / 4.0) ** 2) <= 1.0
    frames = []
    tones = np.zeros((96, 32))  # frame 0: a bright line, full height
    m = _bar(32, 96, np.full(96, 2))
    tones[m] = LIGHT
    tones[m & (y[:, None] > 48)] = CORE
    frames.append(_image(tones))
    tones = np.zeros((96, 32))  # frame 1: a column 8 px wide
    m = _bar(32, 96, np.full(96, 8))
    tones[m] = MAIN
    tones[m & (cd < 3.0)] = LIGHT
    tones[m & (cd < 1.5)] = CORE
    frames.append(_image(tones))
    tones = np.zeros((96, 32))  # frame 2: 16 px wide with a flare on the ground
    tones[flare] = MAIN
    tones[flare_core] = LIGHT
    m = _bar(32, 96, 16 + 2 * (np.sin(2 * np.pi * y / 24.0) > 0.6))
    tones[m] = MAIN
    tones[m & (cd < 6.0)] = LIGHT
    tones[m & (cd < 3.0)] = CORE
    tones[flare & (cd < 8.0) & (y[:, None] > 91)] = CORE
    frames.append(_image(tones))
    tones = np.zeros((96, 32))  # frame 3: 12 px, edges breaking into streaks
    small = (((xx - 16) / 9.0) ** 2 + ((95.5 - yy) / 4.5) ** 2) <= 1.0
    tones[small] = MAIN
    m = _bar(32, 96, np.full(96, 8))
    tones[m] = MAIN
    tones[m & (cd < 2.0)] = LIGHT
    for x, phase in ((10, 3), (21, 9)):  # the edges as vertical dashes
        dash = np.zeros((96, 32), dtype=bool)
        dash[:, x] = (y + phase) % 14 < 8
        tones[dash] = MAIN
    frames.append(_image(tones))
    tones = np.zeros((96, 32))  # frame 4: thin streaks of different heights
    for x, w, h, tone in ((11, 2, 42, MAIN), (15, 2, 66, LIGHT), (21, 1, 30, MAIN), (18, 1, 18, EDGE)):
        tones[96 - h:96, x:x + w] = tone
    tones[70:96, 15:17] = CORE
    frames.append(_image(tones))
    tones = np.zeros((96, 32))  # frame 5: short streaks and dots, rising
    for x, y0, length, tone in ((12, 20, 8, MAIN), (17, 8, 6, MAIN), (20, 34, 6, EDGE), (14, 48, 5, EDGE), (19, 60, 4, EDGE)):
        tones[y0:y0 + length, x] = tone
    for x, y0 in ((10, 44), (22, 16), (16, 30), (13, 70), (20, 80)):
        tones[y0, x] = EDGE
    frames.append(_image(tones))
    return frames


def flame() -> list[Image.Image]:
    """A flame licking upward, its top splitting into tongues that wander. A loop."""
    xx, yy = _grid(32, 48)
    frames = []
    for f in range(6):
        p = f / 6.0
        u = np.clip((47.5 - yy) / 44.0, 0.0, 1.0)  # 0 at the base, 1 at the top
        sway = (2.4 * np.sin(2 * np.pi * (yy / 26.0 + p)) + 1.2 * np.sin(2 * np.pi * (yy / 13.0 + 2 * p))) * u ** 1.3
        cx = 16.0 + sway
        hw = 9.8 * (1.0 - u) ** 0.8 + 1.2 * np.sin(2 * np.pi * (yy / 9.0 + p)) * np.clip(u * 1.8, 0.0, 1.0)
        mask = np.abs(xx - cx) <= hw
        notch = cx + 4.5 * np.sin(2 * np.pi * (p + yy / 40.0) + 0.8)  # splits the tongues
        mask &= ~((u > 0.42) & (np.abs(xx - notch) < 0.8 + (u - 0.42) * 3.0))
        tones = np.zeros((48, 32))
        tones[mask] = EDGE
        body = _erode(mask)
        tones[body] = MAIN
        slim = mask & _shift(mask, 0, 1) & _shift(mask, 0, -1)  # thin tongues get a lit middle
        tones[slim & ~body & (u > 0.45)] = MAIN
        tones[_erode(mask, 2) & (u < 0.6)] = LIGHT
        glow = (((xx - 16.0 - sway * 0.25) / 5.8) ** 2 + ((yy - 41.0) / 8.0) ** 2) <= 1.0
        core = (((xx - 16.0 - sway * 0.25) / 3.6) ** 2 + ((yy - 43.0) / 5.5) ** 2) <= 1.0
        tones[body & glow] = LIGHT
        tones[body & core] = CORE
        if f % 2 == 1:  # a spark or two above
            sx = 16 + round(7 * np.sin(2 * np.pi * p + 1.0))
            tones[4 + (f % 3), sx] = LIGHT
            if f == 3:
                tones[8, 11] = MAIN
        frames.append(_image(tones))
    return frames


def spikes() -> list[Image.Image]:
    """Three chunky crystal shards rising from the bottom edge, then cracking."""
    xx, yy = _grid(32, 32)

    def shard(tones, tip_x, tip_y, base_x, base_hw, drop, ridge_tone):
        ys = yy - drop  # the tip leads: the still-buried part is below the canvas
        frac = np.clip((ys - tip_y) / (33.0 - tip_y), 0.0, 1.0)
        ridge = tip_x + (base_x - tip_x) * frac
        width = base_hw * frac ** 0.55 + 0.3  # broad shoulders, a pointed tip
        inside = (ys >= tip_y) & (np.abs(xx - ridge) <= width)
        tones[inside] = MAIN  # the lit left face
        tones[inside & (xx > ridge + 0.3)] = EDGE  # the dark right face
        tones[inside & ~_shift(inside, 0, 1)] = LIGHT  # the left silhouette
        tones[inside & ~_shift(inside, 0, -1)] = SHADOW  # the right silhouette
        tones[inside & (np.abs(xx - ridge) <= 0.6)] = ridge_tone  # the edge line
        return inside

    shards = ((4.5, 15.0, 8.0, 3.5, 17, LIGHT), (28.0, 14.5, 24.5, 3.5, 18, LIGHT),
              (16.5, 5.0, 16.0, 5.0, 26, CORE))  # the middle one last, drawn in front
    frames = []
    for f in range(4):
        tones = np.zeros((32, 32))
        for tip_x, tip_y, base_x, base_hw, height, ridge_tone in shards:
            drop = {0: height - 6, 1: height // 2, 2: 0, 3: 0}[f]
            middle = shard(tones, tip_x, tip_y, base_x, base_hw, drop, ridge_tone)
        if f == 3:  # cracked and crumbling
            crack_dist, _ = _polyline(32, 32, [(11.5, 21.5), (16.5, 19.5), (13.5, 16.5), (18.5, 13.5)])
            tones[(crack_dist <= 0.7) & middle] = SHADOW
            tones[middle & (yy > 23) & (_bayer(32, 32) < 0.15)] = 0
            for x, y in ((9, 8), (23, 7), (2, 20), (29, 24), (12, 3)):
                tones[y, x] = EDGE
        frames.append(_image(tones))
    return frames


# --- rings and ground marks -----------------------------------------------------------------


def ring() -> list[Image.Image]:
    """A shock wave on the ground: a ring running outward, then breaking into dashes."""
    r, ang = _polar(64)
    a = ang % 360.0
    frames = []
    for f, (radius, thick) in enumerate(((8, 5), (14, 5), (20, 4), (25, 3), (29, 2), (31, 1))):
        tones = np.zeros((64, 64))
        d_out = radius - r
        band = (d_out >= 0) & (d_out <= thick)
        if f == 4:
            band &= ((a + 6.0) * 14.0 / 360.0) % 1.0 < 0.6
        if f == 5:
            band &= (a * 10.0 / 360.0) % 1.0 < 0.45
        if f <= 3:
            tones[band] = MAIN
            tones[band & (thick - d_out <= 1.0) & (thick >= 4)] = EDGE
            tones[band & (d_out <= 1.6)] = LIGHT
            if f <= 1:
                tones[band & (d_out <= 0.9)] = CORE
            if f >= 1:  # a fainter echo ring behind the wave
                tones[np.abs(r - radius * 0.6) <= 0.6] = EDGE
        elif f == 4:
            tones[band] = MAIN
            tones[band & (d_out <= 0.9)] = LIGHT
        else:
            tones[band] = EDGE
        frames.append(_image(tones))
    return frames


def circle() -> list[Image.Image]:
    """A magic circle on the ground, appearing ring by ring, runes, then the hexagram."""
    r, ang = _polar(64)
    a = ang % 360.0
    outer = (r >= 28.6) & (r < 30.6)
    inner = np.abs(r - 22.0) <= 0.5
    rng = random.Random(5)
    glyphs = [["X.", "XX", ".X", "X."], ["XX", ".X", "X.", "XX"], ["X.X", ".X.", "X.X"], ["XX", "X.", "XX"],
              [".X", "XX", ".X", "X."], ["X.X", "XX.", "..X"]]
    runes = np.zeros((64, 64))
    for k in range(12):
        x, y = _point(64, 15.0 + 30.0 * k, 25.5)
        glyph = rng.choice(glyphs)
        for gy, row in enumerate(glyph):
            for gx, cell in enumerate(row):
                if cell == "X":
                    runes[int(y) - len(glyph) // 2 + gy, int(x) - len(row) // 2 + gx] = LIGHT
    tri_a = [_point(64, angle, 20.0) for angle in (0, 120, 240)]
    tri_b = [_point(64, angle, 20.0) for angle in (60, 180, 300)]
    hexagram = np.zeros((64, 64), dtype=bool)
    for tri in (tri_a, tri_b):
        for i in range(3):
            dist, _ = _polyline(64, 64, [tri[i], tri[(i + 1) % 3]])
            hexagram |= dist <= 0.55
    frames = []
    tones = np.zeros((64, 64))  # frame 0: four arcs of the outer ring
    tones[outer & ((a % 90.0) > 8.0) & ((a % 90.0) < 82.0)] = MAIN
    frames.append(_image(tones))
    tones = np.zeros((64, 64))  # frame 1: both rings
    tones[outer] = MAIN
    tones[outer & (r >= 29.7)] = LIGHT
    tones[inner] = MAIN
    frames.append(_image(tones))
    tones[runes > 0] = runes[runes > 0]  # frame 2: rings and runes
    frames.append(_image(tones.copy()))
    tones[hexagram] = MAIN  # frame 3: whole, crossings in core white
    tones[np.abs(r - 4.0) <= 0.6] = MAIN
    for pa, pb in ((tri_a, tri_b),):
        for i in range(3):
            for j in range(3):
                (x1, y1), (x2, y2) = pa[i], pa[(i + 1) % 3]
                (x3, y3), (x4, y4) = pb[j], pb[(j + 1) % 3]
                den = (x1 - x2) * (y3 - y4) - (y1 - y2) * (x3 - x4)
                if abs(den) < 1e-9:
                    continue
                s = ((x1 - x3) * (y3 - y4) - (y1 - y3) * (x3 - x4)) / den
                u = ((x1 - x3) * (y1 - y2) - (y1 - y3) * (x1 - x2)) / den
                if 0.02 < s < 0.98 and 0.02 < u < 0.98:
                    _stamp(tones, x1 + s * (x2 - x1), y1 + s * (y2 - y1), CORE, 2)
    frames.append(_image(tones))
    return frames


def sigil() -> list[Image.Image]:
    """A holy seal: rings, eight rays, then a four-pointed star with a white core."""
    r, ang = _polar(64)
    a = ang % 360.0
    xx, yy = _grid(64, 64)
    dx, dy = np.abs(xx - 32.0), np.abs(yy - 32.0)
    outer = (r >= 28.6) & (r < 30.6)
    inner = np.abs(r - 18.0) <= 0.5
    rays = np.zeros((64, 64), dtype=bool)
    for k in range(8):
        dist, _ = _polyline(64, 64, [_point(64, 22.5 + 45.0 * k, 30.8), _point(64, 22.5 + 45.0 * k, 34.3)])
        rays |= dist <= 0.55
    star = ((dx <= np.maximum(2.0 * (1.0 - dy / 16.0), 0.0) + 0.2) & (dy <= 16.0)) | \
           ((dy <= np.maximum(2.0 * (1.0 - dx / 16.0), 0.0) + 0.2) & (dx <= 16.0))
    frames = []
    tones = np.zeros((64, 64))  # frame 0: four arcs of the outer ring
    tones[outer & (((a + 45.0) % 90.0) > 8.0) & (((a + 45.0) % 90.0) < 82.0)] = MAIN
    frames.append(_image(tones))
    tones = np.zeros((64, 64))  # frame 1: both rings
    tones[outer] = MAIN
    tones[outer & (r >= 29.7)] = LIGHT
    tones[inner] = MAIN
    frames.append(_image(tones))
    tones[rays] = MAIN  # frame 2: and the rays
    frames.append(_image(tones.copy()))
    tones[rays] = LIGHT  # frame 3: and the star, everything brightest
    tones[star] = LIGHT
    tones[star & (dx <= 0.8) & (dy <= 9.0)] = CORE
    tones[star & (dy <= 0.8) & (dx <= 9.0)] = CORE
    tones[r <= 2.8] = CORE
    frames.append(_image(tones))
    return frames


def whirlpool() -> list[Image.Image]:
    """A vortex from above: three spiral arms with foam, turning 30° a frame. A loop."""
    r, ang = _polar(64)
    bay = _bayer(64, 64)
    frames = []
    for f in range(4):
        arm_angle = 6.5 * (30.0 - r) + 30.0 * f
        delta = (ang - arm_angle) % 120.0
        signed = np.where(delta <= 60.0, delta, delta - 120.0)  # degrees to the nearest arm
        d_px = np.radians(signed) * np.maximum(r, 0.1)
        hw = 1.25 + 1.3 * np.clip(r / 30.0, 0.0, 1.0)
        arm = (np.abs(d_px) <= hw) & (r >= 3.4) & (r <= 30.5)
        arm &= ~((r > 28.3) & (bay < 0.3))  # the rim frays
        tones = np.zeros((64, 64))
        tones[arm] = MAIN
        tones[arm & (d_px > hw * 0.45)] = EDGE  # the trailing side darker
        foam = arm & ((30.5 - r) % 6.0 < 2.4) & (np.abs(d_px) <= hw * 0.55)
        tones[foam] = LIGHT
        tones[foam & (r > 22.0) & ((30.5 - r) % 6.0 < 1.1)] = CORE
        tones[(r > 3.0) & (r <= 4.8)] = EDGE
        tones[r <= 3.0] = SHADOW
        frames.append(_image(tones))
    return frames


def crack(seed: int = 31, lengths: tuple[int, ...] = (30, 17, 24, 14, 27, 16, 21), forked: tuple[int, ...] = (1, 3, 4)) -> list[Image.Image]:
    """Cracks in the ground, radiating all around: jagged dark lines with a lit rim. `lengths`:
    the cracks, each its length in px (varied neighbours, 12-30); `forked`: the ones with a
    short branch. The sprites crack_b and crack_c are other cracks drawn the same way."""
    rng = random.Random(seed)
    rays = []
    for i, length in enumerate(lengths):
        heading = i * (360.0 / len(lengths)) + rng.uniform(-12, 12)
        points = [_point(64, heading, 6.5)]
        radius = 6.5
        while radius < length - 2.5:  # jagged nodes around one heading, a straight tip last
            radius = min(radius + rng.uniform(4.0, 6.5), length - 2.5)
            points.append(_point(64, heading + rng.uniform(-9, 9), radius))
        points.append(_point(64, heading + rng.uniform(-5, 5), length))
        rays.append((heading, points))
    branches = []
    for i in forked:  # at most one short branch, on a few of the cracks
        heading, points = rays[i]
        bx, by = points[len(points) // 2]
        angle = np.radians(heading + rng.choice((-1, 1)) * rng.uniform(35, 55))
        reach = rng.uniform(5, 8)
        branches.append([(bx, by), (bx + reach * np.sin(angle), by - reach * np.cos(angle))])
    debris = [(i * 33.0 + rng.uniform(0, 20), rng.uniform(10, 26)) for i in range(11)]
    r, _ = _polar(64)
    frames = []
    for f in range(4):
        share = 0.4 if f == 0 else 1.0
        mask = np.zeros((64, 64), dtype=bool)
        fine = np.zeros((64, 64), dtype=bool)
        for _, points in rays:
            dist, pos = _polyline(64, 64, points)
            mask |= (dist <= 1.15 - pos * 0.55) & (pos <= share)  # 2 px thinning to 1
            fine |= (dist <= 0.6) & (pos <= share)
        if f in (1, 2):
            for points in branches:
                dist, _ = _polyline(64, 64, points)
                mask |= dist <= 0.55
        tones = np.zeros((64, 64))
        if f < 3:
            tones[_shift(mask, 1, 1) & ~mask] = MAIN  # the lit rim, on one side
        tones[mask] = EDGE if f < 3 else SHADOW
        tones[fine] = SHADOW
        tones[(r > 4.6) & (r <= 6.4)] = EDGE if f < 3 else SHADOW  # the crater ring
        tones[(r > 4.6) & (r <= 5.4)] = SHADOW
        if f == 2:
            for angle, radius in debris:
                x, y = _point(64, angle, radius)
                _stamp(tones, x, y, EDGE if radius > 15 else MAIN)
        frames.append(_image(tones))
    return frames


# --- round things ---------------------------------------------------------------------------


def orb() -> list[Image.Image]:
    """A glowing ball with a darker rim and specks turning around it. A loop."""
    r, _ = _polar(32)
    frames = []
    for f in range(4):
        tones = np.zeros((32, 32))
        tones[r <= 12.0] = EDGE
        tones[r <= 10.0] = MAIN
        tones[r <= 7.4] = LIGHT
        tones[r <= 6.0] = CORE
        for k in range(3):
            angle = -25.0 + 120.0 * k + 90.0 * f
            x, y = _point(32, angle, 13.8)
            _stamp(tones, x, y, LIGHT, 2)
            tx, ty = _point(32, angle - 15.0, 14.2)  # a short trailing speck
            _stamp(tones, tx, ty, EDGE)
        frames.append(_image(tones))
    return frames


def puff() -> list[Image.Image]:
    """One lumpy smoke cloud: swelling, holes opening, ragged wisps, then specks."""
    xx, yy = _grid(32, 32)

    def disc(cx, cy, radius):
        return np.hypot(xx - cx, yy - cy) <= radius

    def cloud(lobes, grow=1.0):
        """Lobes painted back to front, each lit upper left and darker lower right."""
        tones = np.zeros((32, 32))
        union = np.zeros((32, 32), dtype=bool)
        for cx, cy, radius in sorted(lobes, key=lambda lobe: lobe[0] + lobe[1]):
            m = disc(16 + (cx - 16) * grow, 16 + (cy - 16) * grow, radius * grow)
            union |= m
            tones[m] = MAIN
            tones[m & ~_shift(m, 2, 2)] = LIGHT
            tones[m & ~_shift(m, -2, -2)] = EDGE
        tones[union & ~_shift(union, -1, 0)] = EDGE  # a dark outline only at the bottom
        return tones

    lobes = [(15.5, 17.5, 7.0), (9.5, 14.5, 4.8), (21.5, 14.0, 5.2),
             (5.5, 18.5, 2.8), (26.0, 18.0, 3.0), (13.5, 10.0, 3.2)]
    frames = [_image(cloud([(16, 17, 6.0), (12, 14.5, 3.4), (20, 15, 3.0)]))]
    frames.append(_image(cloud(lobes)))
    tones = cloud(lobes[:3], grow=1.3)  # frame 2: larger, the small lobes drift off
    for cx, cy, radius in lobes[3:]:
        m = disc(16 + (cx - 16) * 1.3 + (3 if cx > 16 else -3), 16 + (cy - 16) * 1.3 - 2, radius)
        tones[m] = MAIN
        tones[m & ~_shift(m, 2, 2)] = LIGHT
    tones[disc(13.0, 16.0, 2.6) | disc(20.5, 20.0, 2.2)] = 0  # holes opening
    frames.append(_image(tones))
    tones = np.zeros((32, 32))  # frame 3: ragged wisps
    bay = _bayer(32, 32)
    for cx, cy, radius in ((6.5, 13.5, 3.0), (15.0, 7.5, 3.2), (24.5, 12.0, 2.9), (18.0, 24.0, 2.8)):
        m = disc(cx, cy, radius) | disc(cx + 3, cy + 1, radius - 0.8) | disc(cx - 2.5, cy - 1, radius - 1.4)
        tones[m] = MAIN
        tones[m & ~_shift(m, -1, -1)] = EDGE
        tones[m & (bay < 0.12)] = 0
    frames.append(_image(tones))
    tones = np.zeros((32, 32))  # frame 4: specks
    rng = random.Random(11)
    for a in (5, 70, 140, 200, 260, 320):
        x, y = _point(32, a + rng.uniform(-10, 10), rng.uniform(13, 15))
        _stamp(tones, x, y, EDGE, rng.choice((1, 2)))
    frames.append(_image(tones))
    return frames


def shield() -> list[Image.Image]:
    """A magic heater shield from the front: rim, faint diamonds, a moving glint."""
    xx, yy = _grid(32, 32)
    x, y = np.arange(32)[None, :], np.arange(32)[:, None]

    def heater(scale, top):
        t = np.clip((yy - top - 10.0 * scale) / (17.0 * scale), 0.0, 1.0)
        hw = 12.0 * scale * (1.0 - t * t)
        return (yy >= top) & (yy <= top + 27.5 * scale) & (np.abs(xx - 16.0) < hw)

    mask = heater(1.0, 2.0)
    outline = mask & ~_erode(mask)
    rim = mask & ~_erode(mask, 2)
    interior = _erode(mask, 2)
    lattice = interior & (((x + y) % 7 == 0) | ((x - y) % 7 == 0))
    frames = [None] * 4
    tones = np.zeros((32, 32))  # frame 0: the rim only, thin
    tones[outline] = MAIN
    frames[0] = _image(tones)
    for f, band in ((1, (24, 28)), (2, (37, 41))):  # whole, the glint wandering
        tones = np.zeros((32, 32))
        tones[lattice] = EDGE
        tones[rim] = MAIN
        tones[rim & ~_erode(mask)] = LIGHT
        glint = (x + y >= band[0]) & (x + y <= band[1])
        tones[interior & glint & ~lattice] = LIGHT
        tones[rim & glint] = CORE
        frames[f] = _image(tones)
    big = heater(1.16, 0.0)  # frame 3: the rim broken into pieces drifting out
    rim3 = big & ~_erode(big, 2)
    angle = np.degrees(np.arctan2(xx - 16.0, 15.0 - yy)) % 360.0
    rim3 &= ((angle + 18.0) * 7.0 / 360.0) % 1.0 < 0.6
    tones = np.zeros((32, 32))
    tones[rim3] = MAIN
    tones[rim3 & _erode(big)] = EDGE
    frames[3] = _image(tones)
    return frames


SPRITES = {
    "slash": slash, "spin": spin, "thrust": thrust, "ring": ring, "burst": burst,
    "spark": spark, "pillar": pillar, "beam": beam, "flame": flame, "orb": orb,
    "bolt": bolt, "circle": circle, "sigil": sigil, "whirlpool": whirlpool, "crack": crack,
    # the same cracks drawn two more ways (weapons:vfx cracks() shows one of the three by chance):
    # five long ones, and nine short and long ones
    "crack_b": partial(crack, 77, (29, 21, 30, 18, 26), (0, 2, 3)), "crack_c": partial(crack, 113, (18, 29, 13, 25, 12, 30, 16, 23, 14), (1, 5, 7)),
    "spikes": spikes, "puff": puff, "shield": shield, "cross": cross, "claw": claw,
    "heal": heal, "blades": blades, "knife": knife,
}


# --- particle textures (16x16, pure white on transparent, the game colours them) -------------


def _white(mask: np.ndarray) -> Image.Image:
    alpha = np.where(mask, 255, 0).astype(np.uint8)
    white = np.full((16, 16), 255, dtype=np.uint8)
    return Image.fromarray(np.dstack([white, white, white, alpha]), "RGBA")


def _particle_dot(size: int) -> Image.Image:
    """A blob: a square with the corners cut when it is big enough to show them."""
    mask = np.zeros((16, 16), dtype=bool)
    start = (16 - size) // 2
    mask[start:start + size, start:start + size] = True
    if size >= 5:
        for cy in (start, start + size - 1):
            for cx in (start, start + size - 1):
                mask[cy, cx] = False
    return _white(mask)


def _particle_star(size: int) -> Image.Image:
    """A four-point star: a one-pixel cross, with corner pixels when big enough."""
    mask = np.zeros((16, 16), dtype=bool)
    c = (16 - size) // 2 + size // 2
    arm = size // 2
    for d in range(-arm, arm + 1):
        mask[c, c + d] = True
        mask[c + d, c] = True
    if size >= 5:
        for dx, dy in ((1, 1), (1, -1), (-1, 1), (-1, -1)):
            mask[c + dy, c + dx] = True
    return _white(mask)


PARTICLES = {f"dot_{i}": partial(_particle_dot, size) for i, size in enumerate((6, 5, 4, 2, 1))}
PARTICLES |= {f"star_{i}": partial(_particle_star, size) for i, size in enumerate((7, 5, 3, 1))}
