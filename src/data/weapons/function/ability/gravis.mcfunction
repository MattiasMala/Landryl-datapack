# Gravis abilities (definitions/tree_gravis.bolt, docs/spells). This function is the test panel
# of the category: its abilities, each cast by a click.
# What each ability does (as the player, at their position; moves and their ticks: landryl/moves.py):
#   Leap Slam         a leap to the point looked at, LEAP_RANGE blocks at most (the enemy looked
#                     at, or where the view meets a block, or 8 blocks ahead: the nearest whole
#                     block from 2 to 8); where the player lands, 150% within 3 blocks
#   Bloodthirst       200% to every enemy in the swing; heals 15% of the damage dealt, 30%
#                     while the player is below half health
#   Intimidating Cry  the enemies within 8 blocks are thrown back; the next 2 swings that hit
#                     deal double damage
#   Bull Rush         a charge of 8 blocks (flat ground): the enemies in the way take 130%, once, and
#                     are carried in front of the player to its end
#   Brace             held, 3 s at most: the hits from the front do nothing and are added up;
#                     let go, a swing for 100% plus the damage blocked
#   Challenge         the enemies within 10 blocks turn on the player; for 6 s the player takes
#                     5% less damage for each of them still alive, 40% at most
#   Fissure           140% along a line of 10 blocks on the ground; the enemies are thrown up
#   Ancestral Totem   a totem for 12 s, in front of the player: every 2 s, 80% within 4 blocks
#   Thunderclap       180% within 6 blocks; from each enemy hit the lightning jumps once, to
#                     the nearest enemy within 4 blocks that it has not touched, for 180%
# The boosts and shields (the Cry's double damage, Challenge, Berserk's 40% more, Unbreakable)
# grow with the Spell Efficiency of who casts (module weapons:abilities boost). The numbers the
# texts do not give are choices to tune.
from weapons:abilities import ability, advance, arc, around, begin, boost, brand, channel, clear, counter, hit, hold, hook, icon, kind, launch, mark, nearest, panel, shove
from weapons:abilities import REACH_MOST, efficiency, look, ranged, spawn, thing_hit, timer
from weapons:vfx import cracks, dress, model, vfx
from weapons:impact import impact
from weapons:terrain import crawl, sight
from landryl.abilities import impulse_number
from landryl.terrain import SETTLE_DEPTH

LEAP_FACTOR = 1500
LEAP_REACH = 3
LEAP_RANGE = 8
LEAP_MIN = 3  # ticks before the landing is looked for
LEAP_LIMIT = 30  # a leap that never lands ends by itself
LEAP_NEAREST = impulse_number("leap_2@")
BLOODTHIRST_FACTOR = 2000
BLOODTHIRST_HEAL = 150  # thousandths of the damage dealt
BLOODTHIRST_LOW = 300  # below half health
CRY_REACH = 8
CRY_SWINGS = 2
CRY_SPEED = 1.1  # blocks a tick the enemies are thrown back at
CRY_LIFT = 0.45
RUSH_FACTOR = 1300
RUSH_REACH = 1.6  # blocks around the point RUSH_POINT ahead of the player
RUSH_POINT = 1.2
RUSH_AHEAD = 1.8  # where the enemies carried are held
BRACE_FACTOR = 1000
BRACE_LIMIT = 60
CHALLENGE_REACH = 10
CHALLENGE_TICKS = 120
CHALLENGE_EACH = 50  # thousandths less damage for each enemy
CHALLENGE_MOST = 8  # enemies that count: 40%
FISSURE_FACTOR = 1400
FISSURE_LIFT = 0.8
FISSURE_LENGTH = 10
FISSURE_WIDE = 15  # its length when the slams of an Earthshaker are half larger (Tectonic Shift)
FISSURE_SLAM = 5  # blocks along it where the slam of an Earthshaker lands
TOTEM_TICKS = 240
TOTEM_EVERY = 40
TOTEM_FACTOR = 800
TOTEM_REACH = 4
TOTEM_AHEAD = 1.5
CLAP_FACTOR = 1800
CLAP_REACH = 6
CLAP_JUMP = 4

# ------------------------------------------------------------------ Leap Slam
ability("gravis", "leap_slam")
LEAP = counter("leap")  # ticks of the leap in progress

function weapons:ability/gravis/leap_slam/start:
    begin("gravis_leap")

