# Gladius abilities (definitions/tree_gladius.bolt, docs/spells). This function is the test
# panel of the category: its abilities, each cast by a click.
# What each ability does (as the player, at their position; moves and their ticks: landryl/moves.py):
#   Mortal Strike   a cut from above: 220% to every enemy in the player's sweep
#   Sweeping Edge   150% to every enemy within 4 blocks, pushed back EDGE_PUSH levels of Knockback
#   Sunder          200% to the enemy in front; for 6 s it takes 25% more damage from every source:
#                   the hits of the pack at once, any other loss of health (the fire, a fall, a
#                   mob, another mod) the next tick (a share more, the damage type weapons:exposed)
#   Judgment        a hammer of light flies 15 blocks, tumbling (the model hammer): 150%, and
#                   the enemy is judged for 8 s: the hits of who judged it heal them 3% of the
#                   damage dealt
#   Consecration    the ground within 4 blocks for 8 s: the enemies on it take 40% each second,
#                   and its owner takes 15% less damage while on it
#   Divine Storm    200% within 5 blocks; the allies in it heal 10% of their max health
#   Wind Slash      a blade of wind flies 12 blocks: 130% to every enemy it passes through
#   Dash Strike     a dash of 7 blocks (flat ground), then a sweep for 160%; for 3 s a circle at
#                   the feet shows that the second dash is to be had: it does not wait for the
#                   cooldown (REDASH), a third does
#   Rising Cut      170% to every enemy in the sweep, thrown up; while they are in the air
#                   (RISING_AIR ticks at most) the hits they take are critical hits
# The boosts and shields (Sunder's 25%, Consecration's 15%) grow with the Spell Efficiency of
# who casts (module weapons:abilities boost). The numbers the texts do not give are choices
# to tune.
from weapons:abilities import ability, allies, around, begin, boost, brand, clear, counter, dots, heal_share, hit, hook, icon, kind, landing, launch, make_crit, mark, panel, reach
from weapons:abilities import REACH_MOST, efficiency, ranged, scale_hit, settle, shot, shove, spawn, thing_hit, timer
from weapons:vfx import cracks, dress, sky_beam, vfx
from weapons:impact import impact
from landryl.combat import HEALTH_SCALE

MORTAL_FACTOR = 2200
EDGE_FACTOR = 1500
EDGE_REACH = 4
EDGE_PUSH = 2  # levels of Knockback
SUNDER_FACTOR = 2000
SUNDER_TICKS = 120
SUNDER_TAKEN = 1250  # thousandths of a hit a sundered enemy takes
JUDGMENT_FACTOR = 1500
JUDGMENT_SPEED = 3  # half blocks a step of its flight: 1.5 blocks a tick
JUDGMENT_LIFE = 11  # ticks: 15 blocks
JUDGMENT_TICKS = 160
JUDGMENT_HEAL = 30  # thousandths of the damage dealt
CONSECRATION_TICKS = 160
CONSECRATION_REACH = 4
CONSECRATION_EVERY = 20
CONSECRATION_FACTOR = 400
CONSECRATION_TAKEN = 850  # thousandths of a hit its owner takes while on it
STORM_FACTOR = 2000
STORM_REACH = 5
STORM_HEAL = 10  # percent of the max health
WIND_FACTOR = 1300
WIND_LIFE = 7  # ticks: 12 blocks
DASH_FACTOR = 1600
REDASH_TICKS = 60
RISING_FACTOR = 1700
RISING_LIFT = 0.9  # blocks a tick, upwards
RISING_AIR = 40  # ticks an enemy thrown up counts as in the air, at most

# ------------------------------------------------------------------ Mortal Strike
ability("gladius", "mortal_strike")

function weapons:ability/gladius/mortal_strike/start:
    begin("gladius_mortal")

function weapons:ability/gladius/mortal_strike/hit:
    function weapons:move/gladius/arc
    hit(MORTAL_FACTOR)
    execute positioned ~ ~1.1 ~:
        vfx("slash", "fire", kind="ground", size=5.0, bank=90, ticks=1)
    execute at @e[tag=weapons.struck] positioned ~ ~1 ~:
        vfx("burst", "fire", size=2.0)
    execute at @e[tag=weapons.struck, sort=nearest, limit=1]:
        impact("cut", 2)

# ------------------------------------------------------------------ Sweeping Edge
ability("gladius", "sweeping_edge")

