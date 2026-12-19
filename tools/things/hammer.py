"""The Hammer of Light (Judgment): a war hammer of light, thrown and tumbling.

A ramp model in the gold palette, every cube aglow. It is centred: the balance point of the
hammer, on the haft just under the head, sits at (8, 8, 8), and the game turns it around that
point. The haft runs up y, the heavy head on top; the striking faces look east and west, each
ringed with a bright rim; a small cross of light stands on the head; a pommel ends the haft.
"""
from things.kit import MATS, carve, cube, flat_fill, rect_fill

# the head: a bold cross of core light on the front and the back, a core line over the top
HAMMER_HEAD = carve(
    "ramp",
    north=[
        "HHHHCCHHHH",
        "MMMHCCHMMM",
        "MCCCCCCCCM",
        "MCCCCCCCCM",
        "MMMHCCHMMM",
        "SSSHCCHSSS",
    ],
    up=["HHHHCCHHHH"] * 6,
    inlays={"C": ("ramp_core", "base")})

# a striking face: a rim of core light around a darker heart
HAMMER_RIM = carve(
    "ramp",
    east=[
        "CCCCCCC",
        "CHMMMHC",
        "CMSSSMC",
        "CMSDSMC",
        "CMSSSMC",
        "CHMMMHC",
        "CCCCCCC",
    ],
    inlays={"C": ("ramp_core", "base")})


def hammer_haft_paint(img, R, rng):
    """Grip wraps: a dark band every four pixels down the haft."""
    m = MATS["ramp"]
    for face in ("north", "east", "south", "west"):
        x0, y0, w, h = R[face]
        rect_fill(img, x0, y0, w, 1, m["light"])
        for yy in range(3, h, 4):
            rect_fill(img, x0, y0 + yy, w, 1, m["dark"])


def _c(name, frm, to, mat, **more):
    return cube(name, frm, to, mat, glow=15, **more)


MODELS = {
    "hammer": dict(
        tex=(64, 32),
        palette="gold",
        cubes=[
            _c("head", (3, 9, 5), (13, 15, 11), "ramp", fill=flat_fill, paint=HAMMER_HEAD),
            _c("rim_e", (12.5, 8.5, 4.5), (14, 15.5, 11.5), "ramp", fill=flat_fill, paint=HAMMER_RIM),
            _c("rim_w", (2, 8.5, 4.5), (3.5, 15.5, 11.5), "ramp", fill=flat_fill, share="rim_e", mirror=True),
            _c("collar", (6.5, 8, 6.5), (9.5, 9, 9.5), "ramp_core", fill=flat_fill),
            _c("haft", (7, -3, 7), (9, 8, 9), "ramp", fill=flat_fill, paint=hammer_haft_paint),
            _c("pommel", (6.25, -4.5, 6.25), (9.75, -3, 9.75), "ramp", fill=flat_fill),
            _c("cross_post", (7.25, 15, 7.25), (8.75, 18.5, 8.75), "ramp_core", fill=flat_fill),
            _c("cross_bar", (5.75, 16.25, 7.25), (10.25, 17.75, 8.75), "ramp_core", fill=flat_fill),
        ]),
}
