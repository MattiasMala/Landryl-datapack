# Hasta abilities (definitions/tree_hasta.bolt, docs/spells). This function is the test panel
# of the category: its abilities, each cast by a click.
# What each ability does (as the player, at their position; moves and their ticks: landryl/moves.py):
#   Harpoon         a hooked spear flies 15 blocks: 100% to the enemy it hits, and the player is
#                   thrown to it; sneaking, the enemy is thrown to the player instead
#   Wildfire Trap   a trap is thrown; on the ground it goes off when an enemy comes within
#                   TRAP_NEAR blocks: 180% within 4 blocks, and for 5 s the enemies there burn
#   Spearfield      a field 4 blocks wide for 8 s, FIELD_AHEAD blocks in front (a circle of
#                   green light that grows spikes of the same light: the model spear_tips): an
#                   enemy in it takes 50% for each block it walks
#   Reap            a scythe of darkness sweeps in front from the right to the left (the model
#                   scythe): 160% to every enemy in half a circle 5 blocks wide; each one gives
#                   a soul, SOULS_MOST at most (shown as small orbs over the player)
#   Death Grip      the enemy looked at within 15 blocks takes 100% and is thrown to the player,
#                   on a chain of darkness that is seen between the two while it comes (the
#                   model chain, a length a block); their next hit on it (within GRIP_TICKS) is
#                   a critical hit
#   Soul Rend       a skull flies to the enemy looked at (the model soul_skull): 100% plus 60%
#                   for each soul, all spent; a third of the damage dealt heals the player
#   Riptide         the player is thrown 10 blocks where they look (flat ground), 20 in water or
#                   under the rain; the enemies within TIDE_REACH blocks of the way take 120%, once
#   Whirlpool       where the player looks (POOL_RANGE blocks at most), 5 blocks wide, for 6 s
#                   (two swirls, the inner one faster, each turned smoothly): the enemies in it
#                   are dragged to its centre and take 50% each second
#   Storm Lance     a bolt of lightning (the model lightning, crackling): 150% to the enemy it
#                   hits, then it jumps up to 4 times to the nearest enemy within 5 blocks it
#                   has not touched, 20% weaker each jump
# The numbers the texts do not give are choices to tune.
from weapons:abilities import ability, arc, around, begin, brand, clear, counter, eid, enemy_near, finish, hit, hook, icon, kind, landing, look, make_crit, mark, nearest
from weapons:abilities import REACH_MOST, efficiency, panel, pull, ranged, reach, seek, settle, shot, spawn, thing_hit, unicon
from weapons:vfx import dress, frame, model, vfx, wake
from weapons:impact import impact
from weapons:terrain import crawl, sight
from landryl.abilities import impulse_number

HARPOON_FACTOR = 1000
HARPOON_SPEED = 3  # half blocks a step of its flight: 1.5 blocks a tick
HARPOON_LIFE = 11  # ticks: 15 blocks
PULL_NEAR = impulse_number("pull_5")
PULL_MID = impulse_number("pull_8")
PULL_FAR = impulse_number("pull_12")
TRAP_FACTOR = 1800
TRAP_REACH = 4
TRAP_NEAR = 1.5
TRAP_ARM = 10  # ticks on the ground before it can go off
TRAP_TICKS = 600  # a trap nobody walks on is gone after this long
TRAP_FLIGHT = 30
FIRE_TICKS = 100
FIELD_TICKS = 160
FIELD_REACH = 2
FIELD_AHEAD = 2.5
FIELD_FACTOR = 500
REAP_FACTOR = 1600
REAP_SWING = 5  # ticks the scythe is seen sweeping
SOULS_MOST = 5
GRIP_RANGE = 15
GRIP_FACTOR = 1000
GRIP_TICKS = 200
GRIP_CHAIN = 14  # ticks the chain is seen at most: it is gone when the enemy is there
REND_FACTOR = 1000
REND_SOUL = 600
REND_RANGE = 24
REND_LIFE = 40
TIDE_FACTOR = 1200
TIDE_REACH = 2
FLY_NEAR = impulse_number("fly_10")
FLY_FAR = impulse_number("fly_20")
POOL_RANGE = 16
POOL_TICKS = 120
POOL_REACH = 2.5
POOL_FACTOR = 500
POOL_PULL = 60  # thousandths of the way to the centre an enemy is dragged every other tick
LANCE_FACTOR = 1500
LANCE_LIFE = 16
LANCE_JUMPS = 4
LANCE_REACH = 5
LANCE_KEPT = 800  # thousandths of the last hit a jump deals

# ------------------------------------------------------------------ Harpoon
ability("hasta", "harpoon")
HARPOON_LANDS = landing("weapons:ability/hasta/harpoon/lands")

function weapons:ability/hasta/harpoon/start:
    begin("hasta_harpoon")

function weapons:ability/hasta/harpoon/throw:
    function weapons:combat/payload
    scoreboard players set #s.factor weapons.calc HARPOON_FACTOR
    function weapons:move/scale
    scoreboard players set #p.life weapons.calc HARPOON_LIFE
    scoreboard players set #p.speed weapons.calc HARPOON_SPEED
    scoreboard players set #p.event weapons.calc HARPOON_LANDS
    shot(0, 0, "thrust", "nature", kind="beam", size=0.6, length=2.4, frames=(1,), glide=True, forever=True, dust="nature")
    playsound minecraft:item.trident.throw player @a ~ ~ ~ 0.9 0.8

# as the harpoon where it stopped: on an enemy, one of the two is pulled to the other
function weapons:ability/hasta/harpoon/lands:
    execute unless score #landed weapons.calc matches 1 run return 0
    impact("thrust", 1)
    tag @e[tag=weapons.target, sort=nearest, limit=1] add weapons.hooked
    execute as @a[tag=weapons.owner, limit=1] at @s run function weapons:ability/hasta/harpoon/reel
    tag @e[tag=weapons.hooked] remove weapons.hooked

# as the player, at their position: turned to the enemy and thrown to it, harder the further it is
function weapons:ability/hasta/harpoon/reel:
    tag @e[tag=weapons.hooked] add weapons.arc_end
    arc("nature")
    tag @e[tag=weapons.arc_end] remove weapons.arc_end
    execute if predicate weapons:sneaking run return run function weapons:ability/hasta/harpoon/drag
    tp @s ~ ~ ~ facing entity @e[tag=weapons.hooked, limit=1] eyes
    scoreboard players set #launch weapons.calc PULL_NEAR
    execute if entity @e[tag=weapons.hooked, distance=5.5..] run scoreboard players set #launch weapons.calc PULL_MID
    execute if entity @e[tag=weapons.hooked, distance=9.5..] run scoreboard players set #launch weapons.calc PULL_FAR
    function weapons:ability/launch
    playsound minecraft:item.trident.riptide_2 player @a ~ ~ ~ 0.7 1.2

# sneaking: the enemy comes to the player
function weapons:ability/hasta/harpoon/drag:
    execute as @e[tag=weapons.hooked, limit=1]:
        pull()
    playsound minecraft:entity.fishing_bobber.retrieve player @a ~ ~ ~ 1 0.7

