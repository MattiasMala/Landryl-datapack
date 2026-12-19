# Gravis. As a player whose weapon is ready to attack (weapons:combat/attack), at their position:
# picks the move. The attack is a heavy swing that hits a cone of 120 degrees, 3 blocks long
# (moves and their ticks: landryl/moves.py MOVES).
# Moveset nodes (definitions/tree_gravis.bolt):
#   Reckless Swing  the button kept held winds the swing up for 2 s at most: up to 250% damage,
#                   and the swing reaches 4 blocks from half the charge, 5 at the full charge.
#                   The attack of the press itself is not wound up.
#   Backswing       the swing, the pound and the smash are followed by a backhand swing for 40%
#   Shoulder Check  sprinting: 2 blocks forward, then 90% damage and a strong push
#   Planted Feet    sneaking: a swing all around, 1.5 times the cooldown; while sneaking with a
#                   Gravis weapon nothing pushes the player (weapons:combat/tick)
#   Ground Pound    the attack hits 3 blocks around the point looked at, 4 blocks away at most
#   Overhead Smash  every third attack: 200% in a line 4 blocks long (seen: a cut from above
#                   and the ground cracked along the line; effects: module weapons:vfx)
# The head of the weapon comes down on the ground: where it lands the ground heaves (module
# weapons:impact), ahead of the player for the swing (farther and wider with the charge of a
# Reckless Swing), around the point looked at for the pound, along the line for the smash.
from weapons:moves import charge_factor, every, owned, strike
from weapons:vfx import cracks, vfx
from weapons:impact import impact
from landryl.moves import CHARGE_TICKS

RECKLESS_SWING = owned("gravis", "reckless_swing")
BACKSWING = owned("gravis", "backswing")
SHOULDER_CHECK = owned("gravis", "shoulder_check")
PLANTED_FEET = owned("gravis", "planted_feet")
GROUND_POUND = owned("gravis", "ground_pound")
OVERHEAD_SMASH = owned("gravis", "overhead_smash")
FULL_CHARGE = CHARGE_TICKS["gravis"]
HALF_CHARGE = FULL_CHARGE // 2
BACKHAND_FACTOR = 400
SHOULDER_FACTOR = 900
SHOULDER_PUSH = 3  # levels of Knockback
SHOULDER_DASH = 4  # half blocks
PLANTED_COOLDOWN = 1500
SMASH_FACTOR = 2000
POUND_REACH = 4.0
POUND_STEPS = [0.5, 1.0, 1.5, 2.0, 2.5, 3.0, 3.5, 4.0]

execute if score @s RECKLESS_SWING matches 1.. if score @s weapons.held_for matches 2.. run return run function weapons:move/gravis/wind_up
function weapons:move/gravis/pick

function weapons:move/gravis/wind_up:
    scoreboard players set @s weapons.charge 0
    return run function weapons:move/start/gravis_charge

# Reckless Swing, every tick of the wind-up: let go at the full charge or when the button is released
function weapons:move/gravis/charging:
    scoreboard players add @s weapons.charge 1
    execute if score @s weapons.charge matches (FULL_CHARGE).. run return run function weapons:move/gravis/release
    execute unless score @s weapons.holding matches 1.. run function weapons:move/gravis/release

function weapons:move/gravis/release:
    function weapons:move/defaults
    charge_factor("gravis")
    execute if score @s weapons.charge matches (HALF_CHARGE).. run scoreboard players set #m.level weapons.calc 1
    execute if score @s weapons.charge matches (FULL_CHARGE).. run scoreboard players set #m.level weapons.calc 2
    scoreboard players set @s weapons.charge 0
    function weapons:move/gravis/pick

function weapons:move/gravis/pick:
    execute if predicate weapons:sprinting if score @s SHOULDER_CHECK matches 1.. run return run function weapons:move/start/gravis_shoulder
    execute if predicate weapons:sneaking if score @s PLANTED_FEET matches 1.. run return run function weapons:move/gravis/planted
    scoreboard players add @s weapons.combo 1
    every(3)
    execute if score #n weapons.calc matches 0 if score @s OVERHEAD_SMASH matches 1.. if score @s BACKSWING matches 1.. run return run function weapons:move/start/gravis_smash_back
    execute if score #n weapons.calc matches 0 if score @s OVERHEAD_SMASH matches 1.. run return run function weapons:move/start/gravis_smash
    execute if score @s GROUND_POUND matches 1.. if score @s BACKSWING matches 1.. run return run function weapons:move/start/gravis_pound_back
    execute if score @s GROUND_POUND matches 1.. run return run function weapons:move/start/gravis_pound
    execute if score @s BACKSWING matches 1.. run return run function weapons:move/start/gravis_swing_back
    return run function weapons:move/start/gravis_swing

function weapons:move/gravis/planted:
    scoreboard players set #cool weapons.calc PLANTED_COOLDOWN
    return run function weapons:move/start/gravis_spin

# Planted Feet, as a player holding a Gravis weapon who owns the node, every tick
function weapons:move/gravis/feet:
    execute if predicate weapons:sneaking run return run attribute @s minecraft:knockback_resistance modifier add weapons:planted 1 add_value
    attribute @s minecraft:knockback_resistance modifier remove weapons:planted