function weapons:ability/gladius/sweeping_edge/start:
    begin("gladius_edge")

function weapons:ability/gladius/sweeping_edge/hit:
    around(EDGE_REACH)
    hit(EDGE_FACTOR, push=EDGE_PUSH, away=True)
    execute positioned ~ ~1 ~:
        vfx("spin", "fire", kind="ground", size=8.0, ticks=1)
    execute at @e[tag=weapons.struck] positioned ~ ~1 ~:
        vfx("cross", "fire", size=1.6)
    playsound minecraft:entity.player.attack.sweep player @a ~ ~ ~ 1 0.7
    execute at @e[tag=weapons.struck, sort=nearest, limit=1]:
        impact("cut", 2)

# ------------------------------------------------------------------ Sunder
ability("gladius", "sunder")
SUNDERED = mark("sundered", each="weapons:ability/gladius/sunder/watch")
SUNDER_X = counter("sunder_taken")  # on a sundered enemy: thousandths of a hit it takes (by the Spell Efficiency of who sundered it)
SUNDER_HP = counter("sunder_health")  # on a sundered enemy: its health when last seen (thousandths of a vanilla point)

function weapons:ability/gladius/sunder/start:
    begin("gladius_sunder")

function weapons:ability/gladius/sunder/hit:
    reach("single_3")
    hit(SUNDER_FACTOR)
    brand(SUNDERED, SUNDER_TICKS)
    boost(SUNDER_TAKEN)
    scoreboard players operation @e[tag=weapons.struck] SUNDER_X = #boost weapons.calc
    execute as @e[tag=weapons.struck] run function weapons:ability/gladius/sunder/seen
    execute as @e[tag=weapons.struck] at @s:
        icon("mark_sunder", "fire", SUNDER_TICKS, "sunder")
    execute at @e[tag=weapons.struck] positioned ~ ~1 ~:
        cracks("fire", size=2.4)
        vfx("burst", "fire", size=1.6)
    playsound minecraft:item.shield.break player @a ~ ~ ~ 0.8 0.8
    execute at @e[tag=weapons.struck, sort=nearest, limit=1]:
        impact("cut", 2)

# as a sundered enemy about to take a hit of the pack: more of it
hook("mark_hit", "weapons:ability/gladius/sunder/weak", SUNDERED)

function weapons:ability/gladius/sunder/weak:
    scoreboard players operation #hit_damage weapons.calc *= @s SUNDER_X
    scoreboard players operation #hit_damage weapons.calc /= #thousand weapons.calc

# after a hit of the pack: the health it has now is seen (the hit took its share more already)
hook("mark_after", "weapons:ability/gladius/sunder/seen", SUNDERED)

function weapons:ability/gladius/sunder/seen:
    execute store result score @s SUNDER_HP run data get entity @s Health 1000

# every tick it is sundered: the health it lost since it was last seen came from elsewhere
# (the fire, a fall, a mob, another mod): it loses that share more
function weapons:ability/gladius/sunder/watch:
    execute store result score #now weapons.calc run data get entity @s Health 1000
    execute if score #now weapons.calc < @s SUNDER_HP run function weapons:ability/gladius/sunder/worse
    function weapons:ability/gladius/sunder/seen

# (#amount: the virtual damage, as weapons:combat/deal has it: HEALTH_SCALE a vanilla point)
EXPOSED_SCALE = 1 / HEALTH_SCALE
function weapons:ability/gladius/sunder/worse:
    scoreboard players operation #amount weapons.calc = @s SUNDER_HP
    scoreboard players operation #amount weapons.calc -= #now weapons.calc
    scoreboard players operation #t weapons.calc = @s SUNDER_X
    scoreboard players remove #t weapons.calc 1000
    scoreboard players operation #amount weapons.calc *= #t weapons.calc
    scoreboard players operation #amount weapons.calc /= #thousand weapons.calc
    scoreboard players set #t weapons.calc HEALTH_SCALE
    scoreboard players operation #amount weapons.calc *= #t weapons.calc
    scoreboard players operation #amount weapons.calc /= #thousand weapons.calc
    execute if score #amount weapons.calc matches ..0 run return 0
    execute store result storage weapons:tmp exposed.amount float EXPOSED_SCALE run scoreboard players get #amount weapons.calc
    function weapons:ability/gladius/sunder/more with storage weapons:tmp exposed

