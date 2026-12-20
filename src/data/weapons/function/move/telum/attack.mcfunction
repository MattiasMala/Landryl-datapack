# Telum. As a player whose weapon is ready to attack (weapons:combat/attack), at their position:
# picks the move. The attack is an arrow that curves down (TELUM_GRAVITY degrees a tick) and hits
# the first entity it meets; it leaves on the first tick of the move, then the bow is drawn
# again (moves and their ticks: landryl/moves.py MOVES).
# Moveset nodes (definitions/tree_telum.bolt):
#   Full Draw    the button kept held draws the bow for 1.5 s at most: up to 200% damage, and at
#                the full draw the arrow flies almost straight. The shot of the press itself is
#                not drawn further.
#   Double Nock  every third shot looses a second arrow two ticks later (seen: a cross of
#                light at the bow for each of the two; effects: module weapons:vfx)
#   Pack Volley  every fourth shot: where its arrow hits an enemy, the pets of the archer
#                (tag weapons.pet: Call Wolf, Hawk Strike, weapons:ability/telum) leap on it at
#                once, each for its own damage (seen: claw marks at the bow, then on the enemy)
#   Whistling Arrow  sneaking: an arrow that deals nothing. Where it stops, on an enemy or on a
#                block, it leaves a lure for WHISTLE_TICKS: the enemies within 6 blocks turn on
#                it (a hit of no damage from it, as for the image of Shadow Double), the wolf of
#                the archer is sent on it, their hawk circles over it. One lure at a time. It is
#                not a shot for the counts of Double Nock and Pack Volley, and not a count
#                itself: no effect, a note marks the lure
#   Lob          sneaking: the arrow leaves LOB_PITCH degrees above the view, comes down steeply
#                and deals its damage within 2 blocks of where it lands
#   Scattershot  the shot is 3 arrows in a fan, each for 45%
# Whistling Arrow and Lob both change the shot while sneaking: with both nodes, the Lob is used
# when the ultimate in use is the one of its style, the Whistling Arrow otherwise.
from weapons:moves import charge_factor, every, owned, shoot, style_of
from weapons:nodes/telum_saboteur import DEMOLITIONIST, LOB_BIG, LOB_LANDS
from weapons:abilities import kind, landing, own, spawn
from weapons:vfx import vfx
from landryl.combat import FULL_DRAW_GRAVITY, LOB_GRAVITY, TELUM_GRAVITY
from landryl.moves import CHARGE_TICKS, move_id
from landryl.tree import ultimate_objective

FULL_DRAW = owned("telum", "full_draw")
DOUBLE_NOCK = owned("telum", "double_nock")
LOB = owned("telum", "lob")
SCATTERSHOT = owned("telum", "scattershot")
PACK_VOLLEY = owned("telum", "pack_volley")
WHISTLING_ARROW = owned("telum", "whistling_arrow")
ULTIMATE = ultimate_objective("telum")
LOB_STYLE = style_of("telum", "lob")
FULL_CHARGE = CHARGE_TICKS["telum"]
SCATTER_FACTOR = 450
SCATTER_ANGLE = 12  # degrees between two arrows of the fan
LOB_PITCH = -35
LOB_LIFE = 25  # ticks of flight
LOB_BURST = 2  # blocks
WHISTLE_RANGE = 6  # blocks
WHISTLE_TICKS = 100  # the lure stays: not in the text
DOUBLE = move_id("telum_double")
VOLLEY_LANDS = landing("weapons:move/telum/volley_lands")
WHISTLE_LANDS = landing("weapons:move/telum/whistle_lands")
LURE = kind("telum/lure", tick="weapons:move/telum/lure_tick", setup="weapons:move/telum/lure_setup", entity="minecraft:mannequin", lasting=True)

execute if predicate weapons:sneaking if function weapons:move/telum/sneak run return 1
execute if score @s FULL_DRAW matches 1.. if score @s weapons.held_for matches 2.. run return run function weapons:move/telum/draw
function weapons:move/telum/pick

# sneaking: 1 when a node changes the shot
function weapons:move/telum/sneak:
    execute if score @s LOB matches 1.. if score @s WHISTLING_ARROW matches 1.. if score @s ULTIMATE matches (LOB_STYLE) run return run function weapons:move/telum/lob_start
    execute if score @s WHISTLING_ARROW matches 1.. run return run function weapons:move/start/telum_whistle
    execute if score @s LOB matches 1.. run return run function weapons:move/telum/lob_start
    return 0

