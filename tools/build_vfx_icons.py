"""Build the sprites made from generated pictures (art/vfx/README.md, second table).

    uv run --project <beet monorepo> python tools/build_vfx_icons.py

Reads the pictures of art/vfx/source/ and writes art/vfx/sprites/<name>_<frame>.png, one
line per sprite. It writes only the sprites of its own table; the rest of art/vfx/sprites/
is drawn by code (tools/build_vfx.py) and is left alone. The settings of each sprite were
tuned by eye on enlarged sheets (tools/texture_sheet.py).
"""

import sys
from pathlib import Path

from PIL import Image

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
from landryl.pixel_art import (  # noqa: E402
    MARK_GRIP,
    MARK_JUDGED,
    crop_subject,
    despeckle,
    fill_holes,
    fit,
    fit_scale,
    icon,
    lift_shadows,
    limit_colours,
    remove_background,
    snap_ramp,
    split_columns,
    split_grid,
)

SOURCE = Path(__file__).resolve().parents[1] / "art" / "vfx" / "source"
SPRITES = SOURCE.parent / "sprites"

# One entry per source picture. `names`: the sprites it holds, in reading order (several
# for a sheet of animation frames or a grid of icons). Tuning knobs, all optional:
# `tolerance` of the background fill, `everywhere` to drop even enclosed dark pixels (the
# inside of a ring), `grid` (columns, rows) to cut a sheet, `cells` to keep only these
# grid cells (two entries can share one sheet with different settings), `anchor` and
# `alpha_cut` of the fit, `thresholds` of the grey snapping, `colours` for a coloured
# sprite, `lifts` (frame position -> floor) to brighten a too-dark frame, `smallest`
# kept island.
TABLE = [
    dict(names=["skull"], source="skull_chatgpt.png", size=(32, 32), anchor="right", alpha_cut=96),
    dict(names=["hammer"], source="hammer_chatgpt.png", size=(32, 32), alpha_cut=96),
    dict(names=["wolf", "wolf"], source="wolf2_chatgpt.png", size=(48, 32), grid=(2, 1), anchor="right", alpha_cut=96),
    dict(names=["hawk", "hawk"], source="hawk_chatgpt.png", size=(48, 32), grid=(2, 1), anchor="right", alpha_cut=96),
    dict(names=["totem"], source="totem2_chatgpt.png", size=(24, 48), colours=12, anchor="bottom"),
    dict(names=["ballista"], source="ballista_chatgpt.png", size=(48, 40), colours=12, anchor="bottom"),
    # the dim frame 0 would vanish on dark ground: its blacks lift to dark grey steel
    dict(names=["trap", "trap"], source="trap_chatgpt.png", size=(32, 32), grid=(2, 1), colours=12, tolerance=24, lifts={0: 48}),
    dict(names=["mine", "mine"], source="mine_chatgpt.png", size=(24, 24), grid=(2, 1), colours=12, tolerance=24),
    dict(names=["arrow_bomb", "arrow_bomb"], source="arrow_bomb2_chatgpt.png", size=(32, 16), grid=(1, 2), anchor="right", colours=12, tolerance=24),
    dict(
        names=["mark_sunder", "mark_harried", "mark_challenged"],
        source="marks_chatgpt.png",
        size=(16, 16),
        grid=(3, 2),
        cells=[0, 3, 4],
        alpha_cut=128,
    ),
    # the crosshair alone drops its sealed dark centre; the other icons keep theirs
    # (the exclamation mark, the crack of the shield)
    dict(
        names=["mark_sniper"],
        source="marks_chatgpt.png",
        size=(16, 16),
        grid=(3, 2),
        cells=[2],
        alpha_cut=128,
        everywhere=True,
    ),
]


def build(entry: dict) -> None:
    picture = remove_background(
        Image.open(SOURCE / entry["source"]), entry.get("tolerance", 60), entry.get("everywhere", False)
    )
    if "grid" in entry:
        subjects = (
            split_columns(crop_subject(picture), entry["grid"][0])
            if entry["grid"][1] == 1
            else split_grid(picture, *entry["grid"])
        )
        if "cells" in entry:
            subjects = [subjects[cell] for cell in entry["cells"]]
    else:
        subjects = [crop_subject(picture)]

    # the frames of one animation share the smallest scale, so the subject keeps its size
    anchor = entry.get("anchor", "center")
    shared = min(fit_scale(subject, entry["size"], anchor) for subject in subjects)
    counts: dict[str, int] = {}
    for place, (name, subject) in enumerate(zip(entry["names"], subjects, strict=True)):
        scale = shared if len(entry["names"]) > len(set(entry["names"])) else None
        sprite = fit(subject, entry["size"], anchor, entry.get("alpha_cut", 112), scale=scale)
        if place in entry.get("lifts", {}):
            sprite = lift_shadows(sprite, entry["lifts"][place])
        if "colours" in entry:
            sprite = limit_colours(sprite, entry["colours"])
        else:
            sprite = snap_ramp(sprite, entry.get("thresholds", (82, 139, 192, 235)))
        sprite = fill_holes(despeckle(sprite, entry.get("smallest", 3)))
        frame = counts.get(name, 0)
        counts[name] = frame + 1
        path = SPRITES / f"{name}_{frame}.png"
        sprite.save(path)
        print(f"{path.relative_to(SPRITES.parent)}  {sprite.width}x{sprite.height}")


# Icons drawn pixel by pixel (landryl/pixel_art.py): the generated pictures of these two did
# not read at 16x16 (a twig of a hand, a halo collapsed into bars).
HAND_DRAWN = {"mark_grip": MARK_GRIP, "mark_judged": MARK_JUDGED}


def main() -> None:
    SPRITES.mkdir(parents=True, exist_ok=True)
    for entry in TABLE:
        build(entry)
    for name, rows in HAND_DRAWN.items():
        sprite = icon(rows)
        path = SPRITES / f"{name}_0.png"
        sprite.save(path)
        print(f"{path.relative_to(SPRITES.parent)}  {sprite.width}x{sprite.height}")


if __name__ == "__main__":
    main()