function weapons:ability/gladius/sunder/more:
    $damage @s $(amount) weapons:exposed

# ------------------------------------------------------------------ Judgment
ability("gladius", "judgment")
JUDGED = mark("judged")
JUDGED_BY = f"{JUDGED}.by"
JUDGMENT_LANDS = landing("weapons:ability/gladius/judgment/lands")

function weapons:ability/gladius/judgment/start:
    begin("gladius_judgment")

function weapons:ability/gladius/judgment/throw:
    function weapons:combat/payload
    scoreboard players set #s.factor weapons.calc JUDGMENT_FACTOR
    function weapons:move/scale
    scoreboard players set #p.life weapons.calc JUDGMENT_LIFE
    scoreboard players set #p.speed weapons.calc JUDGMENT_SPEED
    scoreboard players set #p.event weapons.calc JUDGMENT_LANDS
    shot(0, 0, "hammer", "gold", kind="model", size=1.2, centred=True, tumble=45, glide=True, forever=True, dust="gold")
    playsound minecraft:item.trident.throw player @a ~ ~ ~ 0.8 0.7

# as the hammer where it stopped: the enemy it hit is judged
function weapons:ability/gladius/judgment/lands:
    vfx("burst", "gold", size=2.4)
    playsound minecraft:block.anvil.land player @a ~ ~ ~ 0.4 1.6
    function weapons:node/gladius/beacon/landed
    execute unless score #landed weapons.calc matches 1 run return 0
    impact("holy", 1)
    execute as @a[tag=weapons.owner, limit=1] run function weapons:ability/gladius/judgment/judge

function weapons:ability/gladius/judgment/judge:
    brand(JUDGED, JUDGMENT_TICKS, "weapons.target")
    execute as @e[tag=weapons.target] at @s:
        icon("mark_judged", "gold", JUDGMENT_TICKS, "judged")

# as a judged enemy that took #dealt: who judged it heals a share of it, when the hit is theirs
hook("mark_after", "weapons:ability/gladius/judgment/verdict", JUDGED)

function weapons:ability/gladius/judgment/verdict:
    scoreboard players operation #by weapons.calc = @s JUDGED_BY
    scoreboard players operation #heal weapons.calc = #dealt weapons.calc
    scoreboard players set #t weapons.calc JUDGMENT_HEAL
    scoreboard players operation #heal weapons.calc *= #t weapons.calc
    scoreboard players operation #heal weapons.calc /= #thousand weapons.calc
    execute if score #heal weapons.calc matches 1.. as @a[tag=weapons.owner, limit=1] if score @s weapons.pid = #by weapons.calc at @s run function weapons:ability/gladius/judgment/mend

function weapons:ability/gladius/judgment/mend:
    function weapons:ability/efficiency/own/heal
    function weapons:health/mend
    execute positioned ~ ~1 ~:
        vfx("heal", "gold", size=1.0)

# ------------------------------------------------------------------ Consecration
ability("gladius", "consecration")
HALLOWED = timer("hallowed")  # ticks the player still counts as on ground they blessed
GROUND = kind("gladius/ground", tick="weapons:ability/gladius/consecration/tick", setup="weapons:ability/gladius/consecration/setup", lasting=True)

function weapons:ability/gladius/consecration/start:
    begin("gladius_consecrate")

function weapons:ability/gladius/consecration/bless:
    spawn(GROUND, CONSECRATION_TICKS)
    playsound minecraft:block.beacon.activate player @a ~ ~ ~ 0.7 1.4
    impact("holy", 1)

function weapons:ability/gladius/consecration/setup:
    settle()
    dress("sigil", "gold", kind="ground", size=8.0, ticks=3, hold=True, forever=True, spin=1, offset=(0.0, 0.06, 0.0), reach=True)

# every tick: its owner is on it or not; every second the enemies on it take the hit
function weapons:ability/gladius/consecration/tick:
    tag @a[tag=weapons.master, distance=..(CONSECRATION_REACH * REACH_MOST)] add weapons.in_reach
    ranged(CONSECRATION_REACH, "weapons.sheltered", seen=False)
    scoreboard players set @a[tag=weapons.sheltered] HALLOWED 2
    tag @a[tag=weapons.sheltered] remove weapons.sheltered
    function weapons:node/gladius/hallowed_ground/shade
    dots("gold", 2, 2.2, 0.3)
    scoreboard players operation #t weapons.calc = @s weapons.t.age
    scoreboard players set #n weapons.calc CONSECRATION_EVERY
    scoreboard players operation #t weapons.calc %= #n weapons.calc
    execute unless score #t weapons.calc matches 0 run return 0
    around(CONSECRATION_REACH)
    thing_hit(CONSECRATION_FACTOR, away=False)
    execute at @e[tag=weapons.struck] positioned ~ ~1 ~:
        vfx("spark", "gold", size=1.0)