function weapons:move/telum/lob_start:
    scoreboard players add @s weapons.combo 1
    function weapons:move/telum/fourth
    return run function weapons:move/start/telum_lob

function weapons:move/telum/draw:
    scoreboard players set @s weapons.charge 0
    return run function weapons:move/start/telum_charge

# Full Draw, every tick of the draw: let go at the full draw or when the button is released
function weapons:move/telum/drawing:
    scoreboard players add @s weapons.charge 1
    execute if score @s weapons.charge matches (FULL_CHARGE).. run return run function weapons:move/telum/release
    execute unless score @s weapons.holding matches 1.. run function weapons:move/telum/release

function weapons:move/telum/release:
    function weapons:move/defaults
    charge_factor("telum")
    execute if score @s weapons.charge matches (FULL_CHARGE).. run scoreboard players set #m.level weapons.calc 1
    scoreboard players set @s weapons.charge 0
    function weapons:move/telum/pick

function weapons:move/telum/pick:
    scoreboard players add @s weapons.combo 1
    function weapons:move/telum/fourth
    every(3)
    execute if score #n weapons.calc matches 0 if score @s DOUBLE_NOCK matches 1.. run return run function weapons:move/start/telum_double
    return run function weapons:move/start/telum_shot

# Pack Volley: the flag of the move is 1 on every fourth shot
function weapons:move/telum/fourth:
    every(4)
    execute if score #n weapons.calc matches 0 if score @s PACK_VOLLEY matches 1.. run scoreboard players set #m.flag weapons.calc 1

# --- what the moves do (as the player, at their position)
function weapons:move/telum/loose:
    scoreboard players set #main weapons.calc 1
    function weapons:combat/payload
    scoreboard players set #p.arrow weapons.calc 1
    scoreboard players operation #s.factor weapons.calc = @s weapons.m.factor
    execute if score @s SCATTERSHOT matches 1.. run function weapons:move/telum/split
    function weapons:move/scale
    scoreboard players set #p.gravity weapons.calc TELUM_GRAVITY
    execute if score @s weapons.m.level matches 1.. run scoreboard players set #p.gravity weapons.calc FULL_DRAW_GRAVITY
    execute if score @s weapons.m.flag matches 1 run function weapons:move/telum/volley
    shoot("telum_shot")
    scoreboard players set #p.event weapons.calc 0
    execute if score @s weapons.move matches (DOUBLE) anchored eyes positioned ^-0.35 ^-0.15 ^0.9 anchored feet:
        vfx("cross", "gold", size=0.8, ticks=1)
    execute if score @s SCATTERSHOT matches 1.. run function weapons:move/telum/fan
    playsound minecraft:entity.arrow.shoot player @a ~ ~ ~ 0.8 1.2

function weapons:move/telum/split:
    scoreboard players set #t weapons.calc SCATTER_FACTOR
    scoreboard players operation #s.factor weapons.calc *= #t weapons.calc
    scoreboard players operation #s.factor weapons.calc /= #thousand weapons.calc

function weapons:move/telum/fan:
    shoot("telum_shot", -SCATTER_ANGLE)
    shoot("telum_shot", SCATTER_ANGLE)

function weapons:move/telum/lob:
    scoreboard players set #main weapons.calc 1
    function weapons:combat/payload
    scoreboard players set #p.arrow weapons.calc 1
    scoreboard players operation #s.factor weapons.calc = @s weapons.m.factor
    function weapons:move/scale
    scoreboard players set #p.gravity weapons.calc LOB_GRAVITY
    scoreboard players set #p.burst weapons.calc LOB_BURST
    execute if score @s DEMOLITIONIST matches 1.. run scoreboard players set #p.burst weapons.calc LOB_BIG
    scoreboard players set #p.life weapons.calc LOB_LIFE
    scoreboard players set #p.event weapons.calc LOB_LANDS
    execute if score @s weapons.m.flag matches 1 run function weapons:move/telum/volley
    shoot("telum_lob", 0, LOB_PITCH)
    playsound minecraft:entity.arrow.shoot player @a ~ ~ ~ 0.8 0.8

