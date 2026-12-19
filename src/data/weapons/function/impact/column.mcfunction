# The ground a blow heaves (module weapons:impact; which blocks and every number:
# landryl/impact.py). No block of the world is changed.
# At the middle of a column of blocks, in the free block over the ground the blow struck (x
# and z at the middle of a block, y a whole number), as the heap of the blow is turned. Set by
# the crater or the trench that runs it:
#   storage weapons:tmp heave   what the copy of its block remembers: `to`, where it rises to
#   #i.chip                     how heavy the cracks of a block that stands there are
#   #i.hold                     ticks the heap and the cracks stay
# - A whole block stands on the ground there (a wall, a trunk, the step of a slope): it is
#   chipped, and the whole blocks on it (weapons:impact/chips).
# - Something else stands there (a fence, a chest, a slab): the column is left alone.
# - Else the top block of the ground rises, at the level of the blow or one or two blocks
#   under it (a slope down), when it is ground (weapons:impact/raise).
from beet import BlockTag
from landryl.impact import CHIP_BESIDE, CHIP_HIGH, CHIP_STAGES, CHIP_STEP, GROUND, HOLD_SPREAD, chip_data, rest_data

GROUND_BLOCKS = []
for ground_name in GROUND:
    GROUND_BLOCKS.append(f"minecraft:{ground_name}")
ctx.data["weapons:ground"] = BlockTag({"values": GROUND_BLOCKS})

execute if block ~ ~ ~ #weapons:ground run return run function weapons:impact/chips
execute unless block ~ ~ ~ #weapons:passable run return 0
execute if block ~ ~-1 ~ #weapons:ground run return run function weapons:impact/raise
execute unless block ~ ~-1 ~ #weapons:passable run return 0
execute positioned ~ ~-1 ~ if block ~ ~-1 ~ #weapons:ground run return run function weapons:impact/raise
execute positioned ~ ~-1 ~ unless block ~ ~-1 ~ #weapons:passable run return 0
execute positioned ~ ~-2 ~ if block ~ ~-1 ~ #weapons:ground run function weapons:impact/raise

# Over a block of the ground (in the free block on it): its copy rises. Not under a player
# (nobody's view ends inside a block) and not under something an ability left (a mine, a
# trap, the floor of a crater stay seen): who or what stands or lies on the block, within
# half a block of its top (a display that lies on the ground has no height: a box that
# started at the ground would miss it). A block that is heaved already jolts again.
function weapons:impact/raise:
    execute positioned ~-0.5 ~-0.5 ~-0.5 if entity @a[dx=0, dy=0, dz=0] run return 0
    execute positioned ~-0.5 ~-0.5 ~-0.5 if entity @e[tag=weapons.thing, dx=0, dy=0, dz=0] run return 0
    execute as @e[type=minecraft:item_display, tag=weapons.raised, distance=..0.1, limit=1] run return run function weapons:impact/raise/again
    execute summon minecraft:item_display run function weapons:impact/raise/new

# As the new copy, on the top of its block: it holds the item of the block (what mining it
# with silk touch gives: the block itself; a block that gives nothing does not move), sunk in
# the block, turned as the heap is.
REST = rest_data()
function weapons:impact/raise/new:
    loot replace entity @s contents mine ~ ~-1 ~ minecraft:netherite_pickaxe[minecraft:enchantments={"minecraft:silk_touch": 1}]
    execute unless data entity @s item.id run return run kill @s
    tp @s ~ ~ ~ ~ 0
    data merge entity @s REST
    tag @s add weapons.heave
    tag @s add weapons.raised
    function weapons:impact/raise/again

# As the copy of a block: from its next tick it rises to where the column says, and stays
# for #i.hold ticks, a few more by chance.
function weapons:impact/raise/again:
    data modify entity @s item.components."minecraft:custom_data" set from storage weapons:tmp heave
    tag @s remove weapons.sinking
    scoreboard players set @s weapons.heave 0
    execute store result score @s weapons.heave.end run random value 0..(HOLD_SPREAD)
    scoreboard players operation @s weapons.heave.end += #i.hold weapons.calc

# At a whole block that stands on the struck ground: it is chipped, and the whole blocks on
# it up to CHIP_HIGH, each lighter than the one under it.
function weapons:impact/chips:
    scoreboard players operation #i.stage weapons.calc = #i.chip weapons.calc
    function weapons:impact/chip
    if CHIP_HIGH > 1:
        execute positioned ~ ~1 ~ if block ~ ~ ~ #weapons:ground run function weapons:impact/chips/1