# as the player about to lose #damage health while on ground they blessed
hook("hurt", "weapons:ability/gladius/consecration/shelter", HALLOWED)

function weapons:ability/gladius/consecration/shelter:
    boost(CONSECRATION_TAKEN)
    scoreboard players operation #damage weapons.calc *= #boost weapons.calc
    scoreboard players operation #damage weapons.calc /= #thousand weapons.calc

# ------------------------------------------------------------------ Divine Storm
ability("gladius", "divine_storm")

function weapons:ability/gladius/divine_storm/start:
    begin("gladius_storm")

function weapons:ability/gladius/divine_storm/burst:
    around(STORM_REACH)
    hit(STORM_FACTOR)
    allies(STORM_REACH, spell=True)
    execute as @e[tag=weapons.ally] at @s:
        heal_share(STORM_HEAL, efficient=True)
        execute positioned ~ ~1 ~:
            vfx("heal", "gold", size=1.4)
    tag @e[tag=weapons.ally] remove weapons.ally
    execute positioned ~ ~0.1 ~:
        vfx("ring", "gold", kind="ground", size=10.0, ticks=1, reach=True)
        vfx("sigil", "gold", kind="ground", size=6.0, ticks=2, reach=True)
    execute at @e[tag=weapons.struck]:
        sky_beam("gold", 1.4)
    playsound minecraft:entity.lightning_bolt.thunder player @a ~ ~ ~ 0.5 1.8
    impact("holy", 2)

# ------------------------------------------------------------------ Wind Slash
ability("gladius", "wind_slash")

function weapons:ability/gladius/wind_slash/start:
    begin("gladius_wind")

function weapons:ability/gladius/wind_slash/cut:
    function weapons:combat/payload
    scoreboard players set #s.factor weapons.calc WIND_FACTOR
    function weapons:move/scale
    scoreboard players set #p.pierce weapons.calc 1
    scoreboard players set #p.wide weapons.calc 1
    scoreboard players set #p.life weapons.calc WIND_LIFE
    shot(0, 0, "slash", "wind", kind="ground", size=3.2, frames=(2,), offset=(0.0, 0.0, -1.5), glide=True, forever=True, dust="wind")
    playsound minecraft:entity.breeze.shoot player @a ~ ~ ~ 0.7 1.3
    impact("shot", 1)

# ------------------------------------------------------------------ Dash Strike
REDASH = timer("redash")  # ticks the second dash is still to be had (it does not wait for the cooldown)
ability("gladius", "dash_strike", recast=REDASH)

function weapons:ability/gladius/dash_strike/start:
    begin("gladius_dash")

function weapons:ability/gladius/dash_strike/go:
    launch("dash_7@")
    scoreboard players operation #again weapons.calc = @s REDASH
    scoreboard players set @s REDASH 0
    clear("weapons.redash")
    execute unless score #again weapons.calc matches 1.. run function weapons:ability/gladius/dash_strike/first
    vfx("thrust", "wind", kind="beam", size=0.7, length=3.5, ticks=1, follow="turn", offset=(0.0, 1.0, -3.0))
    playsound minecraft:item.trident.riptide_1 player @a ~ ~ ~ 0.6 1.6

# the first dash of the two: a circle at the feet while the second is to be had
function weapons:ability/gladius/dash_strike/first:
    scoreboard players set @s REDASH REDASH_TICKS
    vfx("circle", "wind", kind="ground", size=1.6, frames=(3,), life=REDASH_TICKS, spin=8, follow="owner", offset=(0.0, 0.06, 0.0), label="weapons.redash")