# Pack Volley: this arrow calls the pets on what it hits (the other arrows of the move do not)
function weapons:move/telum/volley:
    scoreboard players set @s weapons.m.flag 0
    scoreboard players set #p.event weapons.calc VOLLEY_LANDS
    execute anchored eyes positioned ^-0.35 ^-0.15 ^0.9 anchored feet:
        vfx("claw", "nature", size=0.9, ticks=1)
    playsound minecraft:entity.wolf.growl player @a ~ ~ ~ 0.5 1.5

# as that arrow where it hit an enemy: the pets leap on the nearest one it hit. Their hits
# change what a hit carries and take the tags of the arrow's hit away: both are put back for
# what comes after (weapons:ability/arrow)
function weapons:move/telum/volley_lands:
    execute unless score #landed weapons.calc matches 1 run return 0
    tag @e[tag=weapons.target, sort=nearest, limit=1] add weapons.prey
    tag @e[tag=weapons.target] add weapons.volley_hit
    tag @e[tag=weapons.target] remove weapons.target
    execute as @a[tag=weapons.owner, limit=1] run function weapons:ability/telum/kill_command/volley
    function weapons:combat/projectile/load
    tag @e[tag=weapons.volley_hit] add weapons.target
    tag @e[tag=weapons.volley_hit] remove weapons.volley_hit
    tag @e[tag=weapons.prey] remove weapons.prey

# Whistling Arrow: an arrow of the bow that carries no damage
function weapons:move/telum/whistle:
    scoreboard players set #main weapons.calc 1
    function weapons:combat/payload
    scoreboard players set #p.damage weapons.calc 0
    scoreboard players set #p.gravity weapons.calc TELUM_GRAVITY
    scoreboard players set #p.event weapons.calc WHISTLE_LANDS
    shoot("telum_shot")
    playsound minecraft:entity.arrow.shoot player @a ~ ~ ~ 0.8 1.7
    playsound minecraft:block.note_block.flute player @a ~ ~ ~ 0.6 1.6

# as that arrow where it stopped, on an enemy or on a block (not one whose life ended in the air)
function weapons:move/telum/whistle_lands:
    execute if score #landed weapons.calc matches 3 run return 0
    execute as @a[tag=weapons.owner, limit=1] run function weapons:move/telum/whistled

# as the archer, at that point: the lure, in the place of the one they had
function weapons:move/telum/whistled:
    own("weapons.lure")
    execute as @e[tag=weapons.own] run function weapons:ability/thing/remove
    spawn(LURE, WHISTLE_TICKS)
    playsound minecraft:block.note_block.flute player @a ~ ~ ~ 2 2

# as the new lure (#t.owner: the weapons.pid of the archer): a mannequin nobody sees or moves,
# with health enough to last. Each enemy within WHISTLE_RANGE takes a hit of no damage from it
# and turns on it, the wolf of the archer is sent on it; their hawk, when it circles, is called
# to it (weapons:ability/telum/hawk_strike/tick)
function weapons:move/telum/lure_setup:
    tag @s add weapons.lure
    data merge entity @s {Silent: 1b, NoGravity: 1b, immovable: 1b, hide_description: 1b}
    effect give @s minecraft:invisibility infinite 0 true
    attribute @s minecraft:scale base set 0.1
    attribute @s minecraft:knockback_resistance base set 1
    attribute @s minecraft:max_health base set 1024
    data modify entity @s Health set value 1024f
    tag @s add weapons.luring
    execute as @e[distance=..(WHISTLE_RANGE), type=!#weapons:not_target, type=!player, type=!minecraft:armor_stand, tag=!weapons.thing, tag=!weapons.companion] run damage @s 0 weapons:taunt by @e[type=minecraft:mannequin, tag=weapons.luring, limit=1]
    tag @s add weapons.prey
    execute as @e[type=minecraft:wolf, tag=weapons.wolf] if score @s weapons.t.owner = #t.owner weapons.calc run function weapons:ability/telum/call_wolf/send
    tag @s remove weapons.prey
    execute as @e[tag=weapons.hawk, scores={weapons.t.a=1}] if score @s weapons.t.owner = #t.owner weapons.calc run scoreboard players set @s weapons.t.b 1
    tag @s remove weapons.luring

# every tick: twice a second a note where the lure is
function weapons:move/telum/lure_tick:
    scoreboard players operation #t weapons.calc = @s weapons.t.age
    scoreboard players set #n weapons.calc 10
    scoreboard players operation #t weapons.calc %= #n weapons.calc
    execute if score #t weapons.calc matches 1 run particle minecraft:note ~ ~0.5 ~ 0 0 0 1 1 force
