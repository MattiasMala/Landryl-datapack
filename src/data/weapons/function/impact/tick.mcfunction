# The weight of the blows, every tick (weapons:combat/tick; module weapons:impact, numbers:
# landryl/impact.py): the views that shake, the ground that is heaved, the blocks an older
# version of the pack broke.
from landryl.impact import CHIP_BESIDE, LEGACY_BROKEN, LEGACY_GROUND, RUBBLE_DOWN, RUBBLE_UP, SHAKE_END, SHAKE_KEPT, SHAKE_TURNS, SINK_TICKS, sink_data

execute as @a[scores={weapons.shake=1..}] at @s run function weapons:impact/shake
execute as @e[type=minecraft:item_display, tag=weapons.heave] run function weapons:impact/heaved
execute as @e[type=minecraft:marker, tag=weapons.broken] if score @s weapons.broken matches ..(LEGACY_GROUND) at @s run function weapons:impact/legacy
execute as @e[type=minecraft:marker, tag=weapons.broken] at @s run function weapons:impact/legacy

# As a player whose view shakes (weapons.shake: how far, hundredths of a degree), at them.
# This tick the view goes that far from where the player holds it, in the direction of the
# tick (SHAKE_TURNS), then the shake gets weaker; at SHAKE_END it is over and the view goes
# back. The game turns the view by what is missing from where the shake had it
# (weapons.shake.x, .y): the player keeps turning it as they like meanwhile.
TURNS = len(SHAKE_TURNS)
function weapons:impact/shake:
    scoreboard players add @s weapons.shake.step 1
    scoreboard players operation #i.turn weapons.calc = @s weapons.shake.step
    scoreboard players set #i.n weapons.calc TURNS
    scoreboard players operation #i.turn weapons.calc %= #i.n weapons.calc
    for turn_index, turn in enumerate(SHAKE_TURNS):
        TURN_YAW = turn[0]
        TURN_PITCH = turn[1]
        execute if score #i.turn weapons.calc matches (turn_index) run scoreboard players set #i.x weapons.calc TURN_YAW
        execute if score #i.turn weapons.calc matches (turn_index) run scoreboard players set #i.y weapons.calc TURN_PITCH
    scoreboard players operation #i.x weapons.calc *= @s weapons.shake
    scoreboard players operation #i.x weapons.calc /= #hundred weapons.calc
    scoreboard players operation #i.y weapons.calc *= @s weapons.shake
    scoreboard players operation #i.y weapons.calc /= #hundred weapons.calc
    scoreboard players set #i.n weapons.calc SHAKE_KEPT
    scoreboard players operation @s weapons.shake *= #i.n weapons.calc
    scoreboard players operation @s weapons.shake /= #hundred weapons.calc
    execute if score @s weapons.shake matches ..(SHAKE_END) run function weapons:impact/shake/over
    scoreboard players operation #i.dx weapons.calc = #i.x weapons.calc
    scoreboard players operation #i.dx weapons.calc -= @s weapons.shake.x
    scoreboard players operation #i.dy weapons.calc = #i.y weapons.calc
    scoreboard players operation #i.dy weapons.calc -= @s weapons.shake.y
    scoreboard players operation @s weapons.shake.x = #i.x weapons.calc
    scoreboard players operation @s weapons.shake.y = #i.y weapons.calc
    execute store result storage weapons:tmp shake.x double 0.01 run scoreboard players get #i.dx weapons.calc
    execute store result storage weapons:tmp shake.y double 0.01 run scoreboard players get #i.dy weapons.calc
    function weapons:impact/shake/turn with storage weapons:tmp shake

function weapons:impact/shake/over:
    scoreboard players set @s weapons.shake 0
    scoreboard players set @s weapons.shake.step 0
    scoreboard players set #i.x weapons.calc 0
    scoreboard players set #i.y weapons.calc 0

# Macro {x, y}: degrees the view turns by, from where it is on the player's screen
function weapons:impact/shake/turn:
    $rotate @s ~$(x) ~$(y)

# As a display of the heaved ground, every tick (weapons.heave: ticks since the blow).
# - The cracks of a chipped block are gone when their time is over.
# - On its second tick the copy of a block, or a piece thrown up, starts to move to where it
#   remembers (`to` in the custom data of its item): the game shows a display move smoothly
#   only from a state it has already drawn.
# - A piece then falls (`down`) and is gone where it lands.
# - The copy of a block stays until its time (weapons.heave.end), sinks back into its block
#   in SINK_TICKS, and is gone.
# - A copy or cracks whose block is no longer there (somebody mined it meanwhile) go at once.
# - A copy drawn upside down (weapons.flipped: the top half of a slab, stairs at the top)
#   keeps that turn through every move.
SINK = sink_data()
function weapons:impact/heaved:
    scoreboard players add @s weapons.heave 1
    execute if entity @s[tag=weapons.chip] run return run function weapons:impact/chipped
    execute if entity @s[tag=weapons.raised] at @s unless block ~ ~-1 ~ #weapons:heaves run return run kill @s
    execute if score @s weapons.heave matches 1 run return run function weapons:impact/heaved/rise
    execute if entity @s[tag=weapons.rubble] run return run function weapons:impact/piece/flies
    execute if score @s weapons.heave < @s weapons.heave.end run return 0
    execute if entity @s[tag=weapons.sinking] run return run kill @s
    tag @s add weapons.sinking
    scoreboard players add @s weapons.heave.end (SINK_TICKS + 1)
    data merge entity @s SINK
    function weapons:impact/heaved/turn

function weapons:impact/heaved/rise:
    data modify entity @s {} merge from entity @s item.components."minecraft:custom_data".to
    function weapons:impact/heaved/turn

function weapons:impact/heaved/turn:
    execute if entity @s[tag=weapons.flipped] run data modify entity @s transformation.right_rotation set value [1.0f, 0.0f, 0.0f, 0.0f]

# As the cracks of a block: their block is under them, or ahead of them when they stand at a
# side of it
function weapons:impact/chipped:
    execute if score @s weapons.heave >= @s weapons.heave.end run return run kill @s
    execute if entity @s[tag=!weapons.chip_beside] at @s unless block ~ ~-0.5 ~ #weapons:ground run return run kill @s
    execute if entity @s[tag=weapons.chip_beside] at @s unless block ^ ^ ^CHIP_BESIDE #weapons:ground run kill @s

function weapons:impact/piece/flies:
    execute if score @s weapons.heave matches (1 + RUBBLE_UP) run return run data modify entity @s {} merge from entity @s item.components."minecraft:custom_data".down
    execute if score @s weapons.heave matches (1 + RUBBLE_UP + RUBBLE_DOWN).. run kill @s

# As the record of a block an older version of the pack broke (a marker where the block was,
# weapons.broken: its place + 1 in LEGACY_BROKEN), at it: the block is put back, the ground
# before the plants on it, unless something else took its place (a barrier held it: that is
# its own). Nothing makes such records any more: this is only for a world that still has some.
function weapons:impact/legacy:
    execute unless block ~ ~ ~ minecraft:barrier unless block ~ ~ ~ #minecraft:replaceable run return run kill @s
    for legacy_index, legacy_name in enumerate(LEGACY_BROKEN):
        LEGACY_NUMBER = legacy_index + 1
        LEGACY_BLOCK = f"minecraft:{legacy_name}"
        execute if score @s weapons.broken matches (LEGACY_NUMBER) run setblock ~ ~ ~ LEGACY_BLOCK
    kill @s