function weapons:ability/gladius/dash_strike/hit:
    function weapons:move/gladius/arc
    hit(DASH_FACTOR)
    execute positioned ~ ~1.1 ~:
        vfx("slash", "wind", kind="ground", size=5.0, ticks=1)
    execute at @e[tag=weapons.struck] positioned ~ ~1 ~:
        vfx("cross", "wind", size=1.8)
    playsound minecraft:entity.player.attack.sweep player @a ~ ~ ~ 0.9 1.2
    execute at @e[tag=weapons.struck, sort=nearest, limit=1]:
        impact("cut", 1)

# ------------------------------------------------------------------ Rising Cut
ability("gladius", "rising_cut")
ALOFT = mark("aloft", each="weapons:ability/gladius/rising_cut/falling")

function weapons:ability/gladius/rising_cut/start:
    begin("gladius_rising")

function weapons:ability/gladius/rising_cut/hit:
    function weapons:move/gladius/arc
    hit(RISING_FACTOR)
    brand(ALOFT, RISING_AIR)
    efficiency()
    execute as @e[tag=weapons.struck] at @s:
        shove(0, RISING_LIFT, efficient=True)
    execute positioned ~ ~1.1 ~:
        vfx("slash", "wind", kind="ground", size=5.0, bank=90, flip=True, ticks=1)
    execute at @e[tag=weapons.struck]:
        vfx("pillar", "wind", kind="stand", size=1.0, frames=(3, 4, 5), ticks=2)
    playsound minecraft:entity.player.attack.sweep player @a ~ ~ ~ 0.9 1.5
    execute at @e[tag=weapons.struck, sort=nearest, limit=1]:
        impact("cut", 1)

# as an enemy thrown up, every tick: back on the ground after its first ticks, it is in the
# air no more
function weapons:ability/gladius/rising_cut/falling:
    execute if score @s ALOFT matches ..(RISING_AIR - 5) if data entity @s {OnGround: 1b} run scoreboard players set @s ALOFT 1

# as an enemy in the air about to take a hit
hook("mark_hit", "weapons:ability/gladius/rising_cut/juggle", ALOFT)

function weapons:ability/gladius/rising_cut/juggle:
    make_crit()

# ================================================================== ultimates
# Cast with the node they need to be the ultimate in use and a full super (module
# weapons:abilities ultimate). What each does (as the player, at their position):
#   Bladestorm      held (4 s at most): a spin; every BLADESTORM_EVERY ticks 60% to every enemy
#                   within 4 blocks. The player walks as they like
#   Avenging Wrath  for 10 s each sweep of the player (an attack) that hits calls a bolt of light
#                   on every enemy it hit: 60% more to it, and 2% of the max health healed for
#                   each bolt
#   Hundred Cuts    for 2 s, every CUTS_EVERY ticks (8 times) 50% to every enemy within 6
#                   blocks; meanwhile nothing hurts the player
from weapons:abilities import channel, hold, ultimate

# ------------------------------------------------------------------ Bladestorm
ultimate("gladius", "bladestorm")
BLADESTORM_LIMIT = 80
BLADESTORM_EVERY = 7  # three times a second
BLADESTORM_REACH = 4
BLADESTORM_FACTOR = 600
BLADESTORM = channel("weapons:ability/gladius/bladestorm/each", "weapons:ability/gladius/bladestorm/release", BLADESTORM_LIMIT, keep="time")

function weapons:ability/gladius/bladestorm/start:
    hold(BLADESTORM)
    begin("gladius_storm_spin")
    playsound minecraft:item.trident.riptide_3 player @a ~ ~ ~ 0.7 1.4
    impact("roar", 3)

# every tick it is held: a cut all around every BLADESTORM_EVERY ticks, the first at once
function weapons:ability/gladius/bladestorm/each:
    scoreboard players set @s weapons.busy 2
    scoreboard players operation #t weapons.calc = @s weapons.channel_t
    scoreboard players set #n weapons.calc BLADESTORM_EVERY
    scoreboard players operation #t weapons.calc %= #n weapons.calc
    execute unless score #t weapons.calc matches 1 run return 0
    around(BLADESTORM_REACH)
    hit(BLADESTORM_FACTOR)
    vfx("spin", "fire", kind="ground", size=8.0, ticks=1, follow="owner", offset=(0.0, 1.0, 0.0))
    execute at @e[tag=weapons.struck] positioned ~ ~1 ~:
        vfx("spark", "fire", size=1.0)
    playsound minecraft:entity.player.attack.sweep player @a ~ ~ ~ 0.7 1.2
    impact("cut", 1, shake=0)

