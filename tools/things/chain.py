"""One length of the spectral chain of Death Grip (model `chain`): four small oval links,
lying flat and standing on edge in turn, each interlocked with the next, running along z on
the axis x 8, y 8. The pitch is 4 units (link centres at z 2, 6, 10 and 14) and a link is 6
long, so the last link reaches z 17 and catches the first link of the next length (centre
z 18) exactly as it catches its own neighbours: lengths laid end to end join without a gap
or a doubled link. A ramp model in the shadow palette."""
from things.kit import cube, grey, put, rect_fill


def _tones(**tones):
    """A fill of one flat grey a face: tones by face name, `side` for the rest."""
    def fill(img, rect, mat, face, rng):
        x0, y0, w, h = rect
        rect_fill(img, x0, y0, w, h, grey(tones.get(face, tones["side"])))
    return fill


def _glint(img, R, rng):
    """Spectral highlights along the top of a bar."""
    x0, y0, w, h = R["up"]
    for r in range(h):
        for c in range(w):
            if (c + r * 2) % 3 == 0:
                put(img, x0 + c, y0 + r, grey(255))


# flat bars: lit on top, the face towards the opening in shadow (mirrored for the east bar)
_FLAT_X = _tones(up=214, down=56, side=170)
_FLAT_Z = _tones(up=214, down=56, east=108, side=170)
_STAND_TOP = _tones(up=255, down=108, side=214)
_STAND_BOT = _tones(up=108, down=56, side=108)
_STAND_END = _tones(up=214, down=56, side=170)


def _flat_link(c, share):
    """A link lying flat in the plane y 7.5..8.5, an oval 7 long (z) and 5 wide (x)."""
    s = dict(share=f"f{share}_n") if share else {}
    sw = dict(share=f"f{share}_w") if share else {}
    return [
        cube(f"f{c}_n", (5.5, 7.5, c - 3.5), (10.5, 8.5, c - 2.5), "ramp", glow=15,
             fill=_FLAT_X, paint=None if share else _glint, **s),
        cube(f"f{c}_s", (5.5, 7.5, c + 2.5), (10.5, 8.5, c + 3.5), "ramp", glow=15,
             fill=_FLAT_X, share=f"f{share or c}_n"),
        cube(f"f{c}_w", (5.5, 7.5, c - 2.5), (6.5, 8.5, c + 2.5), "ramp", glow=15,
             fill=_FLAT_Z, paint=None if share else _glint, **sw),
        cube(f"f{c}_e", (9.5, 7.5, c - 2.5), (10.5, 8.5, c + 2.5), "ramp", glow=15,
             fill=_FLAT_Z, share=f"f{share or c}_w", mirror=True),
    ]


def _standing_link(c, share):
    """A link standing on edge in the plane x 7.5..8.5, the same oval upright: a bright top
    bar, a dim bottom bar inside the shadow, and two end posts (the corners stay open, so
    it reads oval)."""
    return [
        cube(f"s{c}_t", (7.5, 9.5, c - 2.5), (8.5, 10.5, c + 2.5), "ramp", glow=15,
             fill=_STAND_TOP, paint=None if share else _glint,
             **(dict(share=f"s{share}_t") if share else {})),
        cube(f"s{c}_b", (7.5, 5.5, c - 2.5), (8.5, 6.5, c + 2.5), "ramp", glow=15,
             fill=_STAND_BOT, **(dict(share=f"s{share}_b") if share else {})),
        cube(f"s{c}_n", (7.5, 6.5, c - 3.5), (8.5, 9.5, c - 2.5), "ramp", glow=15,
             fill=_STAND_END, **(dict(share=f"s{share}_n") if share else {})),
        cube(f"s{c}_s", (7.5, 6.5, c + 2.5), (8.5, 9.5, c + 3.5), "ramp", glow=15,
             fill=_STAND_END, share=f"s{share or c}_n"),
    ]


MODELS = {"chain": dict(tex=(64, 8), palette="shadow",
                        cubes=_flat_link(2, None) + _standing_link(6, None)
                        + _flat_link(10, 2) + _standing_link(14, 6))}
