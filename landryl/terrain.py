"""How what the abilities send through the world meets the blocks and the ground (docs/spells,
"Blocks and ground"; the functions: src/data/weapons/module/terrain.bolt).

A block lets a thing through when it is a space (the predicate weapons:free): one of
#weapons:passable (air, water, the plants, torches, snow, the blocks with no body of their own:
rails, pressure plates, buttons, levers, signs, banners), or a fence gate, a door or a
trapdoor that stands open. Every other block stops it: a whole block, a slab, a fence, a wall,
a closed gate. What goes through the world stops on the first block that is not a space: a line
of sight, a ray, a projectile, a thing that crawls on the ground, a thing that falls. A gap
between two fences, or an open gate, is a space: things go through it.
"""

__all__ = ["OPENABLE", "SURFACES", "SNOW_LAYERS", "CLIMB", "DROP", "SIGHT_MOST", "THIN_WALL", "SETTLE_DEPTH", "FALL_DEPTH"]

# the blocks that are a space when they stand open (#weapons:openable, state open=true)
OPENABLE = ("#minecraft:fence_gates", "#minecraft:doors", "#minecraft:trapdoors")

# The tops of the blocks of the ground that are not whole, in sixteenths of a block over the
# bottom of the block (the game's shapes): what lies on the ground there (a mark drawn on it, a
# thing an ability leaves, the cracks of a line on the ground) lies on that top, not on the top
# of the block's space, where it would float.
SURFACES = (
    ("#minecraft:slabs[type=bottom]", 8),
    ("#minecraft:stairs[half=bottom]", 8),  # the lower step
    ("#minecraft:wool_carpets", 1),
    ("minecraft:moss_carpet", 1),
    ("minecraft:pale_moss_carpet", 1),
    ("minecraft:farmland", 15),
    ("minecraft:dirt_path", 15),
    ("#minecraft:trapdoors[half=bottom,open=false]", 3),
    ("#minecraft:beds", 9),
    ("#minecraft:campfires", 7),
    ("minecraft:daylight_detector", 6),
    ("minecraft:stonecutter", 9),
    ("minecraft:enchanting_table", 12),
    ("minecraft:chest", 14),
    ("minecraft:trapped_chest", 14),
    ("minecraft:ender_chest", 14),
    ("minecraft:cake", 8),
    ("minecraft:repeater", 2),
    ("minecraft:comparator", 2),
    ("minecraft:end_portal_frame", 13),
)
# snow is a space (#minecraft:replaceable): what lies where snow lies lies on its layers, each
# an eighth of a block
SNOW_LAYERS = 8

# A thing that crawls on the ground (a crack, a wave, a beast, a line of heaved ground) at each
# step goes onto the ground ahead (the designer): up a step of CLIMB blocks at most, down a
# drop of DROP blocks at most; a higher wall or a deeper drop stops it there. A slab or the
# lower step of stairs counts as a block of the step.
CLIMB = 2
DROP = 3

SIGHT_MOST = 64  # half blocks a line of sight reaches at most: 32 blocks, more than any area
# A heal or another help for allies goes through a thin wall, not a thick one (the designer):
# its line may cross this many blocks of what is not a space in a row (a wall one block thick,
# met aslant; Proposed, to tune)
THIN_WALL = 1.5
SETTLE_DEPTH = 6  # blocks down a thing an ability leaves looks for the ground under it
FALL_DEPTH = 32  # blocks down from the point aimed at that what falls from the sky looks for the ground