function weapons:ability/gladius/bladestorm/release:
    function weapons:move/finish

# ------------------------------------------------------------------ Avenging Wrath
ultimate("gladius", "avenging_wrath")
WRATH_TICKS = 200
WRATH_FACTOR = 600
WRATH_HEAL = 2  # percent of the max health for each bolt
WRATH = timer("wrath")  # ticks the wrath still lasts

function weapons:ability/gladius/avenging_wrath/start:
    begin("gladius_wrath")

function weapons:ability/gladius/avenging_wrath/rise:
    scoreboard players set @s WRATH WRATH_TICKS
    clear("weapons.wrath")
    vfx("sigil", "gold", kind="ground", size=3.0, frames=(3,), life=WRATH_TICKS, spin=6, follow="owner", offset=(0.0, 0.06, 0.0), label="weapons.wrath")
    sky_beam("gold", 2.0, 40.0)
    playsound minecraft:block.beacon.activate player @a ~ ~ ~ 1 1.4
    impact("holy", 3)

# after a sweep that hit: a bolt of light on every enemy it hit
hook("swing", "weapons:ability/gladius/avenging_wrath/bolts", WRATH)

function weapons:ability/gladius/avenging_wrath/bolts:
    execute unless score #s.count weapons.calc matches 1.. run return 0
    tag @e[tag=weapons.struck] add weapons.target
    hit(WRATH_FACTOR)
    scoreboard players set #delta weapons.calc (WRATH_HEAL * 20)
    scoreboard players operation #delta weapons.calc *= #s.count weapons.calc
    function weapons:ability/efficiency/own/delta
    function weapons:health/heal
    execute at @e[tag=weapons.struck]:
        sky_beam("gold", 1.0)
    execute positioned ~ ~1 ~:
        vfx("heal", "gold", size=1.2)
    playsound minecraft:entity.lightning_bolt.impact player @a ~ ~ ~ 0.3 1.8
    execute at @e[tag=weapons.struck, sort=nearest, limit=1]:
        impact("holy", 1)

# ------------------------------------------------------------------ Hundred Cuts
ultimate("gladius", "hundred_cuts")
CUTS_TICKS = 40
CUTS_EVERY = 5  # 8 times in 2 s
CUTS_REACH = 6
CUTS_FACTOR = 500
CUTS = timer("cuts", each="weapons:ability/gladius/hundred_cuts/each")  # ticks the storm of cuts still lasts

function weapons:ability/gladius/hundred_cuts/start:
    begin("gladius_cuts")
    scoreboard players set @s CUTS CUTS_TICKS
    vfx("puff", "wind", size=3.0)
    playsound minecraft:item.trident.riptide_2 player @a ~ ~ ~ 0.8 1.8
    impact("roar", 3)

# every tick of the storm: the cuts every CUTS_EVERY ticks, the first at once
function weapons:ability/gladius/hundred_cuts/each:
    particle minecraft:sweep_attack ~ ~1 ~ 2.5 0.6 2.5 0 2
    scoreboard players operation #t weapons.calc = @s CUTS
    scoreboard players set #n weapons.calc CUTS_EVERY
    scoreboard players operation #t weapons.calc %= #n weapons.calc
    execute unless score #t weapons.calc matches 0 run return 0
    around(CUTS_REACH)
    hit(CUTS_FACTOR)
    vfx("spin", "wind", kind="ground", size=12.0, ticks=1, follow="owner", offset=(0.0, 1.0, 0.0))
    execute at @e[tag=weapons.struck] positioned ~ ~1 ~:
        vfx("cross", "wind", size=1.5)
    playsound minecraft:entity.player.attack.sweep player @a ~ ~ ~ 0.6 1.6
    impact("cut", 1, shake=0)

# as the player about to be hurt during the storm: nothing
hook("hurt", "weapons:ability/gladius/hundred_cuts/untouched", CUTS)

function weapons:ability/gladius/hundred_cuts/untouched:
    scoreboard players set #damage weapons.calc 0

# ================================================================== sub effects, keystones, passives
# What the other nodes of the tree do (landryl/nodes.py): a module for each style
from weapons:nodes/gladius_vanguard import make_vanguard
from weapons:nodes/gladius_crusader import make_crusader
from weapons:nodes/gladius_bladedancer import make_bladedancer

make_vanguard()
make_crusader()
make_bladedancer()

panel("gladius")