function weapons:ability/gravis/leap_slam/go:
    look(LEAP_RANGE)
    scoreboard players set #launch weapons.calc LEAP_NEAREST
    for leap_blocks in range(3, LEAP_RANGE + 1):
        LEAP_BLOCKS = leap_blocks
        LEAP_PRESET = impulse_number(f"leap_{leap_blocks}@")
        execute if entity @e[type=minecraft:marker, tag=weapons.point, distance=(LEAP_BLOCKS - 0.5)..] run scoreboard players set #launch weapons.calc LEAP_PRESET
    function weapons:ability/look/done
    function weapons:ability/launch/band
    function weapons:ability/launch
    scoreboard players set @s LEAP 0
    execute positioned ~ ~0.08 ~:
        vfx("ring", "blood", kind="ground", size=3.0, ticks=1)
    playsound minecraft:entity.goat.long_jump player @a ~ ~ ~ 0.9 0.7
    impact("slam", 1)

# every tick of the leap: no attack starts; back on the ground (or in water) after its first
# ticks, or after LEAP_LIMIT ticks, the slam
function weapons:ability/gravis/leap_slam/leaping:
    scoreboard players set @s weapons.busy 2
    scoreboard players add @s LEAP 1
    function weapons:node/gravis/tremor/track
    execute if score @s LEAP matches (LEAP_MIN).. unless predicate weapons:airborne run return run function weapons:ability/gravis/leap_slam/land
    execute if score @s LEAP matches (LEAP_LIMIT).. run function weapons:ability/gravis/leap_slam/land

function weapons:ability/gravis/leap_slam/land:
    begin("gravis_slam")

function weapons:ability/gravis/leap_slam/slam:
    scoreboard players set #slam.n weapons.calc 1
    scoreboard players set #slam.r weapons.calc (LEAP_REACH * 2)
    execute if function weapons:node/gravis/slam/claim run return 0
    around(LEAP_REACH)
    execute if score #slam.wide weapons.calc matches 1:
        around(LEAP_REACH * 1.5)
    function weapons:node/gravis/tremor/widen
    hit(LEAP_FACTOR, away=True)
    execute positioned ~ ~0.08 ~:
        cracks("blood", kind="ground", size=6.0, ticks=3, reach=True)
        vfx("ring", "blood", kind="ground", size=6.0, ticks=1, reach=True)
    execute at @e[tag=weapons.struck] positioned ~ ~1 ~:
        vfx("burst", "blood", size=1.8)
    impact("slam", 2, reach=True)
    function weapons:node/gravis/slam

# ------------------------------------------------------------------ Bloodthirst
ability("gravis", "bloodthirst")

function weapons:ability/gravis/bloodthirst/start:
    begin("gravis_thirst")

function weapons:ability/gravis/bloodthirst/hit:
    function weapons:move/gravis/arc
    hit(BLOODTHIRST_FACTOR)
    execute if score #s.dealt weapons.calc matches 1.. run function weapons:ability/gravis/bloodthirst/drink
    execute positioned ~ ~1.1 ~:
        vfx("slash", "blood", kind="ground", size=5.0, ticks=1)
    execute at @e[tag=weapons.struck] positioned ~ ~1 ~:
        vfx("claw", "blood", size=1.8)
    playsound minecraft:entity.ravager.attack player @a ~ ~ ~ 0.7 1.1
    execute at @e[tag=weapons.struck, sort=nearest, limit=1]:
        impact("cut", 2)

# heals a share of the damage dealt (#s.dealt), a larger one below half health
function weapons:ability/gravis/bloodthirst/drink:
    scoreboard players set #t weapons.calc BLOODTHIRST_HEAL
    scoreboard players operation #twice weapons.calc = @s weapons.hp
    scoreboard players operation #twice weapons.calc += @s weapons.hp
    execute if score #twice weapons.calc < @s weapons.max_hp run scoreboard players set #t weapons.calc BLOODTHIRST_LOW
    scoreboard players operation #heal weapons.calc = #s.dealt weapons.calc
    scoreboard players operation #heal weapons.calc *= #t weapons.calc
    scoreboard players operation #heal weapons.calc /= #thousand weapons.calc
    function weapons:ability/efficiency/own/heal
    function weapons:health/mend
    execute positioned ~ ~1 ~:
        vfx("heal", "blood", size=1.4)

# ------------------------------------------------------------------ Intimidating Cry
ability("gravis", "intimidating_cry")
CRY = counter("cry")  # swings that still deal double damage

function weapons:ability/gravis/intimidating_cry/start:
    begin("gravis_cry")