# ------------------------------------------------------------------ Wildfire Trap
ability("hasta", "wildfire_trap")
TRAP_LANDS = landing("weapons:ability/hasta/wildfire_trap/lands")
TRAP = kind("hasta/trap", tick="weapons:ability/hasta/wildfire_trap/watch", setup="weapons:ability/hasta/wildfire_trap/laid", lasting=True)
WILDFIRE = kind("hasta/wildfire", tick="weapons:ability/hasta/wildfire_trap/burn", setup="weapons:ability/hasta/wildfire_trap/lit", lasting=True)

function weapons:ability/hasta/wildfire_trap/start:
    begin("hasta_trap")

function weapons:ability/hasta/wildfire_trap/throw:
    function weapons:combat/payload
    scoreboard players set #p.damage weapons.calc 0
    scoreboard players set #p.gravity weapons.calc 7
    scoreboard players set #p.speed weapons.calc 2
    scoreboard players set #p.life weapons.calc TRAP_FLIGHT
    scoreboard players set #p.event weapons.calc TRAP_LANDS
    shot(0, -10, "trap", None, homing=False, kind="board", size=0.9, frames=(0,), glide=True, forever=True)
    playsound minecraft:entity.snowball.throw player @a ~ ~ ~ 0.8 0.7

# as the trap where it stopped: it is laid there, on the ground
function weapons:ability/hasta/wildfire_trap/lands:
    execute as @a[tag=weapons.owner, limit=1] run function weapons:ability/hasta/wildfire_trap/lay

function weapons:ability/hasta/wildfire_trap/lay:
    spawn(TRAP, TRAP_TICKS)
    playsound minecraft:block.chain.place player @a ~ ~ ~ 0.8 0.8

function weapons:ability/hasta/wildfire_trap/laid:
    settle()
    model("trap")

# every tick, once armed: an enemy near sets it off
function weapons:ability/hasta/wildfire_trap/watch:
    execute if score @s weapons.t.age matches ..(TRAP_ARM) run return 0
    enemy_near(TRAP_NEAR)
    execute if score #near weapons.calc matches 0 run return 0
    function weapons:ability/hasta/wildfire_trap/fire

# as the trap, at its position: it goes off (an enemy near, or Tripwire set it off:
# weapons:nodes/hasta_lancer)
function weapons:ability/hasta/wildfire_trap/fire:
    around(TRAP_REACH)
    thing_hit(TRAP_FACTOR)
    impact("blast", 2, reach=True)
    execute as @a[tag=weapons.master, limit=1] run function weapons:ability/hasta/wildfire_trap/ignite
    execute positioned ~ ~1 ~:
        vfx("burst", "nature", size=6.0)
    execute positioned ~ ~0.08 ~:
        vfx("ring", "nature", kind="ground", size=8.0, ticks=1, reach=True)
    particle minecraft:lava ~ ~0.5 ~ 1 0.3 1 0 12
    finish()
    function weapons:node/hasta/tripwire/sprung

function weapons:ability/hasta/wildfire_trap/ignite:
    spawn(WILDFIRE, FIRE_TICKS)

function weapons:ability/hasta/wildfire_trap/lit:
    dress("fire", "nature", kind="model", size=1.5, ticks=2, forever=True)

# the ground burns: the enemies on it catch fire (a training dummy would burn down: not it)
function weapons:ability/hasta/wildfire_trap/burn:
    particle minecraft:flame ~ ~0.2 ~ 1.8 0.1 1.8 0.01 5
    particle minecraft:smoke ~ ~0.6 ~ 1.8 0.3 1.8 0.01 2
    scoreboard players operation #t weapons.calc = @s weapons.t.age
    scoreboard players set #n weapons.calc 10
    scoreboard players operation #t weapons.calc %= #n weapons.calc
    execute if score #t weapons.calc matches 1 run function weapons:ability/hasta/wildfire_trap/kindle