for chip_level in range(1, CHIP_HIGH):
    function f"weapons:impact/chips/{chip_level}":
        scoreboard players remove #i.stage weapons.calc CHIP_STEP
        function weapons:impact/chip
        if chip_level + 1 < CHIP_HIGH:
            execute positioned ~ ~1 ~ if block ~ ~ ~ #weapons:ground run function f"weapons:impact/chips/{chip_level + 1}"

# At the bottom of a whole block (the middle of its underside): cracks are drawn on it, as
# heavy as #i.stage says. They are an item display in a free block next to it, over it or at
# a side, so that they are lit as that side of the block is; a block with no free side is not
# seen, and gets none. A block that has cracks keeps them longer instead (the display of a
# block is the only one within 0.9 blocks of its middle).
CHIP_AWAY = -CHIP_BESIDE
function weapons:impact/chip:
    execute if score #i.stage weapons.calc matches ..-1 run scoreboard players set #i.stage weapons.calc 0
    execute positioned ~ ~0.5 ~ as @e[type=minecraft:item_display, tag=weapons.chip, distance=..0.9, limit=1] run return run function weapons:impact/chip/again
    execute if block ~ ~1 ~ #weapons:passable positioned ~ ~1 ~ summon minecraft:item_display run return run function weapons:impact/chip/over
    execute if block ~ ~ ~-1 #weapons:passable positioned ~ ~0.5 ~CHIP_AWAY rotated 0 0 summon minecraft:item_display run return run function weapons:impact/chip/beside
    execute if block ~ ~ ~1 #weapons:passable positioned ~ ~0.5 ~CHIP_BESIDE rotated 180 0 summon minecraft:item_display run return run function weapons:impact/chip/beside
    execute if block ~-1 ~ ~ #weapons:passable positioned ~CHIP_AWAY ~0.5 ~ rotated -90 0 summon minecraft:item_display run return run function weapons:impact/chip/beside
    execute if block ~1 ~ ~ #weapons:passable positioned ~CHIP_BESIDE ~0.5 ~ rotated 90 0 summon minecraft:item_display run return run function weapons:impact/chip/beside

# As the new cracks of a block, in the free block over it
CHIP_OVER = chip_data(False)
function weapons:impact/chip/over:
    data merge entity @s CHIP_OVER
    function weapons:impact/chip/new

# As the new cracks of a block, in the free block at a side of it, the block ahead
CHIP_SIDE = chip_data(True)
function weapons:impact/chip/beside:
    tp @s ~ ~ ~ ~ ~
    data merge entity @s CHIP_SIDE
    tag @s add weapons.chip_beside
    function weapons:impact/chip/new

function weapons:impact/chip/new:
    tag @s add weapons.heave
    tag @s add weapons.chip
    scoreboard players set @s weapons.chip -1
    function weapons:impact/chip/again

# As the cracks of a block: they stay #i.hold ticks from now, and are as heavy as the
# heaviest blow on the block so far
function weapons:impact/chip/again:
    scoreboard players set @s weapons.heave 0
    execute store result score @s weapons.heave.end run random value 0..(HOLD_SPREAD)
    scoreboard players operation @s weapons.heave.end += #i.hold weapons.calc
    execute if score @s weapons.chip >= #i.stage weapons.calc run return 0
    scoreboard players operation @s weapons.chip = #i.stage weapons.calc
    execute if score @s weapons.chip matches (CHIP_STAGES).. run scoreboard players set @s weapons.chip (CHIP_STAGES - 1)
    for chip_stage in range(CHIP_STAGES):
        execute if score @s weapons.chip matches (chip_stage) run item modify entity @s contents f"weapons:vfx/frame_{chip_stage}"

# As a new piece of the struck block, over it: it holds the item of the block, lies on it,
# small, turned as the heap is, and remembers its flight (storage weapons:tmp piece, heave)
function weapons:impact/piece:
    loot replace entity @s contents mine ~ ~-1 ~ minecraft:netherite_pickaxe[minecraft:enchantments={"minecraft:silk_touch": 1}]
    execute unless data entity @s item.id run return run kill @s
    tp @s ~ ~ ~ ~ 0
    data modify entity @s transformation set from storage weapons:tmp piece
    data modify entity @s item.components."minecraft:custom_data" set from storage weapons:tmp heave
    tag @s add weapons.heave
    tag @s add weapons.rubble
    scoreboard players set @s weapons.heave 0

# Macro {id}: crumbs of that block (of its item), over the struck block
function weapons:impact/crumbs:
    $particle minecraft:item{item: "$(id)"} ~ ~0.3 ~ 0.5 0.2 0.5 0.12 12