function weapons:ability/gravis/intimidating_cry/roar:
    scoreboard players set @s CRY CRY_SWINGS
    around(CRY_REACH, "weapons.cowed")
    efficiency()
    execute as @e[tag=weapons.cowed] facing entity @s feet rotated ~ 0 positioned as @s:
        shove(CRY_SPEED, CRY_LIFT, efficient=True)
    function weapons:node/gravis/collateral/thrown
    tag @e[tag=weapons.cowed] remove weapons.cowed
    execute positioned ~ ~0.08 ~:
        vfx("ring", "blood", kind="ground", size=16.0, ticks=1, reach=True)
    clear("weapons.cry")
    vfx("sigil", "blood", kind="ground", size=1.8, frames=(3,), forever=True, spin=10, follow="owner", offset=(0.0, 0.06, 0.0), label="weapons.cry")
    playsound minecraft:entity.ravager.roar player @a ~ ~ ~ 1 0.9
    impact("roar", 2)

# as the player whose swing is about to hit while the cry still holds
hook("empower", "weapons:ability/gravis/intimidating_cry/swing", CRY)

function weapons:ability/gravis/intimidating_cry/swing:
    execute unless entity @e[tag=weapons.target] run return 0
    # twice the damage; what it adds grows with Spell Efficiency (module weapons:abilities boost)
    boost(2000)
    scoreboard players operation #s.factor weapons.calc *= #boost weapons.calc
    scoreboard players operation #s.factor weapons.calc /= #thousand weapons.calc
    scoreboard players remove @s CRY 1
    execute at @e[tag=weapons.target, limit=1] positioned ~ ~1 ~:
        vfx("burst", "blood", size=2.2)
    execute if score @s CRY matches ..0 run function weapons:ability/gravis/intimidating_cry/spent

function weapons:ability/gravis/intimidating_cry/spent:
    clear("weapons.cry")

# the weapon put away: the cry is lost with its sign
hook("cancel", "weapons:ability/gravis/intimidating_cry/lost")

function weapons:ability/gravis/intimidating_cry/lost:
    scoreboard players set @s CRY 0

# ------------------------------------------------------------------ Bull Rush
ability("gravis", "bull_rush")
RUSHED = counter("rushed")  # on an enemy: the weapons.pid of the player carrying it
RUSHING = counter("rushing")  # 1 while the player charges

function weapons:ability/gravis/bull_rush/start:
    begin("gravis_rush")