# --- what the moves do (as the player, at their position)
# the enemies in the swing get the tag weapons.target: the more charge, the longer the reach
function weapons:move/gravis/arc:
    execute if score @s weapons.m.level matches ..0 anchored eyes positioned ^ ^ ^ anchored feet run function weapons:move/area/cone_60_3
    execute if score @s weapons.m.level matches 1 anchored eyes positioned ^ ^ ^ anchored feet run function weapons:move/area/cone_60_4
    execute if score @s weapons.m.level matches 2.. anchored eyes positioned ^ ^ ^ anchored feet run function weapons:move/area/cone_60_5

function weapons:move/gravis/swing:
    function weapons:move/gravis/arc
    strike(1000)
    playsound minecraft:entity.player.attack.sweep player @a ~ ~ ~ 0.9 0.7
    execute if score @s weapons.m.level matches ..0 rotated ~ 0 positioned ^ ^ ^2:
        impact("slam", 1, shake=0)
    execute if score @s weapons.m.level matches 1 rotated ~ 0 positioned ^ ^ ^2.5:
        impact("slam", 1, crater=2)
    execute if score @s weapons.m.level matches 2.. rotated ~ 0 positioned ^ ^ ^3:
        impact("slam", 2, crater=2)

function weapons:move/gravis/backhand:
    function weapons:move/gravis/arc
    strike(BACKHAND_FACTOR)
    playsound minecraft:entity.player.attack.sweep player @a ~ ~ ~ 0.7 0.9

function weapons:move/gravis/shoulder:
    scoreboard players set #dash weapons.calc SHOULDER_DASH
    function weapons:move/dash
    execute at @s run function weapons:move/gravis/ram

function weapons:move/gravis/ram:
    execute anchored eyes positioned ^ ^ ^ anchored feet run function weapons:move/area/cone_60_3
    strike(SHOULDER_FACTOR, SHOULDER_PUSH)
    playsound minecraft:entity.iron_golem.attack player @a ~ ~ ~ 0.8 0.8

function weapons:move/gravis/spin:
    execute positioned ~ ~1 ~ rotated ~ 0 run function weapons:move/area/circle_3
    strike(1000)
    playsound minecraft:entity.player.attack.sweep player @a ~ ~ ~ 0.9 0.6

function weapons:move/gravis/pound:
    scoreboard players set #slam.n weapons.calc 6
    scoreboard players set #slam.r weapons.calc 6
    execute if function weapons:node/gravis/slam/claim run return 0
    execute anchored eyes positioned ^ ^ ^ anchored feet run function weapons:move/gravis/pound_point
    strike(1000)
    function weapons:node/gravis/slam/at_spot

# at the eyes: the point looked at, just before the first solid block or POUND_REACH blocks away
function weapons:move/gravis/pound_point:
    scoreboard players set #found weapons.calc 0
    for pound_step in POUND_STEPS:
        execute if score #found weapons.calc matches 0 positioned ^ ^ ^pound_step unless block ~ ~ ~ #weapons:passable positioned ^ ^ ^-0.5 run function weapons:move/gravis/pound_here
    execute if score #found weapons.calc matches 0 positioned ^ ^ ^POUND_REACH run function weapons:move/gravis/pound_here

function weapons:move/gravis/pound_here:
    scoreboard players set #found weapons.calc 1
    tag @e[distance=..3, type=!#weapons:not_target, type=!player] add weapons.target
    execute if score #slam.wide weapons.calc matches 1 run tag @e[distance=..4.5, type=!#weapons:not_target, type=!player] add weapons.target
    function weapons:node/gravis/slam/spot
    playsound minecraft:entity.zombie.attack_wooden_door player @a ~ ~ ~ 0.7 0.6
    impact("slam", 2, shake=60)

function weapons:move/gravis/smash:
    scoreboard players set #slam.n weapons.calc 7
    scoreboard players set #slam.r weapons.calc 4
    execute if function weapons:node/gravis/slam/claim run return 0
    execute anchored eyes positioned ^ ^ ^ anchored feet run function weapons:move/area/line_4
    execute if score #slam.wide weapons.calc matches 1 anchored eyes positioned ^ ^ ^ anchored feet run function weapons:move/area/line_6
    strike(SMASH_FACTOR)
    execute positioned ~ ~1.1 ~:
        vfx("slash", "earth", kind="ground", size=7.0, bank=90, ticks=1)
    execute rotated ~ 0 positioned ^ ^0.08 ^2.2:
        cracks("earth", kind="ground", size=3.6, ticks=3)
    execute at @e[tag=weapons.struck] positioned ~ ~1 ~:
        vfx("burst", "earth", size=1.8)
    playsound minecraft:entity.player.attack.crit player @a ~ ~ ~ 0.9 0.6
    execute unless score #slam.wide weapons.calc matches 1:
        impact("slam", 2, crater=0, trench=4, shake=60)
    execute if score #slam.wide weapons.calc matches 1:
        impact("slam", 2, crater=0, trench=6, shake=60)
    execute rotated ~ 0 positioned ^ ^ ^2 run function weapons:node/gravis/slam
