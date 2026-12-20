# Focus abilities (definitions/tree_focus.bolt, docs/spells). This function is the test panel
# of the category: its abilities, each cast by a click.
# What each ability does (as the player, at their position; moves and their ticks: landryl/moves.py):
#   Fireball         a ball of fire: where it hits, 140% within 3 blocks
#   Flame Wall       a wall 7 blocks wide, WALL_AHEAD blocks in front, for 6 s (seven flames,
#                    the model fire): an enemy that touches it burns for 3 s, 60% each second
#                    (again when it still touches it after that), small flames on its body
#                    for as long (landryl/abilities.py FLICKER_*); a projectile of its owner
#                    that flies through it deals 30% more
#   Incinerate       held (INCINERATE_LIMIT ticks at most): a cone 6 blocks long, 4 hits a
#                    second, from 50% up to 100% after 3 s
#   Arcane Missiles  held (MISSILES_LIMIT ticks at most): 5 missiles a second for 35%, each
#                    turning to the enemy looked at when it left (straight ahead without one)
#   Blink            the player is 10 blocks further where they look (before a wall); an image
#                    of them stays for 3 s, and the enemies within BLINK_LURE blocks turn on it
#   Arcane Orb       an orb (a small black hole, the model black_hole) flies 20 blocks in 4 s,
#                    through everything but walls: the enemies within 4 blocks are dragged to
#                    it and take 40% twice a second
#   Smite            a pillar of light from the sky on the enemy looked at within 20 blocks:
#                    160%; the ally nearest to it (within SMITE_ALLY blocks) heals 5% of their
#                    max health
#   Sanctuary        a circle 5 blocks wide where the player stands, for 8 s, and over it a
#                    dome of see-through gold as wide as the circle (the model dome), growing
#                    out of the ground, golden specks drifting around it: the allies in it
#                    heal 3% of their max health each second, and a projectile of the game
#                    that no player shot is removed when it comes within SANCTUARY_STOP
#                    blocks, leaving a golden arrow of light stuck where it stopped
#   Divine Ire       held, 3 s at most; let go, a beam 25 blocks long: up to 450% to the enemies
#                    in it by the time held (IRE_LEAST at least), and the allies in it heal up
#                    to IRE_HEAL percent of their max health the same way
# Allies are the other players and every player's pets, summons and images (module
# weapons:abilities allies; landryl/abilities.py SELF_IS_ALLY). The numbers the texts do not
# give are choices to tune.
from weapons:abilities import ability, allies, around, begin, brand, channel, clear, counter, dots, eid, finish, heal_share, hit, hold, icon, kind, landing, look, mark
from weapons:abilities import REACH_MOST, efficiency, panel, pull, ranged, reach, settle, shot, spawn, thing_hit, unicon
from weapons:vfx import dress, dress_cracks, sky_beam, vfx
from weapons:impact import impact
from weapons:terrain import rise, sight
from landryl.terrain import FALL_DEPTH
from landryl.abilities import FLICKER_EVERY, FLICKER_GROW, FLICKER_HALVES, FLICKER_HEIGHTS, FLICKER_LIFE, FLICKER_OUT, FLICKER_PLACES, FLICKER_RISE, FLICKER_SHARES, FLICKER_SIZES, FLICKER_TALL, FLICKER_TURN

FIREBALL_FACTOR = 1400
FIREBALL_BURST = 3
FIREBALL_SPEED = 3  # half blocks a step of its flight: 1.5 blocks a tick
FIREBALL_LIFE = 24
WALL_TICKS = 120
WALL_AHEAD = 3
WALL_HALF = 3  # blocks to each side: 7 wide
FLAME_SIZE = 1.4  # times its own size a flame of the wall is shown: about 2 blocks tall
BURN_TICKS = 60
BURN_FACTOR = 600
WALL_KINDLE = 1300  # thousandths of its damage a projectile deals after the wall
FED_MOST = 4  # blocks Fuel (weapons:nodes/focus_pyromancer) widens the flames of a wall or a crater at most (the commands need a bound)
INCINERATE_FACTOR = 500
INCINERATE_MOST = 1000
INCINERATE_GROW = 60  # ticks to the full damage
INCINERATE_EVERY = 5
INCINERATE_LIMIT = 100
MISSILES_FACTOR = 350
MISSILES_EVERY = 4
MISSILES_RANGE = 24
MISSILES_LIFE = 24
MISSILES_LIMIT = 100
BLINK_RANGE = 10
BLINK_TICKS = 60
BLINK_LURE = 16
ORB_TICKS = 80
ORB_SPEED = 0.25  # blocks a tick: 20 blocks
ORB_REACH = 4
ORB_FACTOR = 400
ORB_EVERY = 10
ORB_PULL = 50  # thousandths of the way to the orb an enemy is dragged every other tick
SMITE_RANGE = 20
SMITE_FACTOR = 1600
SMITE_HEAL = 5  # percent of the max health
SMITE_ALLY = 8
SANCTUARY_TICKS = 160
SANCTUARY_REACH = 2.5
SANCTUARY_STOP = 3
DOME_SIZE = 3.0  # times its own size the dome of the sanctuary is shown: as wide as its circle, about half as tall
DOME_GROW = 0.05  # share of its size the dome starts at: it grows out of the ground in a few ticks
ARROW_STUCK = 60  # ticks the golden arrow of light stays where the sanctuary stopped a projectile
SANCTUARY_HEAL = 3  # percent of the max health, each second
IRE_LIMIT = 60
IRE_FACTOR = 4500
IRE_LEAST = 1000
IRE_HEAL = 30  # percent of the max health an ally in the beam heals at the full charge

# ------------------------------------------------------------------ Fireball
ability("focus", "fireball")
FIREBALL_LANDS = landing("weapons:ability/focus/fireball/lands")

function weapons:ability/focus/fireball/start:
    begin("focus_fireball")

function weapons:ability/focus/fireball/cast:
    function weapons:combat/payload
    scoreboard players set #s.factor weapons.calc FIREBALL_FACTOR
    function weapons:move/scale
    scoreboard players set #p.burst weapons.calc FIREBALL_BURST
    scoreboard players set #p.speed weapons.calc FIREBALL_SPEED
    scoreboard players set #p.life weapons.calc FIREBALL_LIFE
    scoreboard players set #p.event weapons.calc FIREBALL_LANDS
    shot(0, 0, "orb", "fire", kind="board", size=1.0, ticks=2, glide=True, forever=True, dust="fire")
    playsound minecraft:entity.blaze.shoot player @a ~ ~ ~ 0.8 0.9