function weapons:ability/gravis/bull_rush/go:
    launch("dash_8@")
    scoreboard players set @s RUSHING 1
    function weapons:node/gravis/battering_ram/ready
    scoreboard players operation #me weapons.calc = @s weapons.pid
    execute as @e[distance=..32, type=!#weapons:not_target, type=!player] if score @s RUSHED = #me weapons.calc run scoreboard players set @s RUSHED 0
    vfx("shield", "frost", kind="wall", size=1.7, frames=(1, 2), ticks=2, life=10, follow="turn", level=True, offset=(0.0, 1.0, 1.2))
    playsound minecraft:entity.ravager.step player @a ~ ~ ~ 1 0.7
    impact("roar", 1)

# every tick of the charge: the enemies in the way take the hit, once, and all the ones it
# took are held in front of the player
function weapons:ability/gravis/bull_rush/carry:
    execute unless score @s RUSHING matches 1 run return 0
    scoreboard players operation #me weapons.calc = @s weapons.pid
    execute rotated ~ 0 positioned ^ ^ ^RUSH_POINT as @e[distance=..(RUSH_REACH), type=!#weapons:not_target, type=!player, tag=!weapons.thing, tag=!weapons.companion] unless score @s RUSHED = #me weapons.calc run tag @s add weapons.target
    sight()
    execute if entity @e[tag=weapons.target] run function weapons:ability/gravis/bull_rush/ram
    scoreboard players operation #me weapons.calc = @s weapons.pid
    execute rotated ~ 0 positioned ^ ^ ^RUSH_AHEAD if predicate weapons:free as @e[distance=..12, type=!#weapons:not_target, type=!player, tag=!weapons.dummy] if score @s RUSHED = #me weapons.calc run tp @s ~ ~ ~
    function weapons:node/gravis/battering_ram/tick

function weapons:ability/gravis/bull_rush/ram:
    scoreboard players operation @e[tag=weapons.target] RUSHED = #me weapons.calc
    hit(RUSH_FACTOR)
    execute at @e[tag=weapons.struck] positioned ~ ~1 ~:
        vfx("burst", "frost", size=1.8)
    playsound minecraft:entity.goat.ram_impact player @a ~ ~ ~ 0.9 0.8
    execute at @e[tag=weapons.struck, sort=nearest, limit=1]:
        impact("slam", 2, crater=1)

# the end of the charge: the enemies are left where they are (they are forgotten when the
# next charge starts)
function weapons:ability/gravis/bull_rush/done:
    scoreboard players set @s RUSHING 0

# ------------------------------------------------------------------ Brace
ability("gravis", "brace")
BRACING = counter("bracing")  # 1 while the player braces
BLOCKED = counter("blocked")  # damage blocked by the brace in progress
BRACE = channel("weapons:ability/gravis/brace/each", "weapons:ability/gravis/brace/release", BRACE_LIMIT)

function weapons:ability/gravis/brace/start:
    scoreboard players set @s BRACING 1
    scoreboard players set @s BLOCKED 0
    hold(BRACE)
    begin("gravis_brace")
    clear("weapons.brace")
    vfx("shield", "frost", kind="wall", size=1.8, frames=(1, 2), ticks=4, life=BRACE_LIMIT, follow="turn", level=True, offset=(0.0, 1.2, 1.0), label="weapons.brace")
    playsound minecraft:item.armor.equip_netherite player @a ~ ~ ~ 0.9 0.8

function weapons:ability/gravis/brace/each:
    scoreboard players set @s weapons.busy 2
    function weapons:node/gravis/deflect/tick

# as the bracing player about to lose #damage health: a hit from the front does nothing and
# is added to what the swing will give back
hook("hurt", "weapons:ability/gravis/brace/block", BRACING)

function weapons:ability/gravis/brace/block:
    execute unless function weapons:ability/front run return 0
    scoreboard players operation @s BLOCKED += #damage weapons.calc
    scoreboard players set #damage weapons.calc 0
    execute rotated ~ 0 positioned ^ ^1.2 ^1:
        vfx("burst", "frost", size=1.4)
    playsound minecraft:item.shield.block player @a ~ ~ ~ 0.9 0.9
    impact("slam", 1, crater=0)

# let go, or after BRACE_LIMIT ticks: the swing
function weapons:ability/gravis/brace/release:
    scoreboard players set @s BRACING 0
    clear("weapons.brace")
    begin("gravis_release")

function weapons:ability/gravis/brace/swing:
    function weapons:move/gravis/arc
    scoreboard players operation #s.add weapons.calc = @s BLOCKED
    scoreboard players set @s BLOCKED 0
    hit(BRACE_FACTOR)
    execute positioned ~ ~1.1 ~:
        vfx("slash", "frost", kind="ground", size=5.0, ticks=1)
    execute at @e[tag=weapons.struck] positioned ~ ~1 ~:
        vfx("burst", "frost", size=2.0)
    playsound minecraft:entity.player.attack.sweep player @a ~ ~ ~ 0.9 0.7
    execute at @e[tag=weapons.struck, sort=nearest, limit=1]:
        impact("cut", 2)

# the weapon put away while bracing
hook("cancel", "weapons:ability/gravis/brace/drop")

function weapons:ability/gravis/brace/drop:
    scoreboard players set @s BRACING 0
    scoreboard players set @s BLOCKED 0

# ------------------------------------------------------------------ Challenge
ability("gravis", "challenge")
CHALLENGE = timer("challenge", each="weapons:ability/gravis/challenge/held")  # ticks the challenge still lasts
DEFIED = counter("defied")  # the enemies challenged that are still alive, CHALLENGE_MOST at most
CHALLENGED = mark("challenged")
CHALLENGED_BY = f"{CHALLENGED}.by"

function weapons:ability/gravis/challenge/start:
    begin("gravis_challenge")

function weapons:ability/gravis/challenge/shout:
    scoreboard players set @s CHALLENGE CHALLENGE_TICKS
    around(CHALLENGE_REACH, "weapons.dared")
    tag @e[type=minecraft:armor_stand, tag=weapons.dared, tag=!weapons.dummy] remove weapons.dared
    brand(CHALLENGED, CHALLENGE_TICKS, "weapons.dared")
    tag @s add weapons.daring
    execute as @e[tag=weapons.dared] at @s:
        icon("mark_challenged", "frost", CHALLENGE_TICKS, "challenged")
        damage @s 0 weapons:taunt by @a[tag=weapons.daring, limit=1]
    tag @s remove weapons.daring
    tag @e[tag=weapons.dared] remove weapons.dared
    function weapons:ability/gravis/challenge/count
    execute positioned ~ ~0.08 ~:
        vfx("ring", "frost", kind="ground", size=20.0, ticks=1, reach=True)
    playsound minecraft:event.raid.horn player @a ~ ~ ~ 2 1.3
    impact("roar", 2, shake=60)

# as the player: how many of the enemies they challenged are left
function weapons:ability/gravis/challenge/count:
    scoreboard players operation #me weapons.calc = @s weapons.pid
    scoreboard players set #count weapons.calc 0
    execute as @e[distance=..48, tag=weapons.marked] if score @s CHALLENGED matches 1.. if score @s CHALLENGED_BY = #me weapons.calc run scoreboard players add #count weapons.calc 1
    execute if score #count weapons.calc matches (CHALLENGE_MOST + 1).. run scoreboard players set #count weapons.calc CHALLENGE_MOST
    scoreboard players operation @s DEFIED = #count weapons.calc

# every tick of the challenge: counted again once a second; over on its last tick
function weapons:ability/gravis/challenge/held:
    scoreboard players operation #t weapons.calc = @s CHALLENGE
    scoreboard players set #n weapons.calc 20
    scoreboard players operation #t weapons.calc %= #n weapons.calc
    execute if score #t weapons.calc matches 0 run function weapons:ability/gravis/challenge/count
    execute if score @s CHALLENGE matches 1 run scoreboard players set @s DEFIED 0

# as the player about to lose #damage health while enemies they challenged are left
hook("hurt", "weapons:ability/gravis/challenge/defy", DEFIED)

function weapons:ability/gravis/challenge/defy:
    scoreboard players set #t weapons.calc CHALLENGE_EACH
    scoreboard players operation #t weapons.calc *= @s DEFIED
    scoreboard players set #boost weapons.calc 1000
    scoreboard players operation #boost weapons.calc -= #t weapons.calc
    function weapons:ability/efficiency/boost
    scoreboard players operation #damage weapons.calc *= #boost weapons.calc
    scoreboard players operation #damage weapons.calc /= #thousand weapons.calc

hook("cancel", "weapons:ability/gravis/challenge/drop")

function weapons:ability/gravis/challenge/drop:
    scoreboard players set @s DEFIED 0

# ------------------------------------------------------------------ Fissure
ability("gravis", "fissure")

function weapons:ability/gravis/fissure/start:
    begin("gravis_fissure")

# The line runs on the ground from under the player (SETTLE_DEPTH blocks down at most: cast in
# the air, it opens on the ground), a block at a time, up steps and down drops as far as
# weapons:terrain allows (CLIMB, DROP), and stops at a higher wall or a deeper drop. The
# enemies standing on it take the hit and are thrown up.
FISSURE_STEP = crawl(1.0)
function weapons:ability/gravis/fissure/open:
    scoreboard players set #slam.n weapons.calc 2
    scoreboard players set #slam.r weapons.calc 10
    execute if function weapons:node/gravis/slam/claim run return 0
    scoreboard players set #crawl.most weapons.calc FISSURE_LENGTH
    execute if score #slam.wide weapons.calc matches 1 run scoreboard players set #crawl.most weapons.calc FISSURE_WIDE
    tag @s add weapons.splitting
    execute rotated ~ 0 summon minecraft:marker run function weapons:ability/gravis/fissure/line
    tag @s remove weapons.splitting
    tag @e[type=minecraft:armor_stand, tag=weapons.target, tag=!weapons.dummy] remove weapons.target
    hit(FISSURE_FACTOR)
    efficiency()
    execute as @e[tag=weapons.struck] at @s:
        shove(0, FISSURE_LIFT, efficient=True)
    execute at @e[tag=weapons.struck]:
        vfx("spikes", "earth", kind="stand", size=1.6, ticks=2)
    playsound minecraft:block.anvil.land player @a ~ ~ ~ 0.5 0.6

# As a marker on the player, turned along the line: onto the ground under them, where the blow
# heaves it; then along the ground
function weapons:ability/gravis/fissure/line:
    tp @s ~ ~ ~ ~ ~
    scoreboard players set #drop weapons.calc SETTLE_DEPTH
    function weapons:terrain/ground
    execute at @s:
        impact("slam", 2, crater=0, trench=FISSURE_LENGTH)
    scoreboard players set #crawl.step weapons.calc 0
    execute at @s run function weapons:ability/gravis/fissure/step
    kill @s

function weapons:ability/gravis/fissure/step:
    execute unless function FISSURE_STEP run return 0
    scoreboard players add #crawl.step weapons.calc 1
    execute at @s run function weapons:ability/gravis/fissure/here
    execute if score #crawl.step weapons.calc < #crawl.most weapons.calc at @s run function weapons:ability/gravis/fissure/step

# At a block of the line, on the ground: the enemies that stand there; a crack every other
# block; the slam of an Earthshaker at FISSURE_SLAM blocks
function weapons:ability/gravis/fissure/here:
    execute positioned ~-0.5 ~ ~-0.5 as @e[dx=0, dy=1, dz=0, type=!#weapons:not_target, type=!player, tag=!weapons.thing, tag=!weapons.companion] run tag @s add weapons.target
    scoreboard players operation #t weapons.calc = #crawl.step weapons.calc
    scoreboard players set #n weapons.calc 2
    scoreboard players operation #t weapons.calc %= #n weapons.calc
    execute if score #t weapons.calc matches 1 positioned ~ ~0.08 ~:
        cracks("earth", kind="ground", size=3.2, ticks=3)
    execute if score #crawl.step weapons.calc matches (FISSURE_SLAM) as @a[tag=weapons.splitting, limit=1] run function weapons:node/gravis/slam

# ------------------------------------------------------------------ Ancestral Totem
ability("gravis", "ancestral_totem")
TOTEM = kind("gravis/totem", tick="weapons:ability/gravis/ancestral_totem/tick", end="weapons:ability/gravis/ancestral_totem/gone", setup="weapons:ability/gravis/ancestral_totem/setup", lasting=True)

function weapons:ability/gravis/ancestral_totem/start:
    begin("gravis_totem")

function weapons:ability/gravis/ancestral_totem/plant:
    spawn(TOTEM, TOTEM_TICKS)
    playsound minecraft:block.wood.place player @a ~ ~ ~ 1 0.6

function weapons:ability/gravis/ancestral_totem/setup:
    advance(TOTEM_AHEAD)
    model("totem")
    tag @s add weapons.gravis_totem

# every TOTEM_EVERY ticks it slams the ground
function weapons:ability/gravis/ancestral_totem/tick:
    scoreboard players operation #t weapons.calc = @s weapons.t.age
    scoreboard players set #n weapons.calc TOTEM_EVERY
    scoreboard players operation #t weapons.calc %= #n weapons.calc
    execute unless score #t weapons.calc matches 0 unless score #slam.replay weapons.calc matches 1 run return 0
    scoreboard players set #slam.n weapons.calc 3
    scoreboard players set #slam.r weapons.calc (TOTEM_REACH * 2)
    execute if function weapons:node/gravis/slam/claim run return 0
    around(TOTEM_REACH)
    execute if score #slam.wide weapons.calc matches 1:
        around(TOTEM_REACH * 1.5)
    thing_hit(TOTEM_FACTOR)
    execute positioned ~ ~0.08 ~:
        vfx("ring", "earth", kind="ground", size=8.0, ticks=1, reach=True)
        cracks("earth", kind="ground", size=4.0, ticks=2, reach=True)
    execute at @e[tag=weapons.struck] positioned ~ ~1 ~:
        vfx("burst", "earth", size=1.6)
    playsound minecraft:entity.iron_golem.attack player @a ~ ~ ~ 0.9 0.6
    impact("slam", 1, reach=True)
    function weapons:node/gravis/slam

function weapons:ability/gravis/ancestral_totem/gone:
    execute positioned ~ ~1 ~:
        vfx("puff", "earth", size=2.0)

# ------------------------------------------------------------------ Thunderclap
ability("gravis", "thunderclap")

function weapons:ability/gravis/thunderclap/start:
    begin("gravis_clap")

function weapons:ability/gravis/thunderclap/clap:
    scoreboard players set #slam.n weapons.calc 5
    scoreboard players set #slam.r weapons.calc (CLAP_REACH * 2)
    execute if function weapons:node/gravis/slam/claim run return 0
    around(CLAP_REACH)
    execute if score #slam.wide weapons.calc matches 1:
        around(CLAP_REACH * 1.5)
    hit(CLAP_FACTOR)
    tag @e[tag=weapons.struck] add weapons.clapped
    execute at @e[tag=weapons.clapped]:
        vfx("bolt", "earth", kind="stand", size=0.9, ticks=1)
    execute as @e[tag=weapons.clapped] at @s run function weapons:ability/gravis/thunderclap/jump
    tag @e[tag=weapons.jumped] add weapons.target
    hit(CLAP_FACTOR)
    execute at @e[tag=weapons.jumped] positioned ~ ~1 ~:
        vfx("spark", "earth", size=1.6)
    function weapons:node/gravis/slam
    tag @e[tag=weapons.clapped] remove weapons.clapped
    tag @e[tag=weapons.jumped] remove weapons.jumped
    for spoke in range(0, 360, 45):
        SPOKE = spoke
        execute rotated SPOKE 0 positioned ~ ~0.08 ~:
            vfx("bolt", "earth", kind="beam", size=1.2, length=6.0, ticks=1)
    impact("thunder", 2, reach=True)

# as an enemy the clap hit, at its position: the lightning jumps to the nearest enemy within
# CLAP_JUMP blocks that it has not touched (weapons.clapped: by the clap or by another jump)
function weapons:ability/gravis/thunderclap/jump:
    nearest(CLAP_JUMP, "weapons.arc_end", "weapons.clapped")
    execute unless entity @e[tag=weapons.arc_end] run return 0
    arc("earth")
    tag @e[tag=weapons.arc_end] add weapons.jumped
    tag @e[tag=weapons.arc_end] add weapons.clapped
    tag @e[tag=weapons.arc_end] remove weapons.arc_end

# ================================================================== ultimates
# Cast with the node they need to be the ultimate in use and a full super (module
# weapons:abilities ultimate). What each does (as the player, at their position):
#   Berserk      for 10 s the swings of the player (attacks) deal 40% more, each enemy they hit
#                heals the player 3% of their max health, and the player takes 20% more
#   Unbreakable  for 8 s nothing pushes the player (Knockback Resistance) and they take 60%
#                less; when it ends, half of what it spared them, as one hit, to every enemy
#                within 5 blocks
#   Cataclysm    the ground cracks 8 blocks around where the player strikes it; 2 s later it
#                erupts: 400% to every enemy within 8 blocks that stands on the ground
from weapons:abilities import ultimate

# ------------------------------------------------------------------ Berserk
ultimate("gravis", "berserk")
BERSERK_TICKS = 200
BERSERK_DEALT = 1400  # thousandths of a swing
BERSERK_HEAL = 3  # percent of the max health for each enemy a swing hits
BERSERK_TAKEN = 1200  # thousandths of a hit the player takes
BERSERK = timer("berserk")  # ticks the rage still lasts

function weapons:ability/gravis/berserk/start:
    begin("gravis_berserk")

function weapons:ability/gravis/berserk/roar:
    scoreboard players set @s BERSERK BERSERK_TICKS
    clear("weapons.berserk")
    vfx("flame", "blood", kind="stand", size=1.6, ticks=2, life=BERSERK_TICKS, follow="owner", label="weapons.berserk")
    execute positioned ~ ~0.08 ~:
        vfx("ring", "blood", kind="ground", size=8.0, ticks=1)
    impact("roar", 3)

hook("empower", "weapons:ability/gravis/berserk/fury", BERSERK)

function weapons:ability/gravis/berserk/fury:
    boost(BERSERK_DEALT)
    scoreboard players operation #s.factor weapons.calc *= #boost weapons.calc
    scoreboard players operation #s.factor weapons.calc /= #thousand weapons.calc

hook("swing", "weapons:ability/gravis/berserk/feed", BERSERK)

function weapons:ability/gravis/berserk/feed:
    execute unless score #s.count weapons.calc matches 1.. run return 0
    scoreboard players set #delta weapons.calc (BERSERK_HEAL * 20)
    scoreboard players operation #delta weapons.calc *= #s.count weapons.calc
    function weapons:ability/efficiency/own/delta
    function weapons:health/heal
    execute positioned ~ ~1 ~:
        vfx("heal", "blood", size=1.3)

hook("hurt", "weapons:ability/gravis/berserk/exposed", BERSERK)

function weapons:ability/gravis/berserk/exposed:
    scoreboard players set #t weapons.calc BERSERK_TAKEN
    scoreboard players operation #damage weapons.calc *= #t weapons.calc
    scoreboard players operation #damage weapons.calc /= #thousand weapons.calc

# ------------------------------------------------------------------ Unbreakable
ultimate("gravis", "unbreakable")
UNBREAKABLE_TICKS = 160
UNBREAKABLE_TAKEN = 400  # thousandths of a hit the player takes
UNBREAKABLE_REACH = 5
UNBREAKABLE_BURST = 500  # thousandths of what it spared
UNBREAKABLE = timer("unbreakable", end="weapons:ability/gravis/unbreakable/burst")  # ticks it still lasts
SPARED = counter("spared")  # the damage it spared the player

function weapons:ability/gravis/unbreakable/start:
    begin("gravis_unbreakable")

function weapons:ability/gravis/unbreakable/stand:
    scoreboard players set @s UNBREAKABLE UNBREAKABLE_TICKS
    scoreboard players set @s SPARED 0
    attribute @s minecraft:knockback_resistance modifier remove weapons:unbreakable
    attribute @s minecraft:knockback_resistance modifier add weapons:unbreakable 1 add_value
    clear("weapons.unbreakable")
    vfx("shield", "frost", kind="wall", size=2.0, frames=(1, 2), ticks=4, life=UNBREAKABLE_TICKS, follow="turn", level=True, offset=(0.0, 1.1, 0.9), label="weapons.unbreakable")
    execute positioned ~ ~0.08 ~:
        vfx("ring", "frost", kind="ground", size=6.0, ticks=1)
    playsound minecraft:block.anvil.land player @a ~ ~ ~ 0.6 0.6
    impact("slam", 3, crater=2)

hook("hurt", "weapons:ability/gravis/unbreakable/endure", UNBREAKABLE)

function weapons:ability/gravis/unbreakable/endure:
    scoreboard players operation #spared weapons.calc = #damage weapons.calc
    boost(UNBREAKABLE_TAKEN)
    scoreboard players set #t weapons.calc 1000
    scoreboard players operation #t weapons.calc -= #boost weapons.calc
    scoreboard players operation #spared weapons.calc *= #t weapons.calc
    scoreboard players operation #spared weapons.calc /= #thousand weapons.calc
    scoreboard players operation #damage weapons.calc -= #spared weapons.calc
    scoreboard players operation @s SPARED += #spared weapons.calc

# on its last tick: what it spared bursts out
function weapons:ability/gravis/unbreakable/burst:
    attribute @s minecraft:knockback_resistance modifier remove weapons:unbreakable
    clear("weapons.unbreakable")
    execute positioned ~ ~0.08 ~:
        vfx("ring", "frost", kind="ground", size=10.0, ticks=1, reach=True)
    vfx("burst", "frost", size=3.0)
    playsound minecraft:block.glass.break player @a ~ ~ ~ 1 0.6
    impact("roar", 3)
    scoreboard players operation #s.add weapons.calc = @s SPARED
    scoreboard players set @s SPARED 0
    scoreboard players set #t weapons.calc UNBREAKABLE_BURST
    scoreboard players operation #s.add weapons.calc *= #t weapons.calc
    scoreboard players operation #s.add weapons.calc /= #thousand weapons.calc
    execute if score #s.add weapons.calc matches ..0 run return run scoreboard players set #s.add weapons.calc 0
    around(UNBREAKABLE_REACH)
    hit(0)

# a change of the held item ends it at once: nothing bursts
hook("cancel", "weapons:ability/gravis/unbreakable/lost")

function weapons:ability/gravis/unbreakable/lost:
    attribute @s minecraft:knockback_resistance modifier remove weapons:unbreakable
    scoreboard players set @s SPARED 0

# ------------------------------------------------------------------ Cataclysm
ultimate("gravis", "cataclysm")
CATACLYSM_DELAY = 40
CATACLYSM_REACH = 8
CATACLYSM_FACTOR = 4000
QUAKE = kind("gravis/quake", end="weapons:ability/gravis/cataclysm/erupt", entity="minecraft:marker")

function weapons:ability/gravis/cataclysm/start:
    begin("gravis_cataclysm")

function weapons:ability/gravis/cataclysm/strike:
    spawn(QUAKE, CATACLYSM_DELAY)
    execute positioned ~ ~0.08 ~:
        cracks("earth", kind="ground", size=16.0, frames=(0, 1, 2), ticks=4, life=CATACLYSM_DELAY, hold=True, reach=True)
        vfx("ring", "earth", kind="ground", size=16.0, ticks=1, reach=True)
    playsound minecraft:entity.warden.dig player @a ~ ~ ~ 1 0.6
    impact("slam", 2, crater=3)

# as the crack, when its time is over: the eruption, on the enemies on the ground
function weapons:ability/gravis/cataclysm/erupt:
    scoreboard players set #slam.n weapons.calc 4
    scoreboard players set #slam.r weapons.calc (CATACLYSM_REACH * 2)
    execute if function weapons:node/gravis/slam/claim run return 0
    # the enemies on the ground within its reach (half as far again with a wide slam), further
    # with Spell Range, that it sees
    tag @e[distance=..(CATACLYSM_REACH * 1.5 * REACH_MOST), type=!#weapons:not_target, type=!player, tag=!weapons.thing, tag=!weapons.companion, predicate=weapons:on_ground] add weapons.in_reach
    execute if score #slam.wide weapons.calc matches 1:
        ranged(CATACLYSM_REACH * 1.5)
    execute unless score #slam.wide weapons.calc matches 1:
        ranged(CATACLYSM_REACH)
    thing_hit(CATACLYSM_FACTOR, away=False)
    for erupt_angle in range(0, 360, 45):
        ERUPT_ANGLE = erupt_angle
        execute rotated ERUPT_ANGLE 0 positioned ^ ^ ^5:
            vfx("spikes", "earth", kind="stand", size=1.8, ticks=2)
    execute positioned ~ ~0.08 ~:
        vfx("ring", "earth", kind="ground", size=16.0, ticks=1, reach=True)
    vfx("burst", "earth", size=4.0)
    impact("slam", 3, crater=CATACLYSM_REACH, reach=True)
    function weapons:node/gravis/slam

# ================================================================== sub effects, keystones, passives
# What the other nodes of the tree do (landryl/nodes.py): a module for each style
from weapons:nodes/gravis_berserker import make_berserker
from weapons:nodes/gravis_juggernaut import make_juggernaut
from weapons:nodes/gravis_earthshaker import make_earthshaker

make_berserker()
make_juggernaut()
make_earthshaker()

panel("gravis")
