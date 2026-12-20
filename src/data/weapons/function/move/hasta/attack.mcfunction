# Hasta. As a player whose weapon is ready to attack (weapons:combat/attack), at their position:
# picks the move. The attack is a thrust that hits every enemy on the view line, 4 blocks long,
# from the hip and then over the shoulder (moves and their ticks: landryl/moves.py MOVES).
# Moveset nodes (definitions/tree_hasta.bolt):
#   Long Thrust    the button kept held draws the spear back for 1.5 s at most: up to 200% damage,
#                  and from half a second of charge the thrust reaches 7 blocks. The attack of
#                  the press itself is not charged.
#   Low Sweep      sneaking: a sweep 120 degrees wide and 4 blocks long that pushes the enemies
#   Scythe Arc     the attack is a swing 150 degrees wide and 4 blocks long
#   Harvest        every fourth attack pulls the enemies it hits about 2 blocks to the player
#                  (seen: a dark hook in front of the player, claw marks on the enemies pulled;
#                  effects: module weapons:vfx)
#   Trident Throw  sneaking: the weapon flies up to 20 blocks, hits the first enemy and comes back;
#                  no other attack until it is back
#   Three Prongs   the thrust is 3 blocks wide
# Low Sweep and Trident Throw both change the attack while sneaking, Scythe Arc and Three Prongs
# both change the attack: with both nodes of a pair, the second one is used when the ultimate in
# use is the one of its style, the first one otherwise.
from weapons:moves import charge_factor, every, owned, strike, style_of
from weapons:vfx import vfx
from landryl.combat import PROJECTILE_STEP, PROJECTILE_STEPS
from landryl.moves import CHARGE_TICKS
from landryl.tree import ultimate_objective

LONG_THRUST = owned("hasta", "long_thrust")
LOW_SWEEP = owned("hasta", "low_sweep")
SCYTHE_ARC = owned("hasta", "scythe_arc")
HARVEST = owned("hasta", "harvest")
TRIDENT_THROW = owned("hasta", "trident_throw")
THREE_PRONGS = owned("hasta", "three_prongs")
ULTIMATE = ultimate_objective("hasta")
THROW_STYLE = style_of("hasta", "trident_throw")
PRONGS_STYLE = style_of("hasta", "three_prongs")
FULL_CHARGE = CHARGE_TICKS["hasta"]
LONG_CHARGE = 10  # ticks of charge from which the thrust is the long one
SWEEP_PUSH = 1  # levels of Knockback
HARVEST_PULL = 1  # levels of Knockback towards the player: about 2 blocks
THROW_LIFE = 10  # ticks of flight: 20 blocks
FLIGHT_STEP = PROJECTILE_STEP * PROJECTILE_STEPS  # blocks the thrown weapon flies in a tick
RETURN_STEP = 2.5  # blocks per tick on the way back
CATCH_RANGE = 3  # blocks from the eyes at which the weapon is caught
RETURN_TICKS = 60  # a weapon that cannot come back is back anyway

execute if predicate weapons:sneaking if function weapons:move/hasta/sneak run return 1
execute if score @s LONG_THRUST matches 1.. if score @s weapons.held_for matches 2.. run return run function weapons:move/hasta/draw
function weapons:move/hasta/pick

# sneaking: 1 when a node changes the attack
function weapons:move/hasta/sneak:
    execute if score @s TRIDENT_THROW matches 1.. if score @s LOW_SWEEP matches 1.. if score @s ULTIMATE matches (THROW_STYLE) run return run function weapons:move/start/hasta_throw
    execute if score @s LOW_SWEEP matches 1.. run return run function weapons:move/hasta/low_start
    execute if score @s TRIDENT_THROW matches 1.. run return run function weapons:move/start/hasta_throw
    return 0

function weapons:move/hasta/low_start:
    scoreboard players add @s weapons.combo 1
    function weapons:move/hasta/fourth
    return run function weapons:move/start/hasta_low

# Harvest: the flag of the move is 1 on every fourth attack
function weapons:move/hasta/fourth:
    every(4)
    execute if score #n weapons.calc matches 0 if score @s HARVEST matches 1.. run scoreboard players set #m.flag weapons.calc 1

function weapons:move/hasta/draw:
    scoreboard players set @s weapons.charge 0
    return run function weapons:move/start/hasta_charge

# Long Thrust, every tick of the draw: let go at the full charge or when the button is released
function weapons:move/hasta/charging:
    scoreboard players add @s weapons.charge 1
    execute if score @s weapons.charge matches (FULL_CHARGE).. run return run function weapons:move/hasta/release
    execute unless score @s weapons.holding matches 1.. run function weapons:move/hasta/release

function weapons:move/hasta/release:
    function weapons:move/defaults
    charge_factor("hasta")
    execute if score @s weapons.charge matches (LONG_CHARGE).. run scoreboard players set #m.level weapons.calc 1
    scoreboard players set @s weapons.charge 0
    function weapons:move/hasta/pick

function weapons:move/hasta/pick:
    scoreboard players add @s weapons.combo 1
    function weapons:move/hasta/fourth
    execute if score #m.level weapons.calc matches 1.. run return run function weapons:move/start/hasta_long
    execute if score @s THREE_PRONGS matches 1.. if score @s SCYTHE_ARC matches 1.. if score @s ULTIMATE matches (PRONGS_STYLE) run return run function weapons:move/start/hasta_prongs
    execute if score @s SCYTHE_ARC matches 1.. run return run function weapons:move/hasta/arc_side
    execute if score @s THREE_PRONGS matches 1.. run return run function weapons:move/start/hasta_prongs
    every(2)
    execute if score #n weapons.calc matches 0 run return run function weapons:move/start/hasta_thrust_high
    return run function weapons:move/start/hasta_thrust