# as the ball where it burst
function weapons:ability/focus/fireball/lands:
    vfx("burst", "fire", size=6.0)
    execute positioned ~ ~-0.6 ~:
        vfx("ring", "fire", kind="ground", size=6.0, ticks=1, reach=True)
    impact("blast", 2, reach=True)
    function weapons:node/focus/steam/fireball

# ------------------------------------------------------------------ Flame Wall
ability("focus", "flame_wall")
WALL = kind("focus/wall", tick="weapons:ability/focus/flame_wall/tick", setup="weapons:ability/focus/flame_wall/setup", lasting=True)
FLAME = kind("focus/flame", setup="weapons:ability/focus/flame_wall/flame", lasting=True)
FLAME_TURNED = kind("focus/flame_turned", setup="weapons:ability/focus/flame_wall/flame_turned", lasting=True)
BURNING = mark("burning", each="weapons:ability/focus/flame_wall/burn", end="weapons:ability/focus/flame_wall/quench")
BURNING_BY = f"{BURNING}.by"
FED = counter("fuel_wider")  # on a wall or a crater: the blocks Fuel widened its flames

function weapons:ability/focus/flame_wall/start:
    begin("focus_wall")

# the wall stands across the view; each of its flames goes down to the ground under it
function weapons:ability/focus/flame_wall/raise:
    execute rotated ~ 0 positioned ^ ^0.5 ^WALL_AHEAD:
        spawn(WALL, WALL_TICKS)
        for flame_offset in range(-WALL_HALF, WALL_HALF + 1):
            FLAME_SIDE = flame_offset
            # every other flame is turned and a step ahead in its flicker: no two alike side by side
            FLAME_KIND = (FLAME, FLAME_TURNED)[flame_offset % 2]
            execute positioned ^FLAME_SIDE ^ ^:
                spawn(FLAME_KIND, WALL_TICKS)
        impact("blast", 1, crater=0)
    playsound minecraft:item.firecharge.use player @a ~ ~ ~ 1 0.7

function weapons:ability/focus/flame_wall/setup:
    tag @s add weapons.flame_wall
    settle()

# a flame of the wall; one that Fuel adds to a wall (#wall.fed 1) lasts as long as the wall
# (#wall.left: the ticks it has left, weapons:node/focus/fuel/wall)
function weapons:ability/focus/flame_wall/flame:
    function weapons:ability/focus/flame_wall/kindled
    dress("fire", "fire", kind="model", size=FLAME_SIZE, ticks=2, forever=True)

function weapons:ability/focus/flame_wall/kindled:
    tag @s add weapons.wall_flame
    execute if score #wall.fed weapons.calc matches 1 run scoreboard players operation @s weapons.t.life = #wall.left weapons.calc
    settle()

function weapons:ability/focus/flame_wall/flame_turned:
    function weapons:ability/focus/flame_wall/kindled
    dress("fire", "fire", kind="model", size=FLAME_SIZE, frames=(2, 3, 0, 1), ticks=2, forever=True, turn=(90.0, 0.0, 0.0))