# the enemies around that the fire reaches (a block in the way shields them) catch fire
function weapons:ability/hasta/wildfire_trap/kindle:
    tag @e[distance=..(TRAP_REACH * REACH_MOST), type=!#weapons:not_target, type=!player, type=!minecraft:armor_stand, tag=!weapons.thing, tag=!weapons.companion] add weapons.in_reach
    ranged(TRAP_REACH, "weapons.igniting")
    execute as @e[tag=weapons.igniting] run data modify entity @s Fire set value 40s
    tag @e[tag=weapons.igniting] remove weapons.igniting

# ------------------------------------------------------------------ Spearfield
ability("hasta", "spearfield")
FIELD = kind("hasta/field", tick="weapons:ability/hasta/spearfield/tick", setup="weapons:ability/hasta/spearfield/setup", lasting=True)
SPIKE = kind("hasta/spike", setup="weapons:ability/hasta/spearfield/spike", lasting=True)
INFIELD = mark("infield")  # on an enemy: it was in a field on the last tick
WALKED = counter("walked")  # hundredths of a block it walked in the field since its last hit
FIELD_X = counter("field_x")  # where it was on the last tick (hundredths of a block)
FIELD_Z = counter("field_z")

function weapons:ability/hasta/spearfield/start:
    begin("hasta_field")

# the field is planted FIELD_AHEAD blocks in front, or where the player stands when that place is not free
function weapons:ability/hasta/spearfield/plant:
    scoreboard players set #free weapons.calc 0
    execute rotated ~ 0 positioned ^ ^0.5 ^FIELD_AHEAD if block ~ ~ ~ #weapons:passable run scoreboard players set #free weapons.calc 1
    execute if score #free weapons.calc matches 1 rotated ~ 0 positioned ^ ^0.5 ^FIELD_AHEAD run function weapons:ability/hasta/spearfield/lay
    execute if score #free weapons.calc matches 0 run function weapons:ability/hasta/spearfield/lay
    playsound minecraft:item.trident.hit_ground player @a ~ ~ ~ 0.9 0.7

function weapons:ability/hasta/spearfield/lay:
    spawn(FIELD, FIELD_TICKS)
    impact("thrust", 1, shake=0)
    for spot in ((0.0, 0.0), (1.2, 0.4), (-1.2, -0.4), (0.4, -1.2), (-0.4, 1.2)):
        SPOT_X = spot[0]
        SPOT_Z = spot[1]
        execute positioned ~SPOT_X ~ ~SPOT_Z:
            spawn(SPIKE, FIELD_TICKS)

function weapons:ability/hasta/spearfield/setup:
    settle()
    dress("circle", "nature", kind="ground", size=4.0, ticks=2, hold=True, forever=True, offset=(0.0, 0.06, 0.0))

function weapons:ability/hasta/spearfield/spike:
    settle()
    dress("spear_tips", "nature", kind="model", size=1.3, forever=True)

# every tick: the enemies in the field walk, and the ones that walked a block take the hit
function weapons:ability/hasta/spearfield/tick:
    tag @e[distance=..(FIELD_REACH * REACH_MOST), type=!#weapons:not_target, type=!player, tag=!weapons.thing, tag=!weapons.companion] add weapons.in_reach
    ranged(FIELD_REACH, "weapons.afield", seen=False)
    execute as @e[tag=weapons.afield] run function weapons:ability/hasta/spearfield/walk
    tag @e[tag=weapons.afield] remove weapons.afield
    sight()
    execute unless entity @e[tag=weapons.target] run return 0
    thing_hit(FIELD_FACTOR, away=False)
    execute at @e[tag=weapons.struck]:
        vfx("spikes", "nature", kind="stand", size=1.0, ticks=1)
    playsound minecraft:item.trident.hit player @a ~ ~ ~ 0.5 1.4
    function weapons:node/hasta/tripwire/sprung

# as an enemy in a field: how far it went since the last tick, about: the longer side of the
# step plus 0.4 of the shorter
function weapons:ability/hasta/spearfield/walk:
    execute store result score #x weapons.calc run data get entity @s Pos[0] 100
    execute store result score #z weapons.calc run data get entity @s Pos[2] 100
    execute unless score @s INFIELD matches 1.. run function weapons:ability/hasta/spearfield/enter
    scoreboard players operation #dx weapons.calc = #x weapons.calc
    scoreboard players operation #dx weapons.calc -= @s FIELD_X
    scoreboard players operation #dz weapons.calc = #z weapons.calc
    scoreboard players operation #dz weapons.calc -= @s FIELD_Z
    scoreboard players set #t weapons.calc -1
    execute if score #dx weapons.calc matches ..-1 run scoreboard players operation #dx weapons.calc *= #t weapons.calc
    execute if score #dz weapons.calc matches ..-1 run scoreboard players operation #dz weapons.calc *= #t weapons.calc
    scoreboard players operation #long weapons.calc = #dx weapons.calc
    scoreboard players operation #long weapons.calc > #dz weapons.calc
    scoreboard players operation #short weapons.calc = #dx weapons.calc
    scoreboard players operation #short weapons.calc < #dz weapons.calc
    scoreboard players set #t weapons.calc 4
    scoreboard players operation #short weapons.calc *= #t weapons.calc
    scoreboard players operation #short weapons.calc /= #ten weapons.calc
    scoreboard players operation #long weapons.calc += #short weapons.calc
    scoreboard players operation @s WALKED += #long weapons.calc
    scoreboard players operation @s FIELD_X = #x weapons.calc
    scoreboard players operation @s FIELD_Z = #z weapons.calc
    scoreboard players set @s INFIELD 2
    tag @s add weapons.marked
    execute if score @s WALKED matches 100.. run tag @s add weapons.target
    execute if score @s WALKED matches 100.. run scoreboard players remove @s WALKED 100

function weapons:ability/hasta/spearfield/enter:
    scoreboard players operation @s FIELD_X = #x weapons.calc
    scoreboard players operation @s FIELD_Z = #z weapons.calc
    scoreboard players set @s WALKED 0

# ------------------------------------------------------------------ Reap
ability("hasta", "reap")
SOULS = counter("souls")

function weapons:ability/hasta/reap/start:
    begin("hasta_reap")

function weapons:ability/hasta/reap/sweep:
    reach("cone_90_2.5")
    hit(REAP_FACTOR)
    scoreboard players operation @s SOULS += #s.count weapons.calc
    execute if score @s SOULS matches (SOULS_MOST + 1).. at @e[tag=weapons.struck, sort=nearest, limit=1] run function weapons:node/hasta/soul_lantern/spill
    execute if score @s SOULS matches (SOULS_MOST + 1).. run scoreboard players set @s SOULS SOULS_MOST
    execute if score #s.count weapons.calc matches 1.. run function weapons:ability/hasta/reap/souls
    execute positioned ~ ~1 ~:
        vfx("slash", "shadow", kind="ground", size=5.4, ticks=1)
    # the scythe: around the hand of the player, from their right to their left
    vfx("scythe", "shadow", kind="model", size=2.0, centred=True, life=REAP_SWING, follow="turn", offset=(0.0, 1.1, 0.2), turn=(80.0, -6.0, 0.0), turn_to=(-80.0, -6.0, 0.0))
    execute at @e[tag=weapons.struck] run particle minecraft:soul ~ ~1 ~ 0.2 0.4 0.2 0.03 6
    playsound minecraft:entity.player.attack.sweep player @a ~ ~ ~ 0.9 0.6
    execute if score #s.count weapons.calc matches 1.. run playsound minecraft:particle.soul_escape player @a ~ ~ ~ 1 1
    execute at @e[tag=weapons.struck, sort=nearest, limit=1]:
        impact("cut", 1)

# as the player: an orb over them for each soul they hold
function weapons:ability/hasta/reap/souls:
    clear("weapons.soul")
    for soul in range(SOULS_MOST):
        HELD = soul + 1
        SOUL_OFFSET = (round(0.55 * (soul - (SOULS_MOST - 1) / 2), 3), 2.35, 0.0)
        execute if score @s SOULS matches (HELD)..:
            vfx("orb", "shadow", kind="board", size=0.4, ticks=3, forever=True, follow="owner", offset=SOUL_OFFSET, label="weapons.soul")

# the weapon put away: the souls go with it
hook("cancel", "weapons:ability/hasta/reap/lost")

function weapons:ability/hasta/reap/lost:
    scoreboard players set @s SOULS 0

# ------------------------------------------------------------------ Death Grip
ability("hasta", "death_grip")
GRIPPED = mark("gripped", end="weapons:ability/hasta/death_grip/freed")
GRIPPED_BY = f"{GRIPPED}.by"
CHAIN = kind("hasta/chain", tick="weapons:ability/hasta/death_grip/link", setup="weapons:ability/hasta/death_grip/forged")

function weapons:ability/hasta/death_grip/start:
    begin("hasta_grip")

function weapons:ability/hasta/death_grip/pull:
    look(GRIP_RANGE)
    execute unless entity @e[tag=weapons.aim] run return run function weapons:ability/hasta/death_grip/none
    tag @e[tag=weapons.aim] add weapons.target
    hit(GRIP_FACTOR)
    brand(GRIPPED, GRIP_TICKS, "weapons.aim")
    execute as @e[tag=weapons.aim, limit=1]:
        pull()
    execute as @e[tag=weapons.aim, limit=1] at @s:
        icon("mark_grip", "shadow", 0, "grip")
    # the chain: a length for each block of the range; the ones beyond the enemy go at once
    execute as @e[tag=weapons.aim, limit=1]:
        eid()
    scoreboard players operation #chained weapons.calc = @e[tag=weapons.aim, limit=1] weapons.eid
    for chain_link in range(1, GRIP_RANGE + 1):
        CHAIN_LINK = chain_link
        scoreboard players set #link weapons.calc CHAIN_LINK
        spawn(CHAIN, GRIP_CHAIN)
    execute at @e[tag=weapons.aim] positioned ~ ~1 ~:
        vfx("claw", "shadow", size=2.2)
    execute at @e[tag=weapons.aim, limit=1]:
        impact("dark", 1)
    function weapons:ability/look/done
    playsound minecraft:entity.evoker.prepare_summon player @a ~ ~ ~ 0.6 1.7

function weapons:ability/hasta/death_grip/none:
    function weapons:ability/look/done
    playsound minecraft:block.fire.extinguish player @s ~ ~ ~ 0.4 1.6
    function weapons:ability/refund

# as a gripped enemy about to take a hit: one of who gripped it is a critical hit, and the grip is spent
hook("mark_hit", "weapons:ability/hasta/death_grip/doom", GRIPPED)

function weapons:ability/hasta/death_grip/doom:
    execute unless score @s GRIPPED_BY = #p.owner weapons.calc run return 0
    make_crit()
    scoreboard players set @s GRIPPED 1

function weapons:ability/hasta/death_grip/freed:
    unicon("grip")

# as a new length of the chain: its place in it (weapons.t.a) and the enemy it holds
function weapons:ability/hasta/death_grip/forged:
    scoreboard players operation @s weapons.t.a = #link weapons.calc
    scoreboard players operation @s weapons.t.target = #chained weapons.calc
    dress("chain", "shadow", kind="model", size=1.0, centred=True, glide=True, forever=True)

# every tick: its place on the line from the chest of its owner to the chest of the enemy; the
# enemy gone, or nearer than its place, it is over
function weapons:ability/hasta/death_grip/link:
    seek()
    execute unless entity @e[tag=weapons.sought] run return run function weapons:ability/hasta/death_grip/broken
    for chain_place in range(1, GRIP_RANGE + 1):
        execute if score @s weapons.t.a matches (chain_place) at @a[tag=weapons.master, limit=1] positioned ~ ~1.1 ~ run function f"weapons:ability/hasta/death_grip/place/{chain_place}"
    tag @e[tag=weapons.sought] remove weapons.sought

function weapons:ability/hasta/death_grip/broken:
    finish()

# at the chest of its owner: when the enemy is beyond its place, the length is turned from
# there to the chest of the enemy (weapons:combat/chest), then put at its place on that line
for chain_step in range(1, GRIP_RANGE + 1):
    CHAIN_FROM = chain_step - 0.5
    function f"weapons:ability/hasta/death_grip/place/{chain_step}":
        execute unless entity @e[tag=weapons.sought, distance=(CHAIN_FROM)..] run return run function weapons:ability/hasta/death_grip/broken
        function weapons:combat/chest
        execute at @s run tp @s ^ ^ ^CHAIN_FROM

# ------------------------------------------------------------------ Soul Rend
ability("hasta", "soul_rend")
REND_LANDS = landing("weapons:ability/hasta/soul_rend/lands")

function weapons:ability/hasta/soul_rend/start:
    begin("hasta_rend")

function weapons:ability/hasta/soul_rend/loose:
    look(REND_RANGE)
    function weapons:combat/payload
    scoreboard players set #s.factor weapons.calc REND_SOUL
    scoreboard players operation #s.factor weapons.calc *= @s SOULS
    scoreboard players add #s.factor weapons.calc REND_FACTOR
    function weapons:move/scale
    scoreboard players set @s SOULS 0
    clear("weapons.soul")
    execute as @e[tag=weapons.aim, limit=1] run function weapons:ability/hasta/soul_rend/lock
    function weapons:ability/look/done
    scoreboard players set #p.speed weapons.calc 2
    scoreboard players set #p.life weapons.calc REND_LIFE
    scoreboard players set #p.event weapons.calc REND_LANDS
    shot(0, 0, "soul_skull", "shadow", kind="model", size=1.3, centred=True, ticks=3, glide=True, forever=True, dust="shadow")
    playsound minecraft:entity.vex.charge player @a ~ ~ ~ 0.9 0.7

# as the enemy the skull seeks
function weapons:ability/hasta/soul_rend/lock:
    eid()
    scoreboard players operation #p.home weapons.calc = @s weapons.eid

# as the skull where it stopped: a third of the damage it dealt heals who sent it
function weapons:ability/hasta/soul_rend/lands:
    vfx("burst", "shadow", size=2.4)
    playsound minecraft:entity.wither.hurt player @a ~ ~ ~ 0.3 1.8
    execute unless score #landed weapons.calc matches 1 run return 0
    impact("dark", 2)
    scoreboard players operation #heal weapons.calc = #dealt weapons.calc
    scoreboard players set #t weapons.calc 3
    scoreboard players operation #heal weapons.calc /= #t weapons.calc
    execute as @a[tag=weapons.owner, limit=1] at @s:
        function weapons:ability/efficiency/own/heal
        function weapons:health/mend
        execute positioned ~ ~1 ~:
            vfx("heal", "shadow", size=1.4)

# ------------------------------------------------------------------ Riptide
ability("hasta", "riptide")
TIDE_CUT = counter("tide_cut")  # on an enemy: the weapons.pid of the player whose riptide cut it

function weapons:ability/hasta/riptide/start:
    begin("hasta_rip")

function weapons:ability/hasta/riptide/go:
    scoreboard players set #launch weapons.calc FLY_NEAR
    execute if predicate weapons:wet run scoreboard players set #launch weapons.calc FLY_FAR
    function weapons:ability/launch
    scoreboard players operation #me weapons.calc = @s weapons.pid
    execute as @e[distance=..48, type=!#weapons:not_target, type=!player] if score @s TIDE_CUT = #me weapons.calc run scoreboard players set @s TIDE_CUT 0
    vfx("whirlpool", "water", kind="wall", size=2.6, ticks=1, life=10, follow="turn", offset=(0.0, 1.0, 0.8))
    playsound minecraft:item.trident.riptide_3 player @a ~ ~ ~ 0.9 1
    impact("wave", 1)

# every tick of the flight: the enemies near that this riptide has not cut yet
function weapons:ability/hasta/riptide/cut:
    scoreboard players operation #me weapons.calc = @s weapons.pid
    execute as @e[distance=..(TIDE_REACH), type=!#weapons:not_target, type=!player, tag=!weapons.thing] unless score @s TIDE_CUT = #me weapons.calc run tag @s add weapons.target
    sight()
    particle minecraft:splash ~ ~1 ~ 0.4 0.4 0.4 0 6
    execute unless entity @e[tag=weapons.target] run return 0
    scoreboard players operation @e[tag=weapons.target] TIDE_CUT = #me weapons.calc
    hit(TIDE_FACTOR)
    execute at @e[tag=weapons.struck] positioned ~ ~1 ~:
        vfx("cross", "water", size=1.6)
    playsound minecraft:item.trident.hit player @a ~ ~ ~ 0.6 1.2

function weapons:ability/hasta/riptide/done:
    execute positioned ~ ~0.08 ~:
        vfx("ring", "water", kind="ground", size=4.0, ticks=1)

# ------------------------------------------------------------------ Whirlpool
ability("hasta", "whirlpool")
POOL = kind("hasta/pool", tick="weapons:ability/hasta/whirlpool/tick", setup="weapons:ability/hasta/whirlpool/setup", lasting=True)
POOL_EYE = kind("hasta/pool_eye", setup="weapons:ability/hasta/whirlpool/eye", lasting=True)

function weapons:ability/hasta/whirlpool/start:
    begin("hasta_pool")

function weapons:ability/hasta/whirlpool/open:
    look(POOL_RANGE)
    function weapons:ability/look/ground
    execute at @e[type=minecraft:marker, tag=weapons.point, limit=1]:
        spawn(POOL, POOL_TICKS)
    execute at @e[type=minecraft:marker, tag=weapons.point, limit=1]:
        spawn(POOL_EYE, POOL_TICKS)
    execute at @e[type=minecraft:marker, tag=weapons.point, limit=1]:
        impact("wave", 1)
    function weapons:ability/look/done
    playsound minecraft:ambient.underwater.enter player @a ~ ~ ~ 1 0.7

# one picture of the swirl, turned a little every tick (the game smooths each turn): pictures
# changed meanwhile would make it jump
function weapons:ability/hasta/whirlpool/setup:
    settle()
    dress("whirlpool", "water", kind="ground", size=5.0, frames=(0,), hold=True, forever=True, spin=-10, offset=(0.0, 0.06, 0.0))

# its eye: a smaller swirl over the first, twice as fast
function weapons:ability/hasta/whirlpool/eye:
    settle()
    dress("whirlpool", "water", kind="ground", size=2.4, frames=(2,), hold=True, forever=True, spin=-20, offset=(0.0, 0.12, 0.0))

# every other tick the enemies in it are dragged to its centre; every second they take the hit
function weapons:ability/hasta/whirlpool/tick:
    particle minecraft:splash ~ ~0.3 ~ 1.4 0.1 1.4 0 4
    scoreboard players operation #t weapons.calc = @s weapons.t.age
    scoreboard players set #n weapons.calc 2
    scoreboard players operation #t weapons.calc %= #n weapons.calc
    efficiency("weapons.master")
    execute if score #t weapons.calc matches 0 run function weapons:ability/hasta/whirlpool/drag
    scoreboard players operation #t weapons.calc = @s weapons.t.age
    scoreboard players set #n weapons.calc 20
    scoreboard players operation #t weapons.calc %= #n weapons.calc
    execute unless score #t weapons.calc matches 0 run return 0
    around(POOL_REACH)
    thing_hit(POOL_FACTOR, away=False)
    execute at @e[tag=weapons.struck] positioned ~ ~1 ~:
        vfx("spark", "water", size=1.2)
    playsound minecraft:entity.player.splash player @a ~ ~ ~ 0.5 0.8

# the enemies in it that it sees (a block in the way shields them) are dragged to its centre
function weapons:ability/hasta/whirlpool/drag:
    tag @e[distance=0.4..(POOL_REACH * REACH_MOST), type=!#weapons:not_target, type=!player, tag=!weapons.thing, tag=!weapons.companion] add weapons.in_reach
    ranged(POOL_REACH, "weapons.dragged")
    execute as @e[tag=weapons.dragged]:
        pull(POOL_PULL, 0.0, efficient=True)
    tag @e[tag=weapons.dragged] remove weapons.dragged

# ------------------------------------------------------------------ Storm Lance
ability("hasta", "storm_lance")
LANCE_LANDS = landing("weapons:ability/hasta/storm_lance/lands")

function weapons:ability/hasta/storm_lance/start:
    begin("hasta_lance")

function weapons:ability/hasta/storm_lance/throw:
    function weapons:combat/payload
    scoreboard players set #s.factor weapons.calc LANCE_FACTOR
    function weapons:move/scale
    scoreboard players set #p.life weapons.calc LANCE_LIFE
    scoreboard players set #p.event weapons.calc LANCE_LANDS
    shot(0, 0, "lightning", "water", kind="model", size=1.0, centred=True, ticks=1, glide=True, forever=True, dust="water")
    playsound minecraft:item.trident.thunder player @a ~ ~ ~ 0.5 1.7

# as the bolt where it hit an enemy: the lightning jumps on from it
function weapons:ability/hasta/storm_lance/lands:
    vfx("burst", "water", size=2.2)
    execute unless score #landed weapons.calc matches 1 run return 0
    impact("thunder", 1)
    tag @e[tag=weapons.target] add weapons.shocked
    scoreboard players set #jumps weapons.calc LANCE_JUMPS
    execute at @e[tag=weapons.target, sort=nearest, limit=1] run function weapons:ability/hasta/storm_lance/jump
    tag @e[tag=weapons.shocked] remove weapons.shocked

# at the enemy the lightning is on: to the nearest one within LANCE_REACH it has not touched,
# for LANCE_KEPT of the hit before
function weapons:ability/hasta/storm_lance/jump:
    execute if score #jumps weapons.calc matches ..0 run return 0
    scoreboard players remove #jumps weapons.calc 1
    nearest(LANCE_REACH, "weapons.arc_end", "weapons.shocked")
    execute unless entity @e[tag=weapons.arc_end] run return 0
    scoreboard players set #s.factor weapons.calc LANCE_KEPT
    function weapons:move/scale
    arc("water")
    execute rotated ~ 0 as @e[tag=weapons.arc_end, limit=1] positioned as @s run function weapons:combat/hit
    execute at @e[tag=weapons.arc_end, limit=1] positioned ~ ~1 ~:
        vfx("spark", "water", size=1.5)
    tag @e[tag=weapons.arc_end] add weapons.shocked
    tag @e[tag=weapons.arc_end] add weapons.lance_on
    tag @e[tag=weapons.arc_end] remove weapons.arc_end
    execute at @e[tag=weapons.lance_on, limit=1] run function weapons:ability/hasta/storm_lance/hop

function weapons:ability/hasta/storm_lance/hop:
    tag @e[tag=weapons.lance_on] remove weapons.lance_on
    function weapons:ability/hasta/storm_lance/jump

# ================================================================== ultimates
# Cast with the node they need to be the ultimate in use and a full super (module
# weapons:abilities ultimate). What each does (as the player, at their position):
#   Skewer             a spear thrown straight ahead (30 blocks): 300% to every enemy it goes
#                      through; when it stops in a wall, the last enemy it went through is
#                      nailed there for 4 s
#   Army of the Dead   up to 6 of the enemies the player's hits killed in the last 10 s, within
#                      12 blocks, rise as shades for 12 s (the model shade). Each flies to an
#                      enemy within 16 blocks, one no other shade of the player is on when
#                      there is one, and takes its own place in a ring around it, which turns;
#                      there it claws it for 30% every second, drawing back before each claw,
#                      the shades of a ring one after the other. No one killed: nothing
#                      happens, the cooldown and the super stay
#   Tidal Wave         a sheet of sea spreads 20 blocks ahead, 9 wide (the model sea), and a
#                      wave rolls over it to its end in 1 s (the model wave): 250% once to
#                      every enemy it reaches, and it carries them along to its end
from weapons:abilities import cap, ultimate

# ------------------------------------------------------------------ Skewer
ultimate("hasta", "skewer")
SKEWER_FACTOR = 3000
SKEWER_BLOCKS = 30
SKEWER_LIFE = 15  # ticks: SKEWER_BLOCKS at the usual speed of a projectile (2 blocks a tick)
SKEWER_NAIL = 80
SPEAR_SIZE = 2.0  # times its own size the spear of light is shown: 5 blocks long
SPEAR_IN_WALL = 1.9  # blocks behind the point where it stopped the middle of the spear in the wall is: its head is in the wall
SKEWER_LANDS = landing("weapons:ability/hasta/skewer/lands")
SKEWERED = counter("skewered")  # on an enemy: the weapons.pid of the player whose spear went through it
SKEWER_SEQ = counter("skewer_seq")  # on an enemy: when that spear went through it (the latest is the largest)
NAIL = kind("hasta/nail", tick="weapons:ability/hasta/skewer/hold", setup="weapons:ability/hasta/skewer/nailed")

function weapons:ability/hasta/skewer/start:
    begin("hasta_skewer")

function weapons:ability/hasta/skewer/hurl:
    scoreboard players operation #me weapons.calc = @s weapons.pid
    execute as @e[distance=..64, type=!#weapons:not_target, type=!player] if score @s SKEWERED = #me weapons.calc run scoreboard players set @s SKEWERED 0
    function weapons:combat/payload
    scoreboard players set #s.factor weapons.calc SKEWER_FACTOR
    function weapons:move/scale
    scoreboard players set #p.life weapons.calc SKEWER_LIFE
    scoreboard players set #p.pierce weapons.calc 1
    scoreboard players set #p.event weapons.calc SKEWER_LANDS
    # a spear of light (the model spear) that leaves a streak of light where it flies
    shot(0, 0, "spear", "nature", homing=False, kind="model", size=SPEAR_SIZE, centred=True, ticks=2, glide=True, forever=True, dust="nature", wake=wake("thrust", "nature", kind="beam", size=1.2, length=2.4, ticks=1))
    execute anchored eyes positioned ^ ^ ^1.5:
        vfx("burst", "nature", size=2.6)
        vfx("ring", "nature", kind="wall", size=3.2, ticks=1, level=False)
    playsound minecraft:item.trident.throw player @a ~ ~ ~ 1 0.7
    impact("shot", 3)

# as the spear where it went through enemies (#landed 1) or stopped (2 in a wall, 3 at the end
# of its flight), its owner tagged weapons.owner
function weapons:ability/hasta/skewer/lands:
    execute if score #landed weapons.calc matches 1 run return run function weapons:ability/hasta/skewer/through
    execute if score #landed weapons.calc matches 2 run function weapons:ability/hasta/skewer/wall

function weapons:ability/hasta/skewer/through:
    scoreboard players add #skewer_seq weapons.calc 1
    scoreboard players operation @e[tag=weapons.target] SKEWERED = #p.owner weapons.calc
    scoreboard players operation @e[tag=weapons.target] SKEWER_SEQ = #skewer_seq weapons.calc
    execute at @e[tag=weapons.target] positioned ~ ~1 ~:
        vfx("spark", "nature", size=1.6)
    vfx("ring", "nature", kind="wall", size=2.4, ticks=1, level=False)
    execute at @e[tag=weapons.target, sort=nearest, limit=1]:
        impact("thrust", 1, shake=0)

# in a wall: the last enemy it went through is nailed where the spear stopped
function weapons:ability/hasta/skewer/wall:
    vfx("burst", "nature", size=2.6)
    playsound minecraft:item.trident.hit_ground player @a ~ ~ ~ 1 0.6
    impact("thrust", 2)
    scoreboard players set #latest weapons.calc -1
    execute as @e[distance=..(SKEWER_BLOCKS * REACH_MOST), type=!#weapons:not_target, type=!player] if score @s SKEWERED = #p.owner weapons.calc run scoreboard players operation #latest weapons.calc > @s SKEWER_SEQ
    execute as @e[distance=..(SKEWER_BLOCKS * REACH_MOST), type=!#weapons:not_target, type=!player] if score @s SKEWERED = #p.owner weapons.calc if score @s SKEWER_SEQ = #latest weapons.calc run tag @s add weapons.nailing
    execute unless entity @e[tag=weapons.nailing] run return 0
    execute as @e[tag=weapons.nailing, limit=1] run function weapons:ability/hasta/skewer/prey
    execute as @a[tag=weapons.owner, limit=1] run function weapons:ability/hasta/skewer/nail
    tag @e[tag=weapons.nailing] remove weapons.nailing

function weapons:ability/hasta/skewer/prey:
    eid()
    scoreboard players operation #prey weapons.calc = @s weapons.eid

# as the owner, where the spear stopped, its rotation: the nail
function weapons:ability/hasta/skewer/nail:
    spawn(NAIL, SKEWER_NAIL)

# as the nail: it remembers its enemy, and shows the spear in the wall
function weapons:ability/hasta/skewer/nailed:
    scoreboard players operation @s weapons.t.target = #prey weapons.calc
    dress("spear", "nature", kind="model", size=SPEAR_SIZE, centred=True, frames=(0,), hold=True, forever=True, level=False, offset=(0.0, 0.0, -SPEAR_IN_WALL))

# every tick: the enemy stays where the spear holds it
function weapons:ability/hasta/skewer/hold:
    seek()
    execute as @e[tag=weapons.sought] run tp @s ~ ~-1 ~
    tag @e[tag=weapons.sought] remove weapons.sought

# ------------------------------------------------------------------ Army of the Dead
ultimate("hasta", "army_of_the_dead")
GRAVE_TICKS = 200  # how long an enemy that was killed can still rise
ARMY_REACH = 12
ARMY_MOST = 6
SHADE_TICKS = 240
SHADE_SEEK = 16
SHADE_SPEED = 0.45
SHADE_EVERY = 20
SHADE_FACTOR = 300
SHADE_SIZE = 1.3  # times its own size a shade is shown: about 1.8 blocks tall
SHADE_SLOTS = 6  # places around an enemy
SHADE_NEAR = 3.5  # blocks from its enemy at which a shade takes its place around it
SHADE_RING = 1.7  # blocks from its enemy that place is
SHADE_STRIKE = 0.9  # and how near its claw takes it
SHADE_HOVER = 0.3  # blocks over the feet of its enemy it floats
SHADE_ORBIT = 3  # degrees a tick the ring turns
SHADE_STAGGER = 3  # ticks between the claws of two shades next to each other in a ring (the last place claws before the round of the first is over)
SHADE_WIND = 5  # ticks before its claw a shade draws back
SHADE_LUNGE = 4  # ticks its claw is seen
SHADE_GLIDE = 4  # ticks the game takes to bring a shade where it was put: it glides
SHADE = kind("hasta/shade", tick="weapons:ability/hasta/army_of_the_dead/haunt", setup="weapons:ability/hasta/army_of_the_dead/shade", lasting=True)

# as an enemy a hit of the pack killed: a grave (a marker that remembers when, weapons.t.age;
# graves are not things: nobody owns them)
hook("slain", "weapons:ability/hasta/army_of_the_dead/fallen")

function weapons:ability/hasta/army_of_the_dead/fallen:
    execute summon minecraft:marker run function weapons:ability/hasta/army_of_the_dead/grave

function weapons:ability/hasta/army_of_the_dead/grave:
    tag @s add weapons.grave
    execute store result score @s weapons.t.age run time query gametime

# every tick: the graves too old to rise go
hook("each_tick", "weapons:ability/hasta/army_of_the_dead/graves")

function weapons:ability/hasta/army_of_the_dead/graves:
    execute unless entity @e[type=minecraft:marker, tag=weapons.grave, limit=1] run return 0
    execute store result score #now weapons.calc run time query gametime
    execute as @e[type=minecraft:marker, tag=weapons.grave] run function weapons:ability/hasta/army_of_the_dead/old

function weapons:ability/hasta/army_of_the_dead/old:
    scoreboard players operation #age weapons.calc = #now weapons.calc
    scoreboard players operation #age weapons.calc -= @s weapons.t.age
    execute if score #age weapons.calc matches (GRAVE_TICKS + 1).. run kill @s

function weapons:ability/hasta/army_of_the_dead/start:
    begin("hasta_army")

function weapons:ability/hasta/army_of_the_dead/raise:
    tag @e[type=minecraft:marker, tag=weapons.grave, distance=..(ARMY_REACH), sort=nearest, limit=(ARMY_MOST)] add weapons.rising
    execute unless entity @e[tag=weapons.rising] run return run function weapons:ability/hasta/army_of_the_dead/none
    execute at @e[tag=weapons.rising] run function weapons:ability/hasta/army_of_the_dead/rise
    kill @e[tag=weapons.rising]
    playsound minecraft:entity.zombie_villager.converted player @a ~ ~ ~ 0.8 0.6
    execute positioned ~ ~0.08 ~:
        vfx("ring", "shadow", kind="ground", size=10.0, ticks=1)
    impact("dark", 3)

function weapons:ability/hasta/army_of_the_dead/none:
    playsound minecraft:block.fire.extinguish player @s ~ ~ ~ 0.4 1.6
    function weapons:ability/refund

# as the player, at a grave: a shade rises from it (6 of theirs at most)
function weapons:ability/hasta/army_of_the_dead/rise:
    cap("weapons.shade", ARMY_MOST)
    scoreboard players add #shade_slot weapons.calc 1
    execute positioned ~ ~0.3 ~:
        spawn(SHADE, SHADE_TICKS)
    vfx("puff", "shadow", size=1.6)
    particle minecraft:soul ~ ~0.5 ~ 0.3 0.4 0.3 0.04 8

# as the new shade: its place in a ring (weapons.t.a: the next one after the shade that rose
# before it)
function weapons:ability/hasta/army_of_the_dead/shade:
    tag @s add weapons.shade
    scoreboard players operation @s weapons.t.a = #shade_slot weapons.calc
    scoreboard players set #n weapons.calc SHADE_SLOTS
    scoreboard players operation @s weapons.t.a %= #n weapons.calc
    dress("shade", "shadow", kind="model", size=SHADE_SIZE, frames=(0,), hold=True, glide=True, forever=True)
    data merge entity @s {teleport_duration: SHADE_GLIDE}

# every tick: far from its enemy (one found when it has none) it flies to it; near, it takes
# its place around it (tag weapons.haunting) and claws it every SHADE_EVERY ticks
function weapons:ability/hasta/army_of_the_dead/haunt:
    execute if score @s weapons.t.age >= @s weapons.t.life run function weapons:node/hasta/unhallowed_ground/fade
    particle minecraft:soul_fire_flame ~ ~0.9 ~ 0.15 0.3 0.15 0.01 1
    function weapons:ability/hasta/army_of_the_dead/hover
    seek(SHADE_SEEK)
    execute unless entity @e[tag=weapons.sought] run function weapons:ability/hasta/army_of_the_dead/hunt
    execute unless entity @e[tag=weapons.sought] run return 0
    execute if entity @s[tag=!weapons.haunting] if entity @e[tag=weapons.sought, distance=..(SHADE_NEAR)] run function weapons:ability/hasta/army_of_the_dead/arrive
    execute if entity @s[tag=!weapons.haunting] facing entity @e[tag=weapons.sought, limit=1] eyes run tp @s ^ ^ ^SHADE_SPEED ~ ~
    execute if entity @s[tag=weapons.haunting] run function weapons:ability/hasta/army_of_the_dead/circle
    tag @e[tag=weapons.sought] remove weapons.sought

# while it neither draws back nor claws: its two pictures in turn
function weapons:ability/hasta/army_of_the_dead/hover:
    execute if entity @s[tag=weapons.wound] run return 0
    execute if entity @s[tag=weapons.lunging] run return 0
    scoreboard players operation #t weapons.calc = @s weapons.t.age
    scoreboard players set #n weapons.calc 12
    scoreboard players operation #t weapons.calc %= #n weapons.calc
    execute if score #t weapons.calc matches 0:
        frame(0)
    execute if score #t weapons.calc matches 6:
        frame(1)

# a shade without an enemy: the nearest one no other shade of its owner is on; when they are
# all taken, the nearest
function weapons:ability/hasta/army_of_the_dead/hunt:
    tag @s remove weapons.haunting
    tag @s remove weapons.wound
    tag @s remove weapons.lunging
    scoreboard players operation #owner weapons.calc = @s weapons.t.owner
    tag @s add weapons.hunting
    execute as @e[type=minecraft:item_display, tag=weapons.shade, tag=!weapons.hunting] if score @s weapons.t.owner = #owner weapons.calc if score @s weapons.t.target matches 1.. run function weapons:ability/hasta/army_of_the_dead/taken
    tag @s remove weapons.hunting
    nearest(SHADE_SEEK, "weapons.sought", "weapons.haunted")
    execute unless entity @e[tag=weapons.sought]:
        nearest(SHADE_SEEK, "weapons.sought")
    tag @e[tag=weapons.haunted] remove weapons.haunted
    execute as @e[tag=weapons.sought]:
        eid()
    scoreboard players operation @s weapons.t.target = @e[tag=weapons.sought, limit=1] weapons.eid

# as another shade of the same owner, at the shade that hunts: the enemy it is on is taken
function weapons:ability/hasta/army_of_the_dead/taken:
    scoreboard players operation #taken weapons.calc = @s weapons.t.target
    execute as @e[distance=..(SHADE_SEEK), type=!#weapons:not_target, type=!player] if score @s weapons.eid = #taken weapons.calc run tag @s add weapons.haunted

# near its enemy: upright, in the ring from now on
function weapons:ability/hasta/army_of_the_dead/arrive:
    tag @s add weapons.haunting
    execute at @s run tp @s ~ ~ ~ ~ 0

# in the ring of its enemy. Its place is its share of a full turn, which turns with the time;
# it looks at the enemy from there. Its beat: the tick of its round of SHADE_EVERY ticks,
# SHADE_STAGGER ticks after the place before it, so the shades of a ring claw in turn: it
# draws back SHADE_WIND ticks before the end of the round, claws at its end (a shade that just
# came waits for the next round) and stays thrown at the enemy for SHADE_LUNGE ticks
function weapons:ability/hasta/army_of_the_dead/circle:
    scoreboard players operation #angle weapons.calc = @s weapons.t.age
    scoreboard players set #n weapons.calc SHADE_ORBIT
    scoreboard players operation #angle weapons.calc *= #n weapons.calc
    scoreboard players operation #place weapons.calc = @s weapons.t.a
    scoreboard players set #n weapons.calc (360 // SHADE_SLOTS)
    scoreboard players operation #place weapons.calc *= #n weapons.calc
    scoreboard players operation #angle weapons.calc += #place weapons.calc
    scoreboard players set #n weapons.calc 360
    scoreboard players operation #angle weapons.calc %= #n weapons.calc
    execute store result entity @s Rotation[0] float 1 run scoreboard players get #angle weapons.calc
    scoreboard players operation #beat weapons.calc = @s weapons.t.age
    scoreboard players add #beat weapons.calc SHADE_EVERY
    scoreboard players operation #lag weapons.calc = @s weapons.t.a
    scoreboard players set #n weapons.calc SHADE_STAGGER
    scoreboard players operation #lag weapons.calc *= #n weapons.calc
    scoreboard players operation #beat weapons.calc -= #lag weapons.calc
    scoreboard players set #n weapons.calc SHADE_EVERY
    scoreboard players operation #beat weapons.calc %= #n weapons.calc
    execute if score #beat weapons.calc matches (SHADE_EVERY - SHADE_WIND) run function weapons:ability/hasta/army_of_the_dead/draw_back
    execute if score #beat weapons.calc matches (SHADE_LUNGE) if entity @s[tag=weapons.lunging] run function weapons:ability/hasta/army_of_the_dead/back
    execute if score #beat weapons.calc matches 0 if entity @s[tag=weapons.wound] run function weapons:ability/hasta/army_of_the_dead/claw
    execute if entity @s[tag=weapons.lunging] at @e[tag=weapons.sought, limit=1] rotated as @s rotated ~ 0 positioned ^ ^SHADE_HOVER ^-SHADE_STRIKE run tp @s ~ ~ ~
    execute if entity @s[tag=!weapons.lunging] at @e[tag=weapons.sought, limit=1] rotated as @s rotated ~ 0 positioned ^ ^SHADE_HOVER ^-SHADE_RING run tp @s ~ ~ ~

function weapons:ability/hasta/army_of_the_dead/draw_back:
    tag @s add weapons.wound
    frame(2)

function weapons:ability/hasta/army_of_the_dead/back:
    tag @s remove weapons.lunging
    frame(0)

function weapons:ability/hasta/army_of_the_dead/claw:
    tag @s remove weapons.wound
    tag @s add weapons.lunging
    frame(3)
    tag @e[tag=weapons.sought] add weapons.target
    thing_hit(SHADE_FACTOR, away=False)
    execute at @e[tag=weapons.sought] positioned ~ ~1 ~:
        vfx("claw", "shadow", size=1.2)
    playsound minecraft:entity.vex.charge player @a ~ ~ ~ 0.4 0.8

# ------------------------------------------------------------------ Tidal Wave
ultimate("hasta", "tidal_wave")
WAVE_TICKS = 20
WAVE_SPEED = 1.0  # blocks a tick
WAVE_HALF = 4  # blocks on each side of the middle
WAVE_REACH = 1.6  # around each of its points
WAVE_FACTOR = 2500
WAVE_SEA = 34  # ticks the sheet of sea is seen: it sinks into the ground meanwhile
WAVE_HIT = counter("wave_hit")  # on an enemy: the weapons.pid of the player whose wave hit it
WAVE = kind("hasta/wave", tick="weapons:ability/hasta/tidal_wave/flow", setup="weapons:ability/hasta/tidal_wave/rise")

function weapons:ability/hasta/tidal_wave/start:
    begin("hasta_tide")

function weapons:ability/hasta/tidal_wave/roll:
    scoreboard players operation #me weapons.calc = @s weapons.pid
    execute as @e[distance=..48, type=!#weapons:not_target, type=!player] if score @s WAVE_HIT = #me weapons.calc run scoreboard players set @s WAVE_HIT 0
    execute rotated ~ 0 positioned ^ ^ ^1:
        spawn(WAVE, WAVE_TICKS)
    # the sea the wave rolls over: two sheets end to end, each 9 blocks wide and 10 long,
    # flowing ahead, going down into the ground as the wave passes
    for sea_ahead in (5, 15):
        SEA_AHEAD = sea_ahead
        execute rotated ~ 0 positioned ^ ^ ^SEA_AHEAD:
            vfx("sea", "water", kind="model", size=3.0, stretch=(1.0, 0.5, 1.1111), ticks=3, life=WAVE_SEA, offset=(0.0, 0.1, 0.0), drift=(0.0, -0.32, 0.0))
    playsound minecraft:entity.player.splash.high_speed player @a ~ ~ ~ 1 0.6
    playsound minecraft:ambient.underwater.enter player @a ~ ~ ~ 1 0.8
    impact("wave", 3, trench=12)

# as the new wave: 9 blocks wide, 2.5 tall; it rises, then curls and breaks in turn as it rolls
function weapons:ability/hasta/tidal_wave/rise:
    tag @s add weapons.wave
    dress("wave", "water", kind="model", size=2.0, stretch=(1.5, 1.0, 1.1), frames=(0, 1, 2, 1, 2, 1, 2, 1, 2, 2), ticks=2, glide=True, forever=True)

# every tick: forward on the ground (up a step, down a drop, as far as weapons:terrain allows;
# stopped by a higher wall or a deeper drop: #wave.stopped 1); the enemies it reaches for the
# first time, and sees, take the hit, and every enemy it reached rolls along with it
WAVE_STEP = crawl(WAVE_SPEED)
function weapons:ability/hasta/tidal_wave/flow:
    scoreboard players set #wave.stopped weapons.calc 0
    execute at @s unless function WAVE_STEP run scoreboard players set #wave.stopped weapons.calc 1
    execute at @s run particle minecraft:splash ~ ~1 ~ 3 0.6 0.4 0 30 force
    execute at @s run particle minecraft:bubble_pop ~ ~0.5 ~ 3 0.3 0.4 0.05 8 force
    scoreboard players operation #owner weapons.calc = @s weapons.t.owner
    for wave_side in range(-WAVE_HALF, WAVE_HALF + 1, 2):
        WAVE_SIDE = wave_side
        execute at @s positioned ^WAVE_SIDE ^ ^ as @e[distance=..(WAVE_REACH), type=!#weapons:not_target, type=!player, tag=!weapons.thing] unless score @s WAVE_HIT = #owner weapons.calc run tag @s add weapons.target
    execute at @s:
        sight()
    execute if entity @e[tag=weapons.target] at @s run function weapons:ability/hasta/tidal_wave/crash
    execute at @s as @e[distance=..(WAVE_HALF + 3), type=!#weapons:not_target, type=!player, tag=!weapons.thing] if score @s WAVE_HIT = #owner weapons.calc run function weapons:ability/hasta/tidal_wave/carry

function weapons:ability/hasta/tidal_wave/crash:
    scoreboard players operation @e[tag=weapons.target] WAVE_HIT = #owner weapons.calc
    thing_hit(WAVE_FACTOR, away=False)
    execute at @e[tag=weapons.struck] positioned ~ ~1 ~:
        vfx("burst", "water", size=1.6)

# as an enemy the wave reached, the wave's rotation: along with it, on the ground as the wave goes
function weapons:ability/hasta/tidal_wave/carry:
    execute at @s rotated as @e[tag=weapons.wave, distance=..(WAVE_HALF + 3), sort=nearest, limit=1] run function WAVE_STEP

# ================================================================== sub effects, keystones, passives
# What the other nodes of the tree do (landryl/nodes.py): a module for each style
from weapons:nodes/hasta_lancer import make_lancer
from weapons:nodes/hasta_reaper import make_reaper
from weapons:nodes/hasta_tidecaller import make_tidecaller

make_lancer()
make_reaper()
make_tidecaller()

panel("hasta")