function weapons:move/hasta/arc_side:
    every(2)
    execute if score #n weapons.calc matches 0 run return run function weapons:move/start/hasta_arc_left
    return run function weapons:move/start/hasta_arc

# --- what the moves do (as the player, at their position)
function weapons:move/hasta/thrust:
    execute anchored eyes positioned ^ ^ ^ anchored feet run function weapons:move/area/line_4
    strike(1000)
    function weapons:move/hasta/reap
    playsound minecraft:entity.player.attack.strong player @a ~ ~ ~ 0.8 1.1

function weapons:move/hasta/long:
    execute anchored eyes positioned ^ ^ ^ anchored feet run function weapons:move/area/line_7
    strike(1000)
    function weapons:move/hasta/reap
    playsound minecraft:entity.player.attack.strong player @a ~ ~ ~ 0.9 0.8

function weapons:move/hasta/low:
    execute anchored eyes positioned ^ ^ ^ anchored feet run function weapons:move/area/cone_60_4
    strike(1000, SWEEP_PUSH)
    function weapons:move/hasta/reap
    playsound minecraft:entity.player.attack.sweep player @a ~ ~ ~ 0.8 0.9

function weapons:move/hasta/arc:
    execute anchored eyes positioned ^ ^ ^ anchored feet run function weapons:move/area/cone_75_4
    strike(1000)
    function weapons:move/hasta/reap
    playsound minecraft:entity.player.attack.sweep player @a ~ ~ ~ 0.8 0.8

function weapons:move/hasta/prongs:
    execute anchored eyes positioned ^ ^ ^ anchored feet run function weapons:move/area/wide_4
    strike(1000)
    function weapons:move/hasta/reap
    playsound minecraft:item.trident.hit player @a ~ ~ ~ 0.8 1

# Harvest: the enemies just hit (weapons.struck) are pulled to the player
function weapons:move/hasta/reap:
    execute unless score @s weapons.m.flag matches 1 run return 0
    execute positioned ~ ~1 ~:
        vfx("slash", "shadow", kind="ground", size=7.0, flip=True, ticks=1)
    execute if score #s.count weapons.calc matches 0 run return 0
    scoreboard players set #p.knockback weapons.calc HARVEST_PULL
    tag @s add weapons.owner
    execute as @e[tag=weapons.struck, type=!minecraft:armor_stand] at @s facing entity @a[tag=weapons.owner, limit=1] feet rotated ~ 0 run function weapons:combat/knockback
    tag @s remove weapons.owner
    execute at @e[tag=weapons.struck] positioned ~ ~1 ~:
        vfx("claw", "shadow", size=1.6)

# Trident Throw: a projectile with the hit of the weapon; the display follows it
# (weapons:move/hasta/flying), then comes back by itself (weapons:move/hasta/returning)
function weapons:move/hasta/throw:
    scoreboard players set #main weapons.calc 1
    function weapons:combat/payload
    scoreboard players operation #s.factor weapons.calc = @s weapons.m.factor
    function weapons:move/scale
    scoreboard players set #p.life weapons.calc THROW_LIFE
    execute anchored eyes positioned ^ ^ ^0.3 summon minecraft:marker run function weapons:move/hasta/thrown
    playsound minecraft:item.trident.throw player @a ~ ~ ~ 0.9 1
    scoreboard players set @s weapons.charge 0
    function weapons:move/defaults
    function weapons:move/start/hasta_flight

# as the new projectile: no particles on its way, the weapon itself is seen
function weapons:move/hasta/thrown:
    function weapons:combat/projectile/new
    tag @s add weapons.thrown

# every tick of the flight (#me: the id of the player, weapons:move/display/mine): the display
# goes where the projectile will be at the end of this tick (the projectiles move after the moves)
function weapons:move/hasta/flying:
    scoreboard players set #detached weapons.calc 1
    execute as @e[type=minecraft:marker, tag=weapons.thrown] if score @s weapons.p.owner = #me weapons.calc run tag @s add weapons.flying
    execute unless entity @e[type=minecraft:marker, tag=weapons.flying, limit=1] run return run function weapons:move/hasta/back
    execute at @e[type=minecraft:marker, tag=weapons.flying, limit=1] run tp @e[type=minecraft:item_display, tag=weapons.mine, limit=1] ^ ^ ^FLIGHT_STEP ~ ~
    tag @e[type=minecraft:marker, tag=weapons.flying] remove weapons.flying

function weapons:move/hasta/back:
    function weapons:move/defaults
    function weapons:move/start/hasta_return

# every tick of the way back: the display moves to the eyes of the player, the butt first
function weapons:move/hasta/returning:
    scoreboard players set #detached weapons.calc 1
    scoreboard players add @s weapons.charge 1
    tag @s add weapons.owner
    execute as @e[type=minecraft:item_display, tag=weapons.mine, limit=1] at @s facing entity @a[tag=weapons.owner, limit=1] eyes run tp @s ^ ^ ^RETURN_STEP
    tag @s remove weapons.owner
    execute anchored eyes positioned ^ ^ ^ if entity @e[type=minecraft:item_display, tag=weapons.mine, distance=..(CATCH_RANGE)] run return run function weapons:move/hasta/caught
    execute if score @s weapons.charge matches (RETURN_TICKS).. run function weapons:move/hasta/caught

function weapons:move/hasta/caught:
    playsound minecraft:item.trident.return player @a ~ ~ ~ 0.8 1
    function weapons:move/defaults
    scoreboard players set #cool weapons.calc 0
    function weapons:move/start/hasta_catch