# every tick: the enemies that touch it catch fire, and so do the projectiles of its owner (at
# the flames Fuel added too: FED blocks more at each end)
function weapons:ability/focus/flame_wall/tick:
    for wall_offset in range(-WALL_HALF, WALL_HALF + 1):
        WALL_SIDE = wall_offset
        execute positioned ^WALL_SIDE ^0.5 ^ positioned ~-0.5 ~-0.5 ~-0.5 run tag @e[dx=0, dy=1, dz=0, type=!#weapons:not_target, type=!player, tag=!weapons.thing, tag=!weapons.companion] add weapons.crossing
    for fed_wider in range(1, FED_MOST + 1):
        for fed_side in (-(WALL_HALF + fed_wider), WALL_HALF + fed_wider):
            FED_WIDER = fed_wider
            FED_SIDE = fed_side
            execute if score @s FED matches (FED_WIDER).. positioned ^FED_SIDE ^0.5 ^ positioned ~-0.5 ~-0.5 ~-0.5 run tag @e[dx=0, dy=1, dz=0, type=!#weapons:not_target, type=!player, tag=!weapons.thing, tag=!weapons.companion] add weapons.crossing
    execute as @e[tag=weapons.crossing] if score @s BURNING matches 1.. run tag @s remove weapons.crossing
    execute if entity @e[tag=weapons.crossing] as @a[tag=weapons.master, limit=1] run function weapons:ability/focus/flame_wall/scorch
    scoreboard players operation #owner weapons.calc = @s weapons.t.owner
    for kindle_depth in (-1, 0, 1):
        for kindle_offset in range(-WALL_HALF, WALL_HALF + 1):
            KINDLE_SIDE = kindle_offset
            KINDLE_DEPTH = kindle_depth
            execute positioned ^KINDLE_SIDE ^1 ^KINDLE_DEPTH positioned ~-0.5 ~-1 ~-0.5 as @e[type=#weapons:projectile, tag=weapons.projectile, tag=!weapons.kindled, dx=0, dy=2, dz=0] if score @s weapons.p.owner = #owner weapons.calc run function weapons:ability/focus/flame_wall/kindle
        for kindle_wider in range(1, FED_MOST + 1):
            for kindle_fed in (-(WALL_HALF + kindle_wider), WALL_HALF + kindle_wider):
                KINDLE_WIDER = kindle_wider
                KINDLE_FED = kindle_fed
                execute if score @s FED matches (KINDLE_WIDER).. positioned ^KINDLE_FED ^1 ^KINDLE_DEPTH positioned ~-0.5 ~-1 ~-0.5 as @e[type=#weapons:projectile, tag=weapons.projectile, tag=!weapons.kindled, dx=0, dy=2, dz=0] if score @s weapons.p.owner = #owner weapons.calc run function weapons:ability/focus/flame_wall/kindle
    particle minecraft:flame ~ ~0.6 ~ 1.6 0.5 1.6 0.01 3

# as its owner: the enemies tagged weapons.crossing start to burn
function weapons:ability/focus/flame_wall/scorch:
    brand(BURNING, BURN_TICKS, "weapons.crossing")
    execute as @e[tag=weapons.crossing] at @s:
        icon("flame", "fire", 0, "burning", ())
    tag @e[tag=weapons.crossing] remove weapons.crossing

# as a burning enemy, at its position, every tick: the flames on its body (landryl/abilities.py
# FLICKER_*). One is due when the ticks left of the burn are a multiple of FLICKER_EVERY;
# which one (#flame) says where it stands. The game is asked how wide and how tall the enemy
# is: its box touches a box that starts that far to its side (#flame.out: how many steps of
# FLICKER_HALVES it is wider than), or that high above its feet (#flame.up, FLICKER_HEIGHTS)
function weapons:ability/focus/flame_wall/flicker:
    execute unless score @s BURNING matches (FLICKER_LIFE).. run return 0
    scoreboard players operation #flame weapons.calc = @s BURNING
    scoreboard players set #n weapons.calc FLICKER_EVERY
    scoreboard players operation #t weapons.calc = #flame weapons.calc
    scoreboard players operation #t weapons.calc %= #n weapons.calc
    execute unless score #t weapons.calc matches 0 run return 0
    scoreboard players operation #flame weapons.calc /= #n weapons.calc
    scoreboard players set #n weapons.calc FLICKER_PLACES
    scoreboard players operation #flame weapons.calc %= #n weapons.calc
    scoreboard players set #flame.out weapons.calc 0
    for wide_step in range(len(FLICKER_HALVES)):
        FLAME_HALF = FLICKER_HALVES[wide_step]
        FLAME_WIDER = wide_step + 1
        execute positioned ~FLAME_HALF ~ ~-0.5 if entity @s[dx=0, dy=0, dz=0] run scoreboard players set #flame.out weapons.calc FLAME_WIDER
    scoreboard players set #flame.up weapons.calc 0
    for tall_step in range(len(FLICKER_HEIGHTS)):
        FLAME_HEIGHT = FLICKER_HEIGHTS[tall_step]
        FLAME_TALLER = tall_step + 1
        execute positioned ~-0.5 ~FLAME_HEIGHT ~-0.5 if entity @s[dx=0, dy=0, dz=0] run scoreboard players set #flame.up weapons.calc FLAME_TALLER
    for flame_number in range(FLICKER_PLACES):
        FLAME_NUMBER = flame_number
        FLAME_TURN = round((flame_number * FLICKER_TURN + 180) % 360 - 180, 1)
        FLAME_SIDE = f"weapons:ability/focus/flame_wall/flicker/side_{flame_number % len(FLICKER_SHARES)}"
        execute if score #flame weapons.calc matches (FLAME_NUMBER) rotated FLAME_TURN 0 run function FLAME_SIDE

# turned to the side of the enemy the flame stands on: out to the edge of its body (side_<n>),
# then up to the share of its height that the flames of this turn stand at (rise_<n>)
for flame_share in range(len(FLICKER_SHARES)):
    FLAME_RISE = f"weapons:ability/focus/flame_wall/flicker/rise_{flame_share}"
    function f"weapons:ability/focus/flame_wall/flicker/side_{flame_share}":
        for wide_step in range(len(FLICKER_OUT)):
            FLAME_WIDE = wide_step
            FLAME_OUT = FLICKER_OUT[wide_step]
            execute if score #flame.out weapons.calc matches (FLAME_WIDE) positioned ^ ^ ^FLAME_OUT run function FLAME_RISE
    function FLAME_RISE:
        for tall_step in range(len(FLICKER_TALL)):
            FLAME_TALL = tall_step
            FLAME_UP = round(FLICKER_TALL[tall_step] * FLICKER_SHARES[flame_share], 2)
            execute if score #flame.up weapons.calc matches (FLAME_TALL) positioned ~ ~FLAME_UP ~ run function weapons:ability/focus/flame_wall/flicker/flame

# where a flame stands: it appears FLICKER_GROW times its size, thins and rises, the larger
# the wider the enemy
function weapons:ability/focus/flame_wall/flicker/flame:
    for wide_step in range(len(FLICKER_SIZES)):
        FLAME_WIDE = wide_step
        execute if score #flame.out weapons.calc matches (FLAME_WIDE):
            vfx("flame", "fire", kind="stand", size=FLICKER_SIZES[wide_step], grow=FLICKER_GROW, drift=(0.0, FLICKER_RISE, 0.0), ticks=2)

# as a burning enemy, every tick: the flames on it, and the hit of who set it on fire, each second
function weapons:ability/focus/flame_wall/burn:
    function weapons:ability/focus/flame_wall/flicker
    scoreboard players operation #t weapons.calc = @s BURNING
    scoreboard players set #n weapons.calc 20
    scoreboard players operation #t weapons.calc %= #n weapons.calc
    execute unless score #t weapons.calc matches 1 run return 0
    scoreboard players operation #by weapons.calc = @s BURNING_BY
    tag @s add weapons.target
    execute as @a if score @s weapons.pid = #by weapons.calc run function weapons:ability/focus/flame_wall/sear
    tag @s remove weapons.target

function weapons:ability/focus/flame_wall/sear:
    hit(BURN_FACTOR)

function weapons:ability/focus/flame_wall/quench:
    unicon("burning")

# as a projectile of the owner of the wall, in it
function weapons:ability/focus/flame_wall/kindle:
    tag @s add weapons.kindled
    scoreboard players set #t weapons.calc WALL_KINDLE
    for part in ("damage", "earth", "thunder", "water", "fire", "air"):
        scoreboard players operation @s f"weapons.p.{part}" *= #t weapons.calc
        scoreboard players operation @s f"weapons.p.{part}" /= #thousand weapons.calc
    particle minecraft:flame ~ ~ ~ 0.15 0.15 0.15 0.03 8 force

# ------------------------------------------------------------------ Incinerate
ability("focus", "incinerate")
INCINERATE = channel("weapons:ability/focus/incinerate/each", "weapons:ability/focus/incinerate/release", INCINERATE_LIMIT)

function weapons:ability/focus/incinerate/start:
    hold(INCINERATE)
    begin("focus_pour")
    playsound minecraft:item.firecharge.use player @a ~ ~ ~ 0.8 1.2
    impact("blast", 1, crater=0)

# every tick it is held: flames; every INCINERATE_EVERY ticks the hit, stronger the longer it is held
function weapons:ability/focus/incinerate/each:
    scoreboard players set @s weapons.busy 2
    execute anchored eyes positioned ^ ^-0.3 ^1.5 run particle minecraft:flame ~ ~ ~ 0.3 0.3 0.3 0.08 4
    scoreboard players operation #t weapons.calc = @s weapons.channel_t
    scoreboard players set #n weapons.calc INCINERATE_EVERY
    scoreboard players operation #t weapons.calc %= #n weapons.calc
    execute unless score #t weapons.calc matches 0 run return 0
    scoreboard players operation #s.factor weapons.calc = @s weapons.channel_t
    execute if score #s.factor weapons.calc matches (INCINERATE_GROW + 1).. run scoreboard players set #s.factor weapons.calc INCINERATE_GROW
    scoreboard players set #n weapons.calc (INCINERATE_MOST - INCINERATE_FACTOR)
    scoreboard players operation #s.factor weapons.calc *= #n weapons.calc
    scoreboard players set #n weapons.calc INCINERATE_GROW
    scoreboard players operation #s.factor weapons.calc /= #n weapons.calc
    scoreboard players add #s.factor weapons.calc INCINERATE_FACTOR
    reach("cone_25_6")
    function weapons:combat/strike
    execute anchored eyes positioned ^ ^-0.4 ^0.8 anchored feet:
        vfx("flame", "fire", kind="wall", size=1.1, grow=0.45, drift=(0.0, 0.0, 5.0), ticks=2, level=False)
    execute at @e[tag=weapons.struck] positioned ~ ~1 ~:
        vfx("spark", "fire", size=1.0)
    playsound minecraft:entity.blaze.shoot player @a ~ ~ ~ 0.3 1.6

function weapons:ability/focus/incinerate/release:
    function weapons:move/finish
    playsound minecraft:block.fire.extinguish player @a ~ ~ ~ 0.5 1.2

# ------------------------------------------------------------------ Arcane Missiles
ability("focus", "arcane_missiles")
MISSILES = channel("weapons:ability/focus/arcane_missiles/each", "weapons:ability/focus/arcane_missiles/release", MISSILES_LIMIT)

function weapons:ability/focus/arcane_missiles/start:
    hold(MISSILES)
    begin("focus_missiles")

# every MISSILES_EVERY ticks it is held: a missile, from the left then from the right
function weapons:ability/focus/arcane_missiles/each:
    scoreboard players set @s weapons.busy 2
    scoreboard players operation #t weapons.calc = @s weapons.channel_t
    scoreboard players set #n weapons.calc MISSILES_EVERY
    scoreboard players operation #t weapons.calc %= #n weapons.calc
    execute unless score #t weapons.calc matches 1 run return 0
    look(MISSILES_RANGE)
    function weapons:combat/payload
    scoreboard players set #s.factor weapons.calc MISSILES_FACTOR
    function weapons:move/scale
    execute as @e[tag=weapons.aim, limit=1] run function weapons:ability/focus/arcane_missiles/lock
    function weapons:ability/look/done
    scoreboard players set #p.speed weapons.calc 3
    scoreboard players set #p.life weapons.calc MISSILES_LIFE
    playsound minecraft:entity.illusioner.cast_spell player @a ~ ~ ~ 0.4 1.8
    execute if score #p.home weapons.calc matches 0 run return run function weapons:ability/focus/arcane_missiles/straight
    scoreboard players operation #t weapons.calc = @s weapons.channel_t
    scoreboard players set #n weapons.calc (MISSILES_EVERY * 2)
    scoreboard players operation #t weapons.calc %= #n weapons.calc
    execute if score #t weapons.calc matches 1 run return run function weapons:ability/focus/arcane_missiles/left
    function weapons:ability/focus/arcane_missiles/right

# as the enemy the missile seeks
function weapons:ability/focus/arcane_missiles/lock:
    eid()
    scoreboard players operation #p.home weapons.calc = @s weapons.eid

function weapons:ability/focus/arcane_missiles/straight:
    shot(0, 0, "orb", "arcane", kind="board", size=0.5, ticks=2, glide=True, forever=True, dust="arcane")
    impact("magic", 1, shake=0)

function weapons:ability/focus/arcane_missiles/left:
    shot(-28, -10, "orb", "arcane", kind="board", size=0.5, ticks=2, glide=True, forever=True, dust="arcane")
    impact("magic", 1, shake=0)

function weapons:ability/focus/arcane_missiles/right:
    shot(28, -10, "orb", "arcane", kind="board", size=0.5, ticks=2, glide=True, forever=True, dust="arcane")
    impact("magic", 1, shake=0)

function weapons:ability/focus/arcane_missiles/release:
    function weapons:move/finish

# ------------------------------------------------------------------ Blink
ability("focus", "blink")
IMAGE = kind("focus/image", tick="weapons:ability/focus/blink/tick", end="weapons:ability/focus/blink/gone", setup="weapons:ability/focus/blink/setup", entity="minecraft:mannequin", lasting=True)
LURED = counter("lured")  # on an enemy: the number of the image it turned on last

function weapons:ability/focus/blink/start:
    look(BLINK_RANGE, False)
    # the goal: the feet at the point the view stops at (the point sits on the eye line)
    execute at @e[type=minecraft:marker, tag=weapons.point, limit=1] positioned ~ ~-1.62 ~ run summon minecraft:marker ~ ~ ~ {Tags: ["weapons.way.goal"]}
    function weapons:move/way
    execute if score #way.walked weapons.calc matches ..1 run return run function weapons:ability/focus/blink/blocked
    spawn(IMAGE, BLINK_TICKS)
    execute positioned ~ ~1 ~:
        vfx("puff", "arcane", size=2.4)
    function weapons:ability/focus/blink/arrive
    function weapons:ability/look/done
    playsound minecraft:entity.enderman.teleport player @a ~ ~ ~ 0.7 1.4

# as the player: to the end of the way towards the point their view reached
# (weapons:move/way): the last place of it with room for the body
function weapons:ability/focus/blink/arrive:
    execute at @e[type=minecraft:marker, tag=weapons.way.end, limit=1] run tp @s ~ ~ ~
    function weapons:move/way/done
    function weapons:move/display/moved
    execute at @s positioned ~ ~1 ~:
        vfx("puff", "arcane", size=2.4)
    playsound minecraft:entity.enderman.teleport player @a ~ ~ ~ 0.7 1.6
    impact("magic", 1, shake=0)

# the way would move the player less than a block: nothing happens, and the cost comes back
function weapons:ability/focus/blink/blocked:
    function weapons:move/way/done
    function weapons:ability/look/done
    playsound minecraft:block.fire.extinguish player @s ~ ~ ~ 0.4 1.6
    function weapons:ability/refund

function weapons:ability/focus/blink/setup:
    tag @s add weapons.image
    function weapons:ability/thing/image

# every tick: twice a second the enemies around that have not turned on this image yet do
function weapons:ability/focus/blink/tick:
    particle minecraft:witch ~ ~1 ~ 0.25 0.5 0.25 0.01 1
    scoreboard players operation #t weapons.calc = @s weapons.t.age
    scoreboard players set #n weapons.calc 10
    scoreboard players operation #t weapons.calc %= #n weapons.calc
    execute unless score #t weapons.calc matches 1 run return 0
    scoreboard players operation #lure weapons.calc = @s weapons.t.a
    tag @s add weapons.luring
    execute as @e[distance=..(BLINK_LURE), type=!#weapons:not_target, type=!player, type=!minecraft:armor_stand, tag=!weapons.thing, tag=!weapons.companion] unless score @s LURED = #lure weapons.calc run function weapons:ability/focus/blink/drawn
    tag @s remove weapons.luring

# as an enemy near the image: a hit of no damage from it, and the enemy turns on it
function weapons:ability/focus/blink/drawn:
    scoreboard players operation @s LURED = #lure weapons.calc
    damage @s 0 weapons:taunt by @e[type=minecraft:mannequin, tag=weapons.luring, limit=1]

function weapons:ability/focus/blink/gone:
    execute positioned ~ ~1 ~:
        vfx("puff", "arcane", size=2.0)

# ------------------------------------------------------------------ Arcane Orb
ability("focus", "arcane_orb")
ORB = kind("focus/orb", tick="weapons:ability/focus/arcane_orb/tick", end="weapons:ability/focus/arcane_orb/gone", setup="weapons:ability/focus/arcane_orb/setup")

function weapons:ability/focus/arcane_orb/start:
    begin("focus_orb")

function weapons:ability/focus/arcane_orb/loose:
    execute anchored eyes positioned ^ ^ ^1 anchored feet:
        spawn(ORB, ORB_TICKS)
    playsound minecraft:entity.illusioner.cast_spell player @a ~ ~ ~ 0.9 0.6

# a small black hole: its disc tilted to who looks along its flight, flowing around it
function weapons:ability/focus/arcane_orb/setup:
    dress("black_hole", None, kind="model", size=1.6, centred=True, ticks=2, glide=True, forever=True, dust="arcane", turn=(0.0, 14.0, 22.0), bright=True)

# every tick it flies on, until a wall; the enemies around that it sees are dragged to it, and
# take the hit every ORB_EVERY ticks
function weapons:ability/focus/arcane_orb/tick:
    execute positioned ^ ^ ^ORB_SPEED unless predicate weapons:free run return run function weapons:ability/focus/arcane_orb/stop
    tp @s ^ ^ ^ORB_SPEED
    scoreboard players operation #t weapons.calc = @s weapons.t.age
    scoreboard players set #n weapons.calc 2
    scoreboard players operation #t weapons.calc %= #n weapons.calc
    efficiency("weapons.master")
    execute if score #t weapons.calc matches 0 at @s run function weapons:ability/focus/arcane_orb/drag
    scoreboard players operation #t weapons.calc = @s weapons.t.age
    scoreboard players set #n weapons.calc ORB_EVERY
    scoreboard players operation #t weapons.calc %= #n weapons.calc
    execute if score #t weapons.calc matches 0 at @s run function weapons:ability/focus/arcane_orb/pulse

function weapons:ability/focus/arcane_orb/drag:
    tag @e[distance=0.6..(ORB_REACH * REACH_MOST), type=!#weapons:not_target, type=!player, tag=!weapons.thing, tag=!weapons.companion] add weapons.in_reach
    ranged(ORB_REACH, "weapons.dragged")
    execute as @e[tag=weapons.dragged]:
        pull(ORB_PULL, 0.1, efficient=True)
    tag @e[tag=weapons.dragged] remove weapons.dragged

function weapons:ability/focus/arcane_orb/pulse:
    around(ORB_REACH)
    thing_hit(ORB_FACTOR, away=False)
    vfx("ring", "arcane", kind="board", size=3.0, ticks=1)
    execute at @e[tag=weapons.struck] positioned ~ ~1 ~:
        vfx("spark", "arcane", size=1.2)
    playsound minecraft:block.amethyst_block.chime player @a ~ ~ ~ 1 0.8
    impact("magic", 1, shake=0)

function weapons:ability/focus/arcane_orb/stop:
    finish()

function weapons:ability/focus/arcane_orb/gone:
    vfx("burst", "arcane", size=2.6)

# ------------------------------------------------------------------ Smite
ability("focus", "smite")

function weapons:ability/focus/smite/start:
    begin("focus_smite")

function weapons:ability/focus/smite/call:
    look(SMITE_RANGE)
    execute unless entity @e[tag=weapons.aim] run return run function weapons:ability/focus/smite/none
    tag @e[tag=weapons.aim] add weapons.target
    hit(SMITE_FACTOR)
    execute at @e[tag=weapons.aim, limit=1] run function weapons:ability/focus/smite/light
    function weapons:ability/look/done

function weapons:ability/focus/smite/none:
    function weapons:ability/look/done
    playsound minecraft:block.fire.extinguish player @s ~ ~ ~ 0.4 1.6
    function weapons:ability/refund

# as the player, at the enemy: the pillar, and the ally nearest to it heals
function weapons:ability/focus/smite/light:
    sky_beam("gold", 1.8, 48.0)
    execute positioned ~ ~0.08 ~:
        vfx("sigil", "gold", kind="ground", size=3.0, ticks=2)
    function weapons:node/focus/lantern/light
    function weapons:node/focus/luminary/giving
    allies(SMITE_ALLY, spell=True)
    execute as @e[tag=weapons.ally, sort=nearest, limit=1] at @s:
        heal_share(SMITE_HEAL, efficient=True)
        execute positioned ~ ~1 ~:
            vfx("heal", "gold", size=1.4)
    tag @e[tag=weapons.ally] remove weapons.ally
    function weapons:node/focus/luminary/given
    playsound minecraft:entity.lightning_bolt.impact player @a ~ ~ ~ 0.6 1.8
    impact("holy", 2, crater=1)

# ------------------------------------------------------------------ Sanctuary
ability("focus", "sanctuary")
SANCTUARY = kind("focus/sanctuary", tick="weapons:ability/focus/sanctuary/tick", setup="weapons:ability/focus/sanctuary/setup", lasting=True)

function weapons:ability/focus/sanctuary/start:
    begin("focus_sanctuary")

function weapons:ability/focus/sanctuary/bless:
    spawn(SANCTUARY, SANCTUARY_TICKS)
    playsound minecraft:block.beacon.activate player @a ~ ~ ~ 0.8 1.6

# as the new sanctuary: the circle on the ground, and over it a dome of see-through gold as
# wide as the circle, growing out of the ground in a few ticks; it rides the sanctuary
# (gone with it)
function weapons:ability/focus/sanctuary/setup:
    settle()
    dress("circle", "gold", kind="ground", size=5.0, ticks=3, hold=True, forever=True, spin=1, offset=(0.0, 0.06, 0.0), reach=True)
    execute at @s:
        vfx("dome", "gold", kind="model", size=DOME_SIZE, grow=DOME_GROW, ticks=6, forever=True, follow="ride", bright=True, reach=True)
        sky_beam("gold", 1.6, 24.0)
        function weapons:node/focus/lantern/thing

# every tick: a projectile nobody of the players shot does not enter; every second the allies
# of its owner in it heal
function weapons:ability/focus/sanctuary/tick:
    tag @e[type=#minecraft:impact_projectiles, distance=..(SANCTUARY_STOP * REACH_MOST)] add weapons.in_reach
    ranged(SANCTUARY_STOP, "weapons.stopping", seen=False)
    execute as @e[tag=weapons.stopping] unless function weapons:ability/focus/sanctuary/friendly at @s run function weapons:ability/focus/sanctuary/stopped
    tag @e[tag=weapons.stopping] remove weapons.stopping
    dots("gold", 1, 1.6, 0.4)
    # a few golden specks drift in the dome of light while the sanctuary stands
    dots("gold", 3, 1.8, 2.5, high=1.0)
    scoreboard players operation #t weapons.calc = @s weapons.t.age
    scoreboard players set #n weapons.calc 20
    scoreboard players operation #t weapons.calc %= #n weapons.calc
    execute unless score #t weapons.calc matches 0 run return 0
    execute as @a[tag=weapons.master, limit=1] run function weapons:ability/focus/sanctuary/mend

# as a projectile: 1 when a player shot it
function weapons:ability/focus/sanctuary/friendly:
    execute on origin if entity @s[type=minecraft:player] run return 1
    return 0

# as the projectile the sanctuary stops, at its position with its rotation: a golden arrow of
# light stays stuck there for a few seconds, pointing the way the projectile flew
function weapons:ability/focus/sanctuary/stopped:
    particle minecraft:crit ~ ~ ~ 0.1 0.1 0.1 0.2 6
    vfx("spark", "gold", size=1.0)
    vfx("arrow", "gold", kind="model", size=1.0, centred=True, level=False, life=ARROW_STUCK, bright=True)
    kill @s

# as its owner, at the sanctuary
function weapons:ability/focus/sanctuary/mend:
    function weapons:node/focus/luminary/giving
    allies(SANCTUARY_REACH, spell=True)
    execute as @e[tag=weapons.ally] at @s:
        heal_share(SANCTUARY_HEAL, efficient=True)
        execute positioned ~ ~1 ~:
            vfx("heal", "gold", size=1.2)
    tag @e[tag=weapons.ally] remove weapons.ally
    function weapons:node/focus/luminary/given

# ------------------------------------------------------------------ Divine Ire
ability("focus", "divine_ire")
GATHERED = counter("gathered")  # ticks the light was gathered
IRE = channel("weapons:ability/focus/divine_ire/each", "weapons:ability/focus/divine_ire/release", IRE_LIMIT)

function weapons:ability/focus/divine_ire/start:
    scoreboard players set @s GATHERED 0
    hold(IRE)
    begin("focus_gather")
    clear("weapons.ire")
    vfx("orb", "gold", kind="board", size=1.4, grow=0.2, ticks=2, life=IRE_LIMIT, follow="owner", offset=(0.0, 2.5, 0.0), label="weapons.ire")
    playsound minecraft:block.beacon.ambient player @a ~ ~ ~ 1 1.8

function weapons:ability/focus/divine_ire/each:
    scoreboard players set @s weapons.busy 2
    dots("gold", 2, 0.5, 2.4)

# let go, or after IRE_LIMIT ticks: the time it was held is what the beam is worth
function weapons:ability/focus/divine_ire/release:
    scoreboard players operation @s GATHERED = @s weapons.channel_t
    clear("weapons.ire")
    begin("focus_ire")

# the beam: #s.factor by the time the light was gathered
function weapons:ability/focus/divine_ire/beam:
    scoreboard players operation #s.factor weapons.calc = @s GATHERED
    scoreboard players set #n weapons.calc IRE_FACTOR
    scoreboard players operation #s.factor weapons.calc *= #n weapons.calc
    scoreboard players set #n weapons.calc IRE_LIMIT
    scoreboard players operation #s.factor weapons.calc /= #n weapons.calc
    execute if score #s.factor weapons.calc matches ..(IRE_LEAST - 1) run scoreboard players set #s.factor weapons.calc IRE_LEAST
    reach("line_25")
    function weapons:combat/strike
    # the allies on the beam, up to the first block that is not a space (it stops there, as
    # the beam's hit does)
    tag @s add weapons.self
    scoreboard players set #blocked weapons.calc 0
    for step in range(1, 26):
        BEAM_STEP = step
        execute anchored eyes positioned ^ ^ ^BEAM_STEP unless predicate weapons:free run scoreboard players set #blocked weapons.calc 1
        execute unless score #blocked weapons.calc matches 1 anchored eyes positioned ^ ^ ^BEAM_STEP positioned ~-1 ~-1.5 ~-1 run tag @a[dx=1, dy=1, dz=1, tag=!weapons.self, gamemode=!spectator] add weapons.ally
        execute unless score #blocked weapons.calc matches 1 anchored eyes positioned ^ ^ ^BEAM_STEP positioned ~-1 ~-1.5 ~-1 run tag @e[dx=1, dy=1, dz=1, tag=weapons.companion] add weapons.ally
    tag @s remove weapons.self
    scoreboard players set #delta weapons.calc (IRE_HEAL * 20)
    scoreboard players operation #delta weapons.calc *= @s GATHERED
    scoreboard players set #n weapons.calc IRE_LIMIT
    scoreboard players operation #delta weapons.calc /= #n weapons.calc
    function weapons:ability/efficiency/own/delta
    scoreboard players operation #ire weapons.calc = #delta weapons.calc
    function weapons:node/focus/luminary/giving
    execute as @e[tag=weapons.ally] at @s run function weapons:ability/focus/divine_ire/mend
    tag @e[tag=weapons.ally] remove weapons.ally
    function weapons:node/focus/luminary/given
    scoreboard players set @s GATHERED 0
    execute anchored eyes positioned ^ ^-0.25 ^0.6 anchored feet:
        vfx("beam", "gold", kind="beam", size=1.4, length=25.0, ticks=2)
    execute at @e[tag=weapons.struck] positioned ~ ~1 ~:
        vfx("burst", "gold", size=2.4)
    playsound minecraft:entity.warden.sonic_boom player @a ~ ~ ~ 0.6 1.6
    playsound minecraft:block.beacon.deactivate player @a ~ ~ ~ 1 1.6
    execute at @e[tag=weapons.struck, sort=nearest, limit=1]:
        impact("holy", 2)

# as an ally in the beam
function weapons:ability/focus/divine_ire/mend:
    scoreboard players operation #delta weapons.calc = #ire weapons.calc
    function weapons:health/heal
    execute positioned ~ ~1 ~:
        vfx("heal", "gold", size=1.6)

# ================================================================== ultimates
# Cast with the node they need to be the ultimate in use and a full super (module
# weapons:abilities ultimate). What each does (as the player, at their position):
#   Meteor        where the player looks (METEOR_RANGE blocks at most) a meteor falls on the
#                 ground under that point in 1.5 s, from METEOR_HEIGHT blocks over it (from
#                 under a cave's ceiling or a cliff that reaches that high): it crashes on the
#                 first block or enemy it meets (a roof, a tree), 500% to
#                 every enemy within 5 blocks, and the crater burns 8 s: 40% every second to
#                 the enemies within 4 blocks of it
#   Arcane Surge  for 8 s the spells of the player cost no mana
#   Divine Hymn   held (6 s at most): every second a verse heals the player and every ally
#                 within 10 blocks 6% of their max health, and deals 80% to every enemy within
#                 10 blocks
from weapons:abilities import hook, timer, ultimate
from weapons:vfx import model

# ------------------------------------------------------------------ Meteor
ultimate("focus", "meteor")
METEOR_RANGE = 30
METEOR_HEIGHT = 18
METEOR_FALL = 30
METEOR_STEP = METEOR_HEIGHT / METEOR_FALL
METEOR_REACH = 5
METEOR_FACTOR = 5000
CRATER_TICKS = 160
CRATER_EVERY = 20
CRATER_REACH = 4
CRATER_FACTOR = 400
METEOR = kind("focus/meteor", tick="weapons:ability/focus/meteor/fall", end="weapons:ability/focus/meteor/impact", setup="weapons:ability/focus/meteor/rock")
CRATER = kind("focus/crater", tick="weapons:ability/focus/meteor/burn", setup="weapons:ability/focus/meteor/cracked", lasting=True)

function weapons:ability/focus/meteor/start:
    begin("focus_meteor")

# where it falls: the ground under the point aimed at (FALL_DEPTH blocks down at most), marked
# by a circle; the meteor is made there and rises to where it falls from (weapons:ability/focus/meteor/rock)
function weapons:ability/focus/meteor/call:
    look(METEOR_RANGE)
    scoreboard players set #drop weapons.calc FALL_DEPTH
    execute as @e[tag=weapons.point, limit=1] at @s run function weapons:terrain/ground
    execute at @e[tag=weapons.point, limit=1]:
        spawn(METEOR, METEOR_FALL)
        execute positioned ~ ~0.08 ~:
            vfx("circle", "fire", kind="ground", size=(METEOR_REACH * 2.0), frames=(0, 1, 2, 3), ticks=3, life=METEOR_FALL, hold=True, reach=True)
        impact("magic", 2)
    function weapons:ability/look/done
    playsound minecraft:entity.blaze.shoot player @a ~ ~ ~ 1 0.5

# As the new meteor, on the ground where it falls: up METEOR_HEIGHT blocks when that place is
# free (it falls from the sky, onto what stands over the ground: a roof, a tree); under a block
# that reaches that high (the ceiling of a cave, a cliff), up to the first block over the
# ground. Its life is the fall to the ground at METEOR_STEP blocks a tick, a tick at least.
METEOR_HALVES = METEOR_HEIGHT * 2
function weapons:ability/focus/meteor/rock:
    model("meteor", 1.5, True)
    execute positioned ~ ~METEOR_HEIGHT ~ if predicate weapons:free run return run function weapons:ability/focus/meteor/sky
    rise(METEOR_HEIGHT)
    scoreboard players operation @s weapons.t.life = #rise weapons.calc
    scoreboard players set #n weapons.calc METEOR_FALL
    scoreboard players operation @s weapons.t.life *= #n weapons.calc
    scoreboard players add @s weapons.t.life (METEOR_HALVES - 1)
    scoreboard players set #n weapons.calc METEOR_HALVES
    scoreboard players operation @s weapons.t.life /= #n weapons.calc
    execute if score @s weapons.t.life matches ..0 run scoreboard players set @s weapons.t.life 1

# as the new meteor, METEOR_HEIGHT blocks over the ground where it falls
function weapons:ability/focus/meteor/sky:
    tp @s ~ ~ ~
    scoreboard players set @s weapons.t.life METEOR_FALL

# every tick: down, burning; a block it falls into (it crashes on its top) or an enemy it
# meets on the way stops it there
function weapons:ability/focus/meteor/fall:
    tp @s ~ ~-METEOR_STEP ~ ~12 ~
    execute at @s unless predicate weapons:free run return run function weapons:ability/focus/meteor/landed
    particle minecraft:flame ~ ~0.8 ~ 0.4 0.4 0.4 0.02 6 force
    particle minecraft:large_smoke ~ ~1.4 ~ 0.3 0.6 0.3 0.01 3 force
    execute if score @s weapons.t.age matches 1 run playsound minecraft:entity.ghast.shoot player @a ~ ~-10 ~ 1 0.5
    execute at @s positioned ~-1 ~-1 ~-1 if entity @e[dx=1, dy=1, dz=1, type=!#weapons:not_target, type=!player, type=!minecraft:armor_stand, tag=!weapons.thing, tag=!weapons.companion] run return run function weapons:ability/focus/meteor/met
    execute at @s positioned ~-1 ~-1 ~-1 if entity @e[dx=1, dy=1, dz=1, type=minecraft:armor_stand, tag=weapons.dummy] run function weapons:ability/focus/meteor/met

function weapons:ability/focus/meteor/met:
    tag @s add weapons.met
    finish()

function weapons:ability/focus/meteor/landed:
    finish()
    return 1

# where its fall ends: the impact, then the crater; on the ground, onto its top (a slab, a
# carpet); on an enemy, where it met it
function weapons:ability/focus/meteor/impact:
    execute unless entity @s[tag=weapons.met]:
        settle()
    execute at @s run function weapons:ability/focus/meteor/crash

function weapons:ability/focus/meteor/crash:
    around(METEOR_REACH)
    thing_hit(METEOR_FACTOR)
    vfx("burst", "fire", size=7.0)
    execute positioned ~ ~0.08 ~:
        vfx("ring", "fire", kind="ground", size=12.0, ticks=1, reach=True)
    # the ground heaves twice as far as the meteor hits; the floor of the crater, which
    # burns on (weapons:ability/focus/meteor/crater), stays flat and seen
    impact("blast", 3, crater=(METEOR_REACH * 2), hollow=(CRATER_REACH - 1), reach=True)
    execute as @a[tag=weapons.master, limit=1] run function weapons:ability/focus/meteor/crater
    function weapons:node/focus/steam/meteor

# as the owner, at the impact
function weapons:ability/focus/meteor/crater:
    spawn(CRATER, CRATER_TICKS)

# as the new crater: on the ground (the meteor may have crashed on an enemy over it), the
# cracked ground, for its whole life
function weapons:ability/focus/meteor/cracked:
    settle()
    dress_cracks("fire", kind="ground", size=(CRATER_REACH * 2.0), frames=(0, 1, 2), ticks=3, hold=True, forever=True, offset=(0.0, 0.08, 0.0), reach=True)

# every tick: flames; every CRATER_EVERY ticks the enemies on it burn
function weapons:ability/focus/meteor/burn:
    particle minecraft:flame ~ ~0.3 ~ 2 0.2 2 0.01 4
    particle minecraft:smoke ~ ~0.5 ~ 2 0.3 2 0.01 2
    scoreboard players operation #t weapons.calc = @s weapons.t.age
    scoreboard players set #n weapons.calc CRATER_EVERY
    scoreboard players operation #t weapons.calc %= #n weapons.calc
    execute unless score #t weapons.calc matches 0 run return 0
    # the enemies within its reach (grown by Fuel: weapons:node/focus/fuel/wider), further with
    # the Spell Range of its owner, that it sees
    tag @e[distance=..(CRATER_REACH * REACH_MOST), type=!#weapons:not_target, type=!player, tag=!weapons.thing, tag=!weapons.companion] add weapons.in_reach
    scoreboard players set #reach weapons.calc (CRATER_REACH * 1000)
    execute if score @s FED matches 1.. run function weapons:node/focus/fuel/wider
    function weapons:ability/range/caster
    function weapons:ability/ranged/far
    tag @e[tag=weapons.in_reach] remove weapons.in_reach
    sight("weapons.ranged")
    tag @e[tag=weapons.ranged] add weapons.target
    tag @e[tag=weapons.ranged] remove weapons.ranged
    thing_hit(CRATER_FACTOR, away=False)
    execute at @e[tag=weapons.struck]:
        vfx("fire", "fire", kind="model", size=0.7, ticks=2)

# ------------------------------------------------------------------ Arcane Surge
ultimate("focus", "arcane_surge")
SURGE_TICKS = 160
SURGE = timer("surge")  # ticks the surge still lasts
# while the surge lasts, the spells of the player cost no mana (hook mana, weapons:ability/mana/cost)
hook("mana", "weapons:ability/focus/arcane_surge/free", SURGE)

function weapons:ability/focus/arcane_surge/free:
    scoreboard players set #mana_cost weapons.calc 0

function weapons:ability/focus/arcane_surge/start:
    begin("focus_surge")

function weapons:ability/focus/arcane_surge/rise:
    scoreboard players set @s SURGE SURGE_TICKS
    clear("weapons.surge")
    vfx("sigil", "arcane", kind="ground", size=2.6, frames=(3,), life=SURGE_TICKS, spin=8, follow="owner", offset=(0.0, 0.06, 0.0), label="weapons.surge")
    vfx("burst", "arcane", size=3.0)
    playsound minecraft:block.beacon.power_select player @a ~ ~ ~ 1 1.4
    playsound minecraft:entity.illusioner.cast_spell player @a ~ ~ ~ 1 1.2
    impact("magic", 3)

# ------------------------------------------------------------------ Divine Hymn
ultimate("focus", "divine_hymn")
HYMN_LIMIT = 120
HYMN_EVERY = 20
HYMN_REACH = 10
HYMN_HEAL = 6  # percent of the max health
HYMN_FACTOR = 800
HYMN = channel("weapons:ability/focus/divine_hymn/sing", "weapons:ability/focus/divine_hymn/release", HYMN_LIMIT)

function weapons:ability/focus/divine_hymn/start:
    hold(HYMN)
    begin("focus_hymn")
    clear("weapons.hymn")
    vfx("sigil", "gold", kind="ground", size=4.0, frames=(3,), life=HYMN_LIMIT, spin=4, follow="owner", offset=(0.0, 0.06, 0.0), label="weapons.hymn")
    impact("holy", 3)

# every tick it is held: a verse every HYMN_EVERY ticks, the first at once
function weapons:ability/focus/divine_hymn/sing:
    scoreboard players set @s weapons.busy 2
    particle minecraft:note ~ ~2.2 ~ 0.6 0.3 0.6 1 1
    scoreboard players operation #t weapons.calc = @s weapons.channel_t
    scoreboard players set #n weapons.calc HYMN_EVERY
    scoreboard players operation #t weapons.calc %= #n weapons.calc
    execute unless score #t weapons.calc matches 1 run return 0
    function weapons:node/focus/luminary/giving
    efficiency()
    heal_share(HYMN_HEAL, efficient=True)
    allies(HYMN_REACH, spell=True)
    tag @s remove weapons.ally
    execute as @e[tag=weapons.ally] at @s:
        heal_share(HYMN_HEAL, efficient=True)
        execute positioned ~ ~1 ~:
            vfx("heal", "gold", size=1.2)
    tag @e[tag=weapons.ally] remove weapons.ally
    function weapons:node/focus/luminary/given
    function weapons:node/focus/lantern/light
    around(HYMN_REACH)
    hit(HYMN_FACTOR)
    execute positioned ~ ~0.08 ~:
        vfx("ring", "gold", kind="ground", size=(HYMN_REACH * 2.0), ticks=1, reach=True)
    execute at @e[tag=weapons.struck]:
        sky_beam("gold", 1.0)
    execute at @e[tag=weapons.struck, sort=nearest, limit=1]:
        impact("holy", 1)
    playsound minecraft:block.beacon.ambient player @a ~ ~ ~ 1 1.6
    playsound minecraft:block.note_block.chime player @a ~ ~ ~ 0.8 1.2

function weapons:ability/focus/divine_hymn/release:
    clear("weapons.hymn")
    function weapons:move/finish

# ================================================================== sub effects, keystones, passives
# What the other nodes of the tree do (landryl/nodes.py): a module for each style
from weapons:nodes/focus_pyromancer import make_pyromancer
from weapons:nodes/focus_arcanist import make_arcanist
from weapons:nodes/focus_luminary import make_luminary

make_pyromancer()
make_arcanist(IMAGE, BLINK_TICKS, BLINK_RANGE)
make_luminary()

panel("focus")
