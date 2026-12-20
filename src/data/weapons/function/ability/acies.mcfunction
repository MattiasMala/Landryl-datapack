# Acies abilities (definitions/tree_acies.bolt, docs/spells). This function is the test panel
# of the category: its abilities, each cast by a click.
# What each ability does (as the player, at their position; moves and their ticks: landryl/moves.py):
#   Puncture         a stab for 180%, always a critical hit
#   Whirling Blades  a dash of 6 blocks (flat ground); each enemy within WHIRL_REACH of it takes 120%, once
#   Eviscerate       a stab for 150%, up to 450% by the health the enemy has lost
#   Blade Flurry     held: stabs (FLURRY_FACTOR: a stab of the weapon), the wait between two
#                    going from FLURRY_GAP ticks down to FLURRY_MIN; let go (or after
#                    FLURRY_LIMIT ticks), one hit of half a stab for each stab made
#   Riposte          for 1.5 s the next hit from the front does nothing, and an attacker within
#                    RIPOSTE_REACH blocks takes a critical hit for 250%
#   Fan of Knives    5 knives in a fan, 80% each to the first enemy met
#   Shadowstep       behind the enemy looked at within 10 blocks; the next attack that hits
#                    (within SHADOWSTEP_TICKS) deals 150%
#   Shadow Double    an image of the player for 6 s: the enemies within DOUBLE_LURE blocks
#                    turn on it. It fights like an ally: with an enemy within DOUBLE_SEEK it
#                    walks to the nearest one (at DOUBLE_STEP blocks a tick, through free
#                    space only) and in reach stabs it at the rhythm of the main attack, each
#                    stab a hit of its owner at DOUBLE_FACTOR; with nobody near it follows
#                    its owner. It copies each stab of its owner for 40% on the enemy nearest
#                    to it, and when its owner starts an ability or an ultimate of this tree
#                    it does the same from where it stands, turned to the enemy nearest to it
#                    or, with none, the way its owner looks, every hit of it at DOUBLE_FACTOR,
#                    its effects the player's own in the shadow palette (the double repeats,
#                    end of this file)
#   Umbral Blades    for 6 s (longer with Spell Duration) the enemies within 2 blocks take 30%
#                    twice a second
# The numbers the texts do not give are choices to tune.
from weapons:abilities import ability, around, begin, boost, channel, counter, hit, hold, hook, kind, lasting, launch, look, panel, reach, shot, spawn, timer
from weapons:abilities import CAST, nearest, thing_hit
from weapons:vfx import dress, vfx
from weapons:impact import impact
from weapons:moves import image_plays
from landryl.combat import cooldown_ticks
from landryl.terrain import SETTLE_DEPTH
from weapons:terrain import sight

PUNCTURE_FACTOR = 1800
WHIRL_FACTOR = 1200
WHIRL_REACH = 2  # blocks around the dashing player
EVISCERATE_FACTOR = 1500
EVISCERATE_MORE = 3000  # added for an enemy with no health left; in proportion before
FLURRY_FACTOR = 1000
FLURRY_ECHO = FLURRY_FACTOR // 2
FLURRY_GAP = 6
FLURRY_MIN = 3  # the stab of the flurry lands on its third tick
FLURRY_LIMIT = 60
RIPOSTE_TICKS = 30
RIPOSTE_FACTOR = 2500
RIPOSTE_REACH = 4
FAN_FACTOR = 800
FAN_ANGLE = 12  # degrees between two knives
FAN_LIFE = 10  # ticks of flight: 20 blocks
SHADOWSTEP_RANGE = 10
SHADOWSTEP_FACTOR = 1500
SHADOWSTEP_TICKS = 100
DOUBLE_TICKS = 120
DOUBLE_FACTOR = 400
DOUBLE_LURE = 8
DOUBLE_REACH = 3
DOUBLE_SEEK = 8  # blocks around the double in which it seeks an enemy to fight
DOUBLE_STEP = 0.25  # blocks a tick the double walks: about the speed of a player
DOUBLE_NEAR = 3  # blocks of its owner the double stays within when there is nothing to fight
DOUBLE_LEASH = 16  # blocks behind its owner after which the double is put back at their side
DOUBLE_RIDE = 1.8  # blocks above the double's feet a display that rides it sits: the mannequin's passenger attachment point, read from the game's own entity dimensions
DOUBLE_DASH_TICKS = 6  # ticks the double's Whirling Blades dash lasts, one block a tick
UMBRAL_TICKS = 120
UMBRAL_EVERY = 10
UMBRAL_FACTOR = 300
UMBRAL_REACH = 2

# ------------------------------------------------------------------ Puncture
ability("acies", "puncture")


# The picture of Puncture (as who stabs, at their position, facing the stab): the deep thrust
# from the eyes, the burst on who it struck, the sound and the blow. The player and their
# double draw the same, each in its palette.
def puncture_fx(palette):
    execute anchored eyes positioned ^-0.15 ^-0.25 ^0.4:
        vfx("thrust", palette, kind="beam", size=0.5, length=3.0, ticks=1)
    execute at @e[tag=weapons.struck] positioned ~ ~1 ~:
        vfx("burst", palette, size=1.6)
    playsound minecraft:entity.player.attack.crit player @a ~ ~ ~ 0.9 1.2
    execute at @e[tag=weapons.struck, sort=nearest, limit=1]:
        impact("thrust", 1)


function weapons:ability/acies/puncture/start:
    begin("acies_puncture")

function weapons:ability/acies/puncture/hit:
    reach("single_3")
    scoreboard players set #force_crit weapons.calc 1
    hit(PUNCTURE_FACTOR)
    puncture_fx("blood")

# ------------------------------------------------------------------ Whirling Blades
ability("acies", "whirling_blades")
WHIRL_CUT = counter("whirl_cut")  # on an enemy: the weapons.pid of the player whose dash cut it


# The spin of the dash: on the player it follows them, on the double it rides it at the same
# height of the body. The flipped spin closes the dash and brings no sound of its own.
def whirl_spin_fx(palette, spin_follow, spin_offset, flip=False):
    vfx("spin", palette, kind="ground", size=4.0, ticks=1, follow=spin_follow, offset=spin_offset, flip=flip)
    if not flip:
        playsound minecraft:entity.player.attack.sweep player @a ~ ~ ~ 0.8 1.4


# The picture of one cut of the dash: the cross on who it struck, the sound and the blow.
def whirl_cut_fx(palette):
    execute at @e[tag=weapons.struck] positioned ~ ~1 ~:
        vfx("cross", palette, size=1.5)
    playsound minecraft:entity.player.attack.sweep player @a ~ ~ ~ 0.6 1.7
    execute at @e[tag=weapons.struck, sort=nearest, limit=1]:
        impact("cut", 1, shake=0)


function weapons:ability/acies/whirling_blades/start:
    begin("acies_whirl")

function weapons:ability/acies/whirling_blades/go:
    launch("dash_6@")
    scoreboard players operation #me weapons.calc = @s weapons.pid
    execute as @e[distance=..32, type=!#weapons:not_target, type=!player] if score @s WHIRL_CUT = #me weapons.calc run scoreboard players set @s WHIRL_CUT 0
    whirl_spin_fx("blood", "owner", (0.0, 1.0, 0.0))

# every tick of the dash: the enemies around that this dash has not cut yet
function weapons:ability/acies/whirling_blades/cut:
    scoreboard players operation #me weapons.calc = @s weapons.pid
    execute as @e[distance=..(WHIRL_REACH), type=!#weapons:not_target, type=!player] unless score @s WHIRL_CUT = #me weapons.calc run tag @s add weapons.target
    sight()
    execute unless entity @e[tag=weapons.target] run return 0
    scoreboard players operation @e[tag=weapons.target] WHIRL_CUT = #me weapons.calc
    hit(WHIRL_FACTOR)
    whirl_cut_fx("blood")

function weapons:ability/acies/whirling_blades/done:
    whirl_spin_fx("blood", "owner", (0.0, 1.0, 0.0), flip=True)

# ------------------------------------------------------------------ Eviscerate
ability("acies", "eviscerate")


# The picture of Eviscerate: the large cross and the burst on who it struck, the sound and
# the blow.
def eviscerate_fx(palette):
    execute at @e[tag=weapons.struck] positioned ~ ~1 ~:
        vfx("cross", palette, size=2.4)
        vfx("burst", palette, size=1.8)
    playsound minecraft:entity.player.attack.crit player @a ~ ~ ~ 0.9 0.7
    execute at @e[tag=weapons.struck, sort=nearest, limit=1]:
        impact("thrust", 2)


function weapons:ability/acies/eviscerate/start:
    begin("acies_eviscerate")

function weapons:ability/acies/eviscerate/hit:
    reach("single_3")
    scoreboard players set #missing weapons.calc 0
    execute as @e[tag=weapons.target, limit=1] run function weapons:ability/acies/eviscerate/missing
    scoreboard players set #s.factor weapons.calc EVISCERATE_MORE
    scoreboard players operation #s.factor weapons.calc *= #missing weapons.calc
    scoreboard players operation #s.factor weapons.calc /= #thousand weapons.calc
    scoreboard players add #s.factor weapons.calc EVISCERATE_FACTOR
    function weapons:combat/strike
    eviscerate_fx("blood")

# as the enemy: #missing, the thousandths of its health it has lost
function weapons:ability/acies/eviscerate/missing:
    execute store result score #hp weapons.calc run data get entity @s Health 1000
    execute store result score #full weapons.calc run attribute @s minecraft:max_health get 1
    execute if score #full weapons.calc matches ..0 run return 0
    scoreboard players operation #hp weapons.calc /= #full weapons.calc
    scoreboard players set #missing weapons.calc 1000
    scoreboard players operation #missing weapons.calc -= #hp weapons.calc
    execute if score #missing weapons.calc matches ..-1 run scoreboard players set #missing weapons.calc 0

# ------------------------------------------------------------------ Blade Flurry
ability("acies", "blade_flurry")
FLURRY = counter("flurry")  # stabs of the flurry in progress
FLURRY_WAIT = counter("flurry_wait")  # ticks before its next stab
FLURRY_CHANNEL = channel("weapons:ability/acies/blade_flurry/each", "weapons:ability/acies/blade_flurry/release", FLURRY_LIMIT)


# The picture of one stab of the flurry (as who stabs, facing the stab): the thin needle from
# the eyes and the sound.
def flurry_stab_fx(palette):
    execute anchored eyes positioned ^ ^-0.3 ^0.5:
        vfx("thrust", palette, kind="beam", size=0.35, length=2.6, ticks=1)
    playsound minecraft:entity.player.attack.weak player @a ~ ~ ~ 0.6 1.8


# The picture of the flurry let go: the burst and the cross on who it struck, the sound and
# the blow.
def flurry_release_fx(palette):
    execute at @e[tag=weapons.struck] positioned ~ ~1 ~:
        vfx("burst", palette, size=2.2)
        vfx("cross", palette, size=1.8)
    playsound minecraft:entity.player.attack.crit player @a ~ ~ ~ 0.9 1.4
    execute at @e[tag=weapons.struck, sort=nearest, limit=1]:
        impact("thrust", 2)


function weapons:ability/acies/blade_flurry/start:
    scoreboard players set @s FLURRY 0
    scoreboard players set @s FLURRY_WAIT 0
    hold(FLURRY_CHANNEL)

# every tick it is held: the next stab when its wait is over, with one hand then the other
function weapons:ability/acies/blade_flurry/each:
    execute if score @s FLURRY_WAIT matches 1.. run scoreboard players remove @s FLURRY_WAIT 1
    execute if score @s FLURRY_WAIT matches 1.. run return 0
    execute if score @s weapons.busy matches 1.. run return 0
    scoreboard players set @s FLURRY_WAIT FLURRY_GAP
    scoreboard players operation @s FLURRY_WAIT -= @s FLURRY
    execute if score @s FLURRY_WAIT matches ..(FLURRY_MIN - 1) run scoreboard players set @s FLURRY_WAIT FLURRY_MIN
    scoreboard players add @s FLURRY 1
    scoreboard players operation #n weapons.calc = @s FLURRY
    scoreboard players set #t weapons.calc 2
    scoreboard players operation #n weapons.calc %= #t weapons.calc
    execute if score #n weapons.calc matches 0 run return run function weapons:ability/acies/blade_flurry/left
    begin("acies_flurry")

function weapons:ability/acies/blade_flurry/left:
    begin("acies_flurry_left")

function weapons:ability/acies/blade_flurry/stab:
    reach("single_3")
    hit(FLURRY_FACTOR)
    flurry_stab_fx("gold")
    # the double stabs along, even with nobody in its reach (weapons.a.double: a double
    # stands; Shadow Double below)
    execute if score @s weapons.a.double matches 1.. run function weapons:ability/acies/shadow_double/flurry_stab

# let go: every stab of the flurry again, as one hit
function weapons:ability/acies/blade_flurry/release:
    execute if score @s FLURRY matches ..0 run return 0
    reach("single_3")
    scoreboard players set #s.factor weapons.calc FLURRY_ECHO
    scoreboard players operation #s.factor weapons.calc *= @s FLURRY
    function weapons:combat/strike
    scoreboard players operation #flurry.n weapons.calc = @s FLURRY
    scoreboard players set @s FLURRY 0
    flurry_release_fx("gold")
    # the double's flurry lands again too (weapons.a.double: a double stands; Shadow Double below)
    execute if score @s weapons.a.double matches 1.. run function weapons:ability/acies/shadow_double/flurry_echo

# ------------------------------------------------------------------ Riposte
ability("acies", "riposte")
RIPOSTE = timer("riposte")  # ticks the parry is still up


# The picture of the stance: the shield raised in front of the body for the time of the
# parry. On the player it turns with them; on the double it rides it at the same height.
def riposte_stance_fx(palette, stance_follow, stance_offset, stance_label):
    vfx("shield", palette, kind="wall", size=1.3, frames=(0, 1, 2, 1, 2, 1, 2, 1, 2, 1), ticks=3, follow=stance_follow, level=True, offset=stance_offset, label=stance_label)
    playsound minecraft:item.armor.equip_iron player @a ~ ~ ~ 0.8 1.4


# The picture of the answer (as who answers, facing the enemy): the shield closing, the burst
# on who it struck, the sound and the blow.
def riposte_answer_fx(palette):
    execute rotated ~ 0 positioned ^ ^1.3 ^1:
        vfx("shield", palette, kind="wall", size=1.5, frames=(3,), ticks=4, level=True)
    execute at @e[tag=weapons.struck] positioned ~ ~1 ~:
        vfx("burst", palette, size=2.0)
    playsound minecraft:item.shield.block player @a ~ ~ ~ 0.9 1.2
    execute at @e[tag=weapons.struck, sort=nearest, limit=1]:
        impact("cut", 2)


function weapons:ability/acies/riposte/start:
    scoreboard players set @s RIPOSTE RIPOSTE_TICKS
    begin("acies_parry")
    riposte_stance_fx("gold", "turn", (0.0, 1.3, 1.0), "weapons.parry")

# every tick of the parry: the blade comes down when its time is over
function weapons:ability/acies/riposte/guarding:
    execute unless score @s RIPOSTE matches 1.. run function weapons:move/finish

# as the player about to lose #damage health while the parry is up: a hit from the front does
# nothing, and the attacker takes the answer when it is in reach
hook("hurt", "weapons:ability/acies/riposte/parry", RIPOSTE)

function weapons:ability/acies/riposte/parry:
    execute unless function weapons:ability/front run return 0
    scoreboard players set #damage weapons.calc 0
    scoreboard players set @s RIPOSTE 0
    scoreboard players operation #owner weapons.calc = @s weapons.pid
    execute as @e[type=minecraft:item_display, tag=weapons.parry] if score @s weapons.vfx.owner = #owner weapons.calc run kill @s
    execute on attacker if entity @s[distance=..(RIPOSTE_REACH), type=!#weapons:not_target, type=!player] run tag @s add weapons.target
    scoreboard players set #force_crit weapons.calc 1
    execute facing entity @e[tag=weapons.target, limit=1] feet:
        hit(RIPOSTE_FACTOR)
    riposte_answer_fx("gold")
    begin("acies_riposte")

# ------------------------------------------------------------------ Fan of Knives
ability("acies", "fan_of_knives")


# The fan itself (as who throws, at their position, facing the throw): the five knives, the
# sound and the blow of the throw.
def fan_fx(palette):
    for fan_knife in range(-2, 3):
        shot(fan_knife * FAN_ANGLE, 0, "knife", palette, kind="beam", size=0.5, glide=True, forever=True)
    playsound minecraft:item.trident.throw player @a ~ ~ ~ 0.8 1.5
    impact("shot", 1)


function weapons:ability/acies/fan_of_knives/start:
    begin("acies_fan")

function weapons:ability/acies/fan_of_knives/throw:
    function weapons:combat/payload
    scoreboard players set #s.factor weapons.calc FAN_FACTOR
    function weapons:move/scale
    scoreboard players set #p.life weapons.calc FAN_LIFE
    fan_fx("gold")

# ------------------------------------------------------------------ Shadowstep
ability("acies", "shadowstep")
SHADOWSTEP = timer("shadowstep")  # ticks the next attack is still stronger


# The smoke of the step, where it leaves and where it lands.
def step_puff_fx(palette):
    vfx("puff", palette, size=2.2)


function weapons:ability/acies/shadowstep/start:
    look(SHADOWSTEP_RANGE)
    execute unless entity @e[tag=weapons.aim] run return run function weapons:ability/acies/shadowstep/none
    function weapons:move/behind
    execute unless score #way weapons.calc matches 1 run return run function weapons:ability/acies/shadowstep/none
    execute positioned ~ ~1 ~:
        step_puff_fx("shadow")
    execute at @s positioned ~ ~1 ~:
        step_puff_fx("shadow")
    function weapons:node/acies/one_by_one/stepped
    function weapons:ability/look/done
    scoreboard players set @s SHADOWSTEP SHADOWSTEP_TICKS
    playsound minecraft:entity.enderman.teleport player @a ~ ~ ~ 0.5 1.6
    execute at @s:
        impact("dark", 1, shake=0)

# nobody looked at, or no free way for a body to the spot behind the enemy: the sound of a
# refusal, and the cost comes back
function weapons:ability/acies/shadowstep/none:
    function weapons:ability/look/done
    playsound minecraft:block.fire.extinguish player @s ~ ~ ~ 0.4 1.6
    function weapons:ability/refund

# as the player whose attack is about to hit while the step is fresh
hook("empower", "weapons:ability/acies/shadowstep/strike", SHADOWSTEP)

function weapons:ability/acies/shadowstep/strike:
    execute unless entity @e[tag=weapons.target] run return 0
    # 50% more; what it adds grows with Spell Efficiency (module weapons:abilities boost)
    boost(SHADOWSTEP_FACTOR)
    scoreboard players operation #s.factor weapons.calc *= #boost weapons.calc
    scoreboard players operation #s.factor weapons.calc /= #thousand weapons.calc
    scoreboard players set @s SHADOWSTEP 0
    execute at @e[tag=weapons.target, limit=1] positioned ~ ~1 ~:
        vfx("cross", "shadow", size=1.6)

# ------------------------------------------------------------------ Shadow Double
ability("acies", "shadow_double")
DOUBLE = timer("double")  # ticks a double of the player still stands
LURED = counter("lured")  # on an enemy: the number of the double it turned on last
IMAGE_FACTOR = counter("image_factor")  # on an image that fights (the double, a shadow of Echo of Night): thousandths of its owner's hit its stabs deal
IMAGE_WAIT = counter("image_wait")  # on an image that fights: ticks before its next stab of its own
DOUBLE_ACTING = counter("double_acting")  # on the player: 1 while a hit of theirs is their double's (hook payload marks the hit)
DOUBLE_STEPPED = counter("double_stepped")  # on the double: 1 while its next stab carries its Shadowstep
DOUBLE_SPREE = counter("double_spree")  # on the double: ticks its Killing Spree still lasts
DOUBLE_SPREE_CUT = counter("double_spree_cut")  # on an enemy: the number of the double whose spree stabbed it this round
DOUBLE_SPREE_LAST = counter("double_spree_last")  # on an enemy: the number of the double whose spree stabbed it last
DOUBLE_UMBRAL = counter("double_umbral")  # on the double: ticks its blades of shadow still circle
DOUBLE_WHIRL = counter("double_whirl")  # on an enemy: the number of the double whose dash cut it
DOUBLE_DASH = counter("double_dash")  # on the double: ticks its Whirling Blades dash still lasts
DOUBLE_RIPOSTE = counter("double_riposte")  # on the double: ticks its Riposte stance still stands
DOUBLE_KIND = kind("acies/double", tick="weapons:ability/acies/shadow_double/tick", end="weapons:ability/acies/shadow_double/gone", setup="weapons:ability/acies/shadow_double/setup", entity="minecraft:mannequin", lasting=True)

function weapons:ability/acies/shadow_double/start:
    begin("acies_double")

# one double at a time: the old one goes, with the same puff as when its time is over
function weapons:ability/acies/shadow_double/leave:
    scoreboard players operation #owner weapons.calc = @s weapons.pid
    execute as @e[type=minecraft:mannequin, tag=weapons.double] if score @s weapons.t.owner = #owner weapons.calc at @s run function weapons:ability/acies/shadow_double/gone
    execute as @e[type=minecraft:mannequin, tag=weapons.double] if score @s weapons.t.owner = #owner weapons.calc run function weapons:ability/thing/remove
    spawn(DOUBLE_KIND, DOUBLE_TICKS)
    # the player counts the life of the double as it was given (longer with Spell Duration)
    scoreboard players operation @s DOUBLE = #t.life weapons.calc
    execute positioned ~ ~1 ~:
        vfx("puff", "shadow", size=2.4)
    playsound minecraft:entity.illusioner.mirror_move player @a ~ ~ ~ 0.8 0.9
    impact("dark", 1, shake=0)

# as the new double (a mannequin where the player stands): the image of its owner
function weapons:ability/acies/shadow_double/setup:
    tag @s add weapons.double
    function weapons:ability/thing/image
    scoreboard players set @s IMAGE_FACTOR DOUBLE_FACTOR
    scoreboard players set @s IMAGE_WAIT 0
    scoreboard players set @s DOUBLE_STEPPED 0
    scoreboard players set @s DOUBLE_SPREE 0
    scoreboard players set @s DOUBLE_UMBRAL 0
    scoreboard players set @s DOUBLE_DASH 0
    scoreboard players set @s DOUBLE_RIPOSTE 0

# every tick: twice a second the enemies near turn on it; its blades of shadow circle; its
# dash, its stance and its Killing Spree go on instead of its own fighting (the double
# repeats, end of this file); then it fights on its own
function weapons:ability/acies/shadow_double/tick:
    particle minecraft:smoke ~ ~1 ~ 0.25 0.5 0.25 0.01 2
    scoreboard players operation #t weapons.calc = @s weapons.t.age
    scoreboard players set #n weapons.calc 10
    scoreboard players operation #t weapons.calc %= #n weapons.calc
    execute if score #t weapons.calc matches 1 run function weapons:ability/acies/shadow_double/lure
    execute if score @s DOUBLE_UMBRAL matches 1.. run function weapons:ability/acies/shadow_double/umbral
    execute if score @s DOUBLE_DASH matches 1.. run return run function weapons:ability/acies/shadow_double/dash
    execute if score @s DOUBLE_RIPOSTE matches 1.. run return run function weapons:ability/acies/shadow_double/guard
    execute if score @s DOUBLE_SPREE matches 1.. run return run function weapons:ability/acies/shadow_double/spree
    function weapons:ability/acies/shadow_double/fight

# twice a second: the enemies near that have not turned on this double yet do
function weapons:ability/acies/shadow_double/lure:
    scoreboard players operation #lure weapons.calc = @s weapons.t.a
    tag @s add weapons.luring
    execute as @e[distance=..(DOUBLE_LURE), type=!#weapons:not_target, type=!player, type=!minecraft:armor_stand, tag=!weapons.companion] unless score @s LURED = #lure weapons.calc run function weapons:ability/acies/shadow_double/drawn
    tag @s remove weapons.luring

# as an enemy near a double: a hit of no damage from it, and the enemy turns on it
function weapons:ability/acies/shadow_double/drawn:
    scoreboard players operation @s LURED = #lure weapons.calc
    damage @s 0 weapons:taunt by @e[type=minecraft:mannequin, tag=weapons.luring, limit=1]

function weapons:ability/acies/shadow_double/gone:
    execute positioned ~ ~1 ~:
        vfx("puff", "shadow", size=2.4)

# as an image that fights (the double, a shadow of Echo of Night), at its position, every
# tick, its owner tagged weapons.master: the wait before its next stab passes; with an enemy
# within DOUBLE_SEEK it walks to the nearest one and stabs it in reach, with none it stays
# by its owner
function weapons:ability/acies/shadow_double/fight:
    execute if score @s IMAGE_WAIT matches 1.. run scoreboard players remove @s IMAGE_WAIT 1
    nearest(DOUBLE_SEEK, "weapons.prey")
    execute unless entity @e[tag=weapons.prey] run return run function weapons:ability/acies/shadow_double/heel
    execute if entity @e[tag=weapons.prey, distance=..(DOUBLE_REACH)] run function weapons:ability/acies/shadow_double/jab
    execute unless entity @e[tag=weapons.prey, distance=..(DOUBLE_REACH)] facing entity @e[tag=weapons.prey, limit=1] feet rotated ~ 0 run function weapons:ability/acies/shadow_double/walk
    tag @e[tag=weapons.prey] remove weapons.prey

# no enemy near: the image stays within DOUBLE_NEAR blocks of its owner, walking after them;
# left more than DOUBLE_LEASH behind, it is put back at their side
function weapons:ability/acies/shadow_double/heel:
    execute if entity @a[tag=weapons.master, distance=..(DOUBLE_NEAR)] run return 0
    execute if entity @a[tag=weapons.master, distance=(DOUBLE_LEASH)..] at @a[tag=weapons.master, limit=1] run return run function weapons:ability/acies/shadow_double/rejoin
    execute facing entity @a[tag=weapons.master, limit=1] feet rotated ~ 0 run function weapons:ability/acies/shadow_double/walk

# as the image, the position and rotation of its owner: put back at their side
function weapons:ability/acies/shadow_double/rejoin:
    execute at @s positioned ~ ~1 ~ run particle minecraft:smoke ~ ~ ~ 0.2 0.4 0.2 0.01 6
    execute rotated ~ 0 positioned ^1 ^ ^-0.5 if block ~ ~ ~ #weapons:passable if block ~ ~1 ~ #weapons:passable run tp @s ~ ~ ~ ~ ~
    execute unless entity @s[distance=..1.5] run tp @s ~ ~ ~ ~ ~
    execute at @s positioned ~ ~1 ~ run particle minecraft:smoke ~ ~ ~ 0.2 0.4 0.2 0.01 6

# one step of its walk (as the image, turned to its goal): DOUBLE_STEP blocks ahead through
# free space, up one block onto a step; a wall two blocks high stops it
function weapons:ability/acies/shadow_double/walk:
    execute positioned ^ ^ ^DOUBLE_STEP if block ~ ~ ~ #weapons:passable if block ~ ~1 ~ #weapons:passable run return run function weapons:ability/acies/shadow_double/stride
    execute if block ~ ~2 ~ #weapons:passable positioned ^ ^1 ^DOUBLE_STEP if block ~ ~ ~ #weapons:passable if block ~ ~1 ~ #weapons:passable run tp @s ~ ~ ~ ~ ~

# as the image, the context at the free spot one step ahead: the step, then onto the ground
# under it (SETTLE_DEPTH blocks at most, weapons:terrain/ground)
function weapons:ability/acies/shadow_double/stride:
    tp @s ~ ~ ~ ~ ~
    scoreboard players set #drop weapons.calc SETTLE_DEPTH
    execute at @s run function weapons:terrain/ground

# an enemy in reach: a stab of its own, at the rhythm of its owner's main attack
function weapons:ability/acies/shadow_double/jab:
    execute if score @s IMAGE_WAIT matches 1.. run return 0
    tag @s add weapons.copying
    tag @e[tag=weapons.prey, limit=1] add weapons.target
    execute as @a[tag=weapons.master, limit=1] at @e[tag=weapons.copying, limit=1] facing entity @e[tag=weapons.prey, limit=1] feet run function weapons:ability/acies/shadow_double/stab
    tag @s remove weapons.copying

# after a stab of the player (weapons:move/acies/attack): the double stabs the enemy nearest to it
hook("stab", "weapons:ability/acies/shadow_double/copy", DOUBLE)

function weapons:ability/acies/shadow_double/copy:
    scoreboard players operation #owner weapons.calc = @s weapons.pid
    execute as @e[type=minecraft:mannequin, tag=weapons.double] if score @s weapons.t.owner = #owner weapons.calc run tag @s add weapons.copying
    execute at @e[tag=weapons.copying, limit=1]:
        nearest(DOUBLE_REACH, "weapons.target")
    execute at @e[tag=weapons.copying, limit=1] facing entity @e[tag=weapons.target, limit=1] feet run function weapons:ability/acies/shadow_double/stab
    tag @e[tag=weapons.copying] remove weapons.copying

# as the player, at the image, facing the enemy it stabs: a hit of the player at the factor
# of the image (hook payload marks a hit of the double for the nodes), and the rhythm of the
# main attack passes before the image's next stab of its own. No picture of its own: each
# caller draws its own (the image's needle, the flurry's, the spree's). The image stabs as
# its owner does, weapon display and body (image_plays, with every repeat below as well)
function weapons:ability/acies/shadow_double/stab_hit:
    tp @e[tag=weapons.copying, limit=1] ~ ~ ~ ~ ~
    execute as @e[tag=weapons.copying, limit=1]:
        image_plays("acies_stab")
    function weapons:ability/acies/shadow_double/rhythm
    scoreboard players operation #s.factor weapons.calc = @e[tag=weapons.copying, limit=1] IMAGE_FACTOR
    execute if entity @e[tag=weapons.copying, tag=weapons.double, limit=1] run scoreboard players set @s DOUBLE_ACTING 1
    function weapons:combat/strike
    scoreboard players set @s DOUBLE_ACTING 0
    execute if score #s.count weapons.calc matches 1.. as @e[tag=weapons.copying, tag=weapons.double, limit=1] if score @s DOUBLE_STEPPED matches 1.. run function weapons:ability/acies/shadow_double/stepped

# the same, with the image's own needle: its stabs of its own and the copied main-attack stabs,
# at the pace of the main attack: hits of the main attack (#main, weapons:combat/payload)
function weapons:ability/acies/shadow_double/stab:
    scoreboard players set #main weapons.calc 1
    function weapons:ability/acies/shadow_double/stab_hit
    execute positioned ~ ~1.2 ~:
        vfx("thrust", "shadow", kind="beam", size=0.4, length=2.6, ticks=1)

# as the double, after the stab that carried its Shadowstep hit: the step is used up
function weapons:ability/acies/shadow_double/stepped:
    scoreboard players set @s DOUBLE_STEPPED 0
    scoreboard players set @s IMAGE_FACTOR DOUBLE_FACTOR

# as the player: the image tagged weapons.copying waits the time of their main attack before
# its next stab of its own (the tiers: weapons:move/cooldown)
function weapons:ability/acies/shadow_double/rhythm:
    scoreboard players operation #tier weapons.calc = @s weapons.speed_tier
    scoreboard players operation #tier weapons.calc += @s weapons.id.rawAttackSpeed
    execute if score #tier weapons.calc matches ..-1 run scoreboard players set #tier weapons.calc 0
    execute if score #tier weapons.calc matches (len(cooldown_ticks()) - 1).. run scoreboard players set #tier weapons.calc (len(cooldown_ticks()) - 1)
    for rhythm_tier, rhythm_ticks in enumerate(cooldown_ticks()):
        RHYTHM_TIER = rhythm_tier
        RHYTHM_TICKS = rhythm_ticks
        execute if score #tier weapons.calc matches (RHYTHM_TIER) run scoreboard players set @e[tag=weapons.copying] IMAGE_WAIT RHYTHM_TICKS

# as a player whose hit was just rolled (hook payload): whether it is a hit of their double
# (the nodes of the tree read #p.image: Echo of Night)
hook("payload", "weapons:ability/acies/shadow_double/mark_image")

function weapons:ability/acies/shadow_double/mark_image:
    scoreboard players set #p.image weapons.calc 0
    execute if score @s DOUBLE_ACTING matches 1.. run scoreboard players set #p.image weapons.calc 1

# ------------------------------------------------------------------ Umbral Blades
ability("acies", "umbral_blades")
UMBRAL = timer("umbral", each="weapons:ability/acies/umbral_blades/turn", end="weapons:ability/acies/umbral_blades/over")  # ticks the blades still circle


# How long the blades circle, for the player who casts: UMBRAL_TICKS × their Spell Duration
# (#t.life), whole cuts (UMBRAL_EVERY ticks each, one at least): the first cut is at once
def umbral_lasting():
    lasting(UMBRAL_TICKS)
    scoreboard players set #n weapons.calc UMBRAL_EVERY
    scoreboard players operation #t.life weapons.calc /= #n weapons.calc
    execute if score #t.life weapons.calc matches ..0 run scoreboard players set #t.life weapons.calc 1
    scoreboard players operation #t.life weapons.calc *= #n weapons.calc


# The blades of shadow: on the player they follow them, on the double they ride it at the
# same height of the body.
def umbral_raise_fx(palette, blades_follow, blades_offset, blades_label):
    vfx("blades", palette, kind="ground", size=4.6, frames=(0, 1), ticks=3, forever=True, spin=24, follow=blades_follow, offset=blades_offset, label=blades_label)
    playsound minecraft:item.trident.riptide_1 player @a ~ ~ ~ 0.5 1.7
    impact("dark", 1)


# The picture of one cut of the blades: a spark on each enemy cut, and the sound when one was.
def umbral_cut_fx(palette):
    execute at @e[tag=weapons.struck] positioned ~ ~1 ~:
        vfx("spark", palette, size=0.9)
    execute if score #s.count weapons.calc matches 1.. run playsound minecraft:entity.player.attack.sweep player @a ~ ~ ~ 0.4 1.8


function weapons:ability/acies/umbral_blades/start:
    begin("acies_umbral")

function weapons:ability/acies/umbral_blades/raise:
    umbral_lasting()
    scoreboard players operation @s UMBRAL = #t.life weapons.calc
    function weapons:ability/acies/umbral_blades/over
    umbral_raise_fx("shadow", "owner", (0.0, 0.9, 0.0), "weapons.umbral")

# the blades of the player go (a new cast, or the last tick of the old one)
function weapons:ability/acies/umbral_blades/over:
    scoreboard players operation #owner weapons.calc = @s weapons.pid
    execute as @e[type=minecraft:item_display, tag=weapons.umbral] if score @s weapons.vfx.owner = #owner weapons.calc run kill @s

# every tick the blades circle: a cut every UMBRAL_EVERY ticks, the first at once
function weapons:ability/acies/umbral_blades/turn:
    scoreboard players operation #t weapons.calc = @s UMBRAL
    scoreboard players set #n weapons.calc UMBRAL_EVERY
    scoreboard players operation #t weapons.calc %= #n weapons.calc
    execute if score #t weapons.calc matches 0 run function weapons:ability/acies/umbral_blades/cut

function weapons:ability/acies/umbral_blades/cut:
    around(UMBRAL_REACH)
    scoreboard players set #umbral.cut weapons.calc 1
    hit(UMBRAL_FACTOR)
    scoreboard players set #umbral.cut weapons.calc 0
    umbral_cut_fx("shadow")

# ================================================================== ultimates
# Cast with the node they need to be the ultimate in use and a full super (module
# weapons:abilities ultimate). What each does (as the player, at their position):
#   Death Sentence  the enemy looked at (SENTENCE_RANGE blocks at most) is marked for 8 s; when
#                   the mark ends it takes at once 40% of the damage its sentencer dealt it
#                   meanwhile (one hit of that amount)
#   Killing Spree   for 3 s, every SPREE_EVERY ticks: behind the nearest enemy within 8 blocks
#                   that this spree has not stabbed yet, and a stab for 100%; when every enemy
#                   near was stabbed, another round, never the same enemy twice in a row
#   Nightfall       darkness 8 blocks around where the player stands, for 8 s: twice a second
#                   the enemies in it that are after the player turn on the dark instead (a hit
#                   of no damage from a hidden mannequin at its centre); the first hit of the
#                   player on each enemy in it is a critical hit
from weapons:abilities import brand, enemy_near, icon, make_crit, mark, nearest, ultimate

# ------------------------------------------------------------------ Death Sentence
ultimate("acies", "death_sentence")
SENTENCE_RANGE = 20
SENTENCE_TICKS = 160
SENTENCE_SHARE = 400  # thousandths of the damage dealt meanwhile
SENTENCED = mark("sentenced", end="weapons:ability/acies/death_sentence/fall")
SENTENCED_BY = f"{SENTENCED}.by"
SENTENCE_SUM = counter("sentence_sum")  # on a sentenced enemy: the damage its sentencer dealt it meanwhile


# The picture of the sentence laid: the skull over the marked enemy (each icon name has a
# place of its own over it), the cross on it, the blow and the sound.
def sentence_mark_fx(palette, icon_name, target_label):
    execute as @e[tag=target_label, limit=1] at @s:
        icon("skull", palette, SENTENCE_TICKS, icon_name)
    execute at @e[tag=target_label, limit=1] positioned ~ ~1 ~:
        vfx("cross", palette, size=2.2)
    execute at @e[tag=target_label, limit=1]:
        impact("dark", 1, shake=0)
    playsound minecraft:entity.wither.ambient player @a ~ ~ ~ 0.6 1.6


# The picture of the sentence falling (as the enemy, at its position): the skull and the
# burst over it, and the blow.
def sentence_fall_fx(palette):
    execute positioned ~ ~1 ~:
        vfx("skull", palette, size=2.0)
        vfx("burst", palette, size=3.0)
    impact("dark", 3)


function weapons:ability/acies/death_sentence/start:
    begin("acies_sentence")

function weapons:ability/acies/death_sentence/mark:
    look(SENTENCE_RANGE)
    execute unless entity @e[tag=weapons.aim] run return run function weapons:ability/acies/death_sentence/none
    brand(SENTENCED, SENTENCE_TICKS, "weapons.aim")
    scoreboard players set @e[tag=weapons.aim] SENTENCE_SUM 0
    sentence_mark_fx("blood", "sentenced", "weapons.aim")
    function weapons:ability/look/done

function weapons:ability/acies/death_sentence/none:
    function weapons:ability/look/done
    playsound minecraft:block.fire.extinguish player @s ~ ~ ~ 0.4 1.6
    function weapons:ability/refund

# as a sentenced enemy after a hit: what its sentencer dealt is counted
hook("mark_after", "weapons:ability/acies/death_sentence/tally", SENTENCED)

function weapons:ability/acies/death_sentence/tally:
    execute unless score @s SENTENCED_BY = #p.owner weapons.calc run return 0
    scoreboard players operation @s SENTENCE_SUM += #dealt weapons.calc

# as the enemy, on the last tick of the mark: the share of what was counted, at once
function weapons:ability/acies/death_sentence/fall:
    scoreboard players operation #sentence weapons.calc = @s SENTENCE_SUM
    scoreboard players set @s SENTENCE_SUM 0
    scoreboard players set #t weapons.calc SENTENCE_SHARE
    scoreboard players operation #sentence weapons.calc *= #t weapons.calc
    scoreboard players operation #sentence weapons.calc /= #thousand weapons.calc
    execute if score #sentence weapons.calc matches ..0 run return 0
    tag @s add weapons.sentenced
    scoreboard players operation #owner weapons.calc = @s SENTENCED_BY
    execute as @a if score @s weapons.pid = #owner weapons.calc run function weapons:ability/acies/death_sentence/execute
    tag @s remove weapons.sentenced
    sentence_fall_fx("blood")

# as the sentencer: the hit of the sentence (the weapon's roll is not added)
function weapons:ability/acies/death_sentence/execute:
    tag @e[tag=weapons.sentenced] add weapons.target
    scoreboard players set #s.factor weapons.calc 0
    scoreboard players operation #s.add weapons.calc = #sentence weapons.calc
    function weapons:combat/strike

# ------------------------------------------------------------------ Killing Spree
ultimate("acies", "killing_spree")
SPREE_TICKS = 60
SPREE_EVERY = 6
SPREE_REACH = 8
SPREE_FACTOR = 1000
SPREE = timer("spree", each="weapons:ability/acies/killing_spree/each")  # ticks the spree still lasts
SPREE_CUT = counter("spree_cut")  # on an enemy: the weapons.pid of the player whose spree stabbed it this round
SPREE_LAST = counter("spree_last")  # on an enemy: the weapons.pid of the player whose spree stabbed it last


# The sound and the blow of the spree beginning, where it begins.
def spree_cast_fx():
    playsound minecraft:entity.illusioner.prepare_mirror player @a ~ ~ ~ 0.8 1.4
    impact("dark", 3)


# The smoke of one blink of the spree, at the spot left and at the spot reached.
def spree_blink_fx(palette):
    vfx("puff", palette, size=1.6)


# The picture of one stab of the spree: the cross on who it struck, the sound and the blow.
def spree_hit_fx(palette):
    execute at @e[tag=weapons.struck] positioned ~ ~1 ~:
        vfx("cross", palette, size=1.7)
    playsound minecraft:entity.player.attack.crit player @a ~ ~ ~ 0.8 1.5
    execute at @e[tag=weapons.struck, sort=nearest, limit=1]:
        impact("thrust", 1, shake=0)


function weapons:ability/acies/killing_spree/start:
    enemy_near(SPREE_REACH)
    execute if score #near weapons.calc matches 0 run return run function weapons:ability/acies/killing_spree/none
    scoreboard players set @s SPREE SPREE_TICKS
    scoreboard players operation #me weapons.calc = @s weapons.pid
    execute as @e[distance=..48, type=!#weapons:not_target, type=!player] if score @s SPREE_CUT = #me weapons.calc run scoreboard players set @s SPREE_CUT 0
    execute as @e[distance=..48, type=!#weapons:not_target, type=!player] if score @s SPREE_LAST = #me weapons.calc run scoreboard players set @s SPREE_LAST 0
    spree_cast_fx()

function weapons:ability/acies/killing_spree/none:
    playsound minecraft:block.fire.extinguish player @s ~ ~ ~ 0.4 1.6
    function weapons:ability/refund

# every tick of the spree: a blink and a stab every SPREE_EVERY ticks, the first at once.
# An enemy with no free way for a body from the player (weapons:move/behind) is not chosen
# for this blink (weapons.unway): another one that can be reached is, and with none
# reachable the blink finds nothing, as with no enemy near
function weapons:ability/acies/killing_spree/each:
    scoreboard players operation #t weapons.calc = @s SPREE
    scoreboard players set #n weapons.calc SPREE_EVERY
    scoreboard players operation #t weapons.calc %= #n weapons.calc
    execute unless score #t weapons.calc matches 0 run return 0
    scoreboard players operation #me weapons.calc = @s weapons.pid
    function weapons:ability/acies/killing_spree/pick
    tag @e[tag=weapons.unway] remove weapons.unway

# the nearest enemy not stabbed this round and not refused this blink; with none left, a new round
function weapons:ability/acies/killing_spree/pick:
    execute as @e[distance=..(SPREE_REACH + 1), type=!#weapons:not_target, type=!player] if score @s SPREE_CUT = #me weapons.calc run tag @s add weapons.cut
    tag @e[tag=weapons.unway] add weapons.cut
    nearest(SPREE_REACH, "weapons.aim", "weapons.cut")
    tag @e[tag=weapons.cut] remove weapons.cut
    execute unless entity @e[tag=weapons.aim] run return run function weapons:ability/acies/killing_spree/round
    function weapons:ability/acies/killing_spree/try

# every enemy near was stabbed or refused: a new round, but never the one stabbed last
function weapons:ability/acies/killing_spree/round:
    execute as @e[distance=..48, type=!#weapons:not_target, type=!player] if score @s SPREE_CUT = #me weapons.calc run scoreboard players set @s SPREE_CUT 0
    execute as @e[distance=..(SPREE_REACH + 1), type=!#weapons:not_target, type=!player] if score @s SPREE_LAST = #me weapons.calc run tag @s add weapons.unway
    tag @e[tag=weapons.unway] add weapons.cut
    nearest(SPREE_REACH, "weapons.aim", "weapons.cut")
    tag @e[tag=weapons.cut] remove weapons.cut
    execute unless entity @e[tag=weapons.aim] run return 0
    function weapons:ability/acies/killing_spree/try

# the step behind the enemy tagged weapons.aim; refused, the next candidate is picked
function weapons:ability/acies/killing_spree/try:
    function weapons:move/behind
    execute if score #way weapons.calc matches 1 run return run function weapons:ability/acies/killing_spree/stab
    tag @e[tag=weapons.aim] add weapons.unway
    tag @e[tag=weapons.aim] remove weapons.aim
    function weapons:ability/acies/killing_spree/pick

# behind the enemy tagged weapons.aim (the step is already made), and the stab
function weapons:ability/acies/killing_spree/stab:
    execute positioned ~ ~1 ~:
        spree_blink_fx("gold")
    execute as @e[distance=..48, type=!#weapons:not_target, type=!player] if score @s SPREE_LAST = #me weapons.calc run scoreboard players set @s SPREE_LAST 0
    scoreboard players operation @e[tag=weapons.aim] SPREE_CUT = #me weapons.calc
    scoreboard players operation @e[tag=weapons.aim] SPREE_LAST = #me weapons.calc
    tag @e[tag=weapons.aim] add weapons.target
    begin("acies_spree")
    hit(SPREE_FACTOR)
    spree_hit_fx("gold")
    execute at @s positioned ~ ~1 ~:
        spree_blink_fx("gold")
    tag @e[tag=weapons.aim] remove weapons.aim

# ------------------------------------------------------------------ Nightfall
ultimate("acies", "nightfall")
NIGHT_TICKS = 160
NIGHT_REACH = 8
NIGHT_EVERY = 10
NIGHT = mark("night")  # on an enemy in the dark: whose dark it is (.by), while it stays in it
NIGHT_BY = f"{NIGHT}.by"
NIGHT_USED = counter("night_used")  # on an enemy: the weapons.pid of the player whose first hit on it was the critical one
DARK = kind("acies/night", tick="weapons:ability/acies/nightfall/tick", setup="weapons:ability/acies/nightfall/setup", entity="minecraft:mannequin", lasting=True)
# the circle of shadow on the ground under a dark, a thing of its own that lasts as long (the
# dark itself is a mannequin nobody sees); the dark of a double is the same
NIGHT_RING = kind("acies/night_ring", setup="weapons:ability/acies/nightfall/ring", lasting=True)


# The picture of the dark falling, where it falls: the great smoke, the sound and the blow
# (the circle on the ground is a thing of its own, NIGHT_RING).
def nightfall_fx(palette):
    vfx("puff", palette, size=6.0)
    playsound minecraft:entity.warden.emerge player @a ~ ~ ~ 0.5 1.6
    impact("dark", 3)


function weapons:ability/acies/nightfall/start:
    begin("acies_nightfall")

function weapons:ability/acies/nightfall/fall:
    scoreboard players operation #me weapons.calc = @s weapons.pid
    execute as @e[distance=..64, type=!#weapons:not_target, type=!player] if score @s NIGHT_USED = #me weapons.calc run scoreboard players set @s NIGHT_USED 0
    spawn(DARK, NIGHT_TICKS)
    spawn(NIGHT_RING, NIGHT_TICKS)
    nightfall_fx("shadow")

# as the new circle of a dark: level, where the dark fell
function weapons:ability/acies/nightfall/ring:
    execute at @s run tp @s ~ ~ ~ ~ 0
    dress("circle", "shadow", kind="ground", size=16.0, frames=(0, 1, 2, 3), ticks=3, hold=True, forever=True, spin=1, offset=(0.0, 0.06, 0.0))

# as the dark (a mannequin nobody sees or moves, at its centre)
function weapons:ability/acies/nightfall/setup:
    tag @s add weapons.night
    data merge entity @s {Silent: 1b, NoGravity: 1b, immovable: 1b, hide_description: 1b}
    effect give @s minecraft:invisibility infinite 0 true
    attribute @s minecraft:scale base set 0.1
    attribute @s minecraft:max_health base set 1024
    data modify entity @s Health set value 1024f

# every tick: smoke; twice a second the enemies in the dark get its mark, and those after its
# owner turn on it
function weapons:ability/acies/nightfall/tick:
    particle minecraft:large_smoke ~ ~1 ~ 3 0.8 3 0.01 6
    scoreboard players operation #t weapons.calc = @s weapons.t.age
    scoreboard players set #n weapons.calc NIGHT_EVERY
    scoreboard players operation #t weapons.calc %= #n weapons.calc
    execute unless score #t weapons.calc matches 1 run return 0
    scoreboard players operation #owner weapons.calc = @s weapons.t.owner
    scoreboard players operation #mark.by weapons.calc = @s weapons.t.owner
    tag @s add weapons.luring
    tag @e[distance=..(NIGHT_REACH), type=!#weapons:not_target, type=!player, tag=!weapons.thing, tag=!weapons.companion] add weapons.in_dark
    sight("weapons.in_dark")
    execute as @e[tag=weapons.in_dark] unless score @s NIGHT_USED = #owner weapons.calc run function weapons:ability/acies/nightfall/darkened
    execute as @e[tag=weapons.in_dark, type=!minecraft:armor_stand] if function weapons:ability/acies/nightfall/hunting run damage @s 0 weapons:taunt by @e[type=minecraft:mannequin, tag=weapons.luring, limit=1]
    tag @e[tag=weapons.in_dark] remove weapons.in_dark
    tag @s remove weapons.luring

# as an enemy in the dark whose first hit by its owner is still to come: the mark, for a little
# longer than till the next look
function weapons:ability/acies/nightfall/darkened:
    scoreboard players set @s NIGHT (NIGHT_EVERY + 2)
    scoreboard players operation @s NIGHT_BY = #mark.by weapons.calc
    tag @s add weapons.marked

# as an enemy in the dark: 1 when it is after the owner of the dark
function weapons:ability/acies/nightfall/hunting:
    execute on target if entity @s[tag=weapons.master] run return 1
    return 0

# as an enemy in the dark about to take a hit: the first of its owner is a critical hit
hook("mark_hit", "weapons:ability/acies/nightfall/ambush", NIGHT)

function weapons:ability/acies/nightfall/ambush:
    execute unless score @s NIGHT_BY = #p.owner weapons.calc run return 0
    make_crit()
    scoreboard players operation @s NIGHT_USED = #p.owner weapons.calc
    scoreboard players set @s NIGHT 0
    execute positioned ~ ~1 ~:
        vfx("cross", "shadow", size=1.6)
    impact("dark", 1, shake=0)

# ================================================================== the double repeats
# As the player, when an ability or an ultimate of theirs starts while their double stands
# (hook begun, run by weapons:ability/begin/<n> for every cast, the charged ultimates and the
# channel of Blade Flurry too, with #cast.number the number of the cast): the double does the
# same from where it stands, turned to the enemy nearest to it (tagged weapons.mirror) or,
# with none, the way its owner looks; its hits then find nothing. Every hit of it is a hit of
# its owner at DOUBLE_FACTOR, and its effects are the player's own, the same sprites, sizes
# and ticks, only in the shadow palette. Shadow Double itself is not repeated: cast again it
# replaces the double (a double makes no doubles); Blade Flurry is followed stab by stab
# instead (weapons:ability/acies/shadow_double/flurry_stab above).
hook("begun", "weapons:ability/acies/shadow_double/repeat", DOUBLE)

function weapons:ability/acies/shadow_double/repeat:
    scoreboard players operation #owner weapons.calc = @s weapons.pid
    execute as @e[type=minecraft:mannequin, tag=weapons.double] if score @s weapons.t.owner = #owner weapons.calc run tag @s add weapons.mirroring
    execute unless entity @e[tag=weapons.mirroring] run return 0
    execute at @e[tag=weapons.mirroring, limit=1]:
        nearest(DOUBLE_SEEK, "weapons.mirror")
    # the double turns to its target as a player who looks at it would be turned: the look
    # goes from its eyes to the target's (anchored eyes; without the anchor the game measures
    # the look from the feet, Entity.lookAt with the anchor of the source, and the double
    # aims up). With no target it takes the way its owner looks (the rotation of a rotate is
    # read in the context of the command: the player's own)
    execute if entity @e[tag=weapons.mirror] as @e[tag=weapons.mirroring, limit=1] at @s anchored eyes run tp @s ~ ~ ~ facing entity @e[tag=weapons.mirror, limit=1] eyes
    execute unless entity @e[tag=weapons.mirror] run rotate @e[tag=weapons.mirroring, limit=1] ~ ~
    # busy with the ability: the attack rhythm passes before the double's next stab of its own
    tag @e[tag=weapons.mirroring] add weapons.copying
    function weapons:ability/acies/shadow_double/rhythm
    tag @e[tag=weapons.mirroring] remove weapons.copying
    scoreboard players set @s DOUBLE_ACTING 1
    for repeat_key in ("puncture", "whirling_blades", "eviscerate", "riposte", "fan_of_knives", "shadowstep", "umbral_blades", "death_sentence", "killing_spree", "nightfall"):
        REPEAT_NUMBER = CAST.index(("acies", repeat_key)) + 1
        REPEAT_RUN = f"weapons:ability/acies/shadow_double/repeat/{repeat_key}"
        execute if score #cast.number weapons.calc matches (REPEAT_NUMBER) run function REPEAT_RUN
    scoreboard players set @s DOUBLE_ACTING 0
    tag @e[tag=weapons.mirror] remove weapons.mirror
    tag @e[tag=weapons.mirroring] remove weapons.mirroring

# --- Puncture: the double stabs a weak point of its target, a critical hit; with no target
# the stab goes the way its owner looks and finds nothing
function weapons:ability/acies/shadow_double/repeat/puncture:
    execute at @e[tag=weapons.mirroring, limit=1] run function weapons:ability/acies/shadow_double/repeat/puncture_hit

# as the player, at the double, turned as it is (the repeat turned it to its target, or the
# way its owner looks): the stab goes the way the double looks, as the player's own goes the
# way the player looks
function weapons:ability/acies/shadow_double/repeat/puncture_hit:
    execute as @e[tag=weapons.mirroring, limit=1]:
        image_plays("acies_puncture")
    reach("single_3")
    scoreboard players set #force_crit weapons.calc 1
    hit(PUNCTURE_FACTOR * DOUBLE_FACTOR // 1000)
    puncture_fx("shadow")

# --- Whirling Blades: the double dashes 6 blocks towards its target or the way its owner
# looks, one block a tick (its tick: weapons:ability/acies/shadow_double/dash), the spin
# riding it
function weapons:ability/acies/shadow_double/repeat/whirling_blades:
    execute as @e[tag=weapons.mirroring, limit=1] at @s run function weapons:ability/acies/shadow_double/repeat/whirl_go

# as the double, turned to its target or its owner's look, which it keeps (a player keeps
# their look through the dash too; the dash itself goes level whatever the pitch): the spin
# rides it at the height it has on the player, and the dash begins
function weapons:ability/acies/shadow_double/repeat/whirl_go:
    scoreboard players operation #me weapons.calc = @s weapons.t.a
    execute as @e[distance=..32, type=!#weapons:not_target, type=!player] if score @s DOUBLE_WHIRL = #me weapons.calc run scoreboard players set @s DOUBLE_WHIRL 0
    scoreboard players set @s DOUBLE_DASH DOUBLE_DASH_TICKS
    image_plays("acies_whirl")
    whirl_spin_fx("shadow", "ride", (0.0, 1.0 - DOUBLE_RIDE, 0.0))

# as the double, a tick of its dash: one block ahead through free space, the enemies it
# passes cut once each, and on the last tick the spin folds away as on the player
function weapons:ability/acies/shadow_double/dash:
    scoreboard players remove @s DOUBLE_DASH 1
    scoreboard players operation #me weapons.calc = @s weapons.t.a
    execute rotated ~ 0 positioned ^ ^ ^1 if block ~ ~ ~ #weapons:passable if block ~ ~1 ~ #weapons:passable run tp @s ~ ~ ~
    execute at @s run function weapons:ability/acies/shadow_double/dash_cut
    execute if score @s DOUBLE_DASH matches ..0 at @s run function weapons:ability/acies/shadow_double/dash_done

# as the double, at the spot reached: the enemies around that this dash has not cut yet
# (the dash knows its double by its number #me: nobody is tagged weapons.master here)
function weapons:ability/acies/shadow_double/dash_cut:
    execute as @e[distance=..(WHIRL_REACH), type=!#weapons:not_target, type=!player, tag=!weapons.thing] unless score @s DOUBLE_WHIRL = #me weapons.calc run tag @s add weapons.target
    sight()
    execute unless entity @e[tag=weapons.target] run return 0
    scoreboard players operation @e[tag=weapons.target] DOUBLE_WHIRL = #me weapons.calc
    tag @s add weapons.copying
    scoreboard players operation #owner weapons.calc = @s weapons.t.owner
    execute as @a if score @s weapons.pid = #owner weapons.calc at @e[tag=weapons.copying, limit=1] run function weapons:ability/acies/shadow_double/dash_hit
    tag @s remove weapons.copying

# as the player, at the double: the cut of its dash, a hit of the double
function weapons:ability/acies/shadow_double/dash_hit:
    scoreboard players set @s DOUBLE_ACTING 1
    hit(WHIRL_FACTOR * DOUBLE_FACTOR // 1000)
    scoreboard players set @s DOUBLE_ACTING 0
    whirl_cut_fx("shadow")

# as the double, where its dash ends
function weapons:ability/acies/shadow_double/dash_done:
    whirl_spin_fx("shadow", "ride", (0.0, 1.0 - DOUBLE_RIDE, 0.0), flip=True)

# --- Eviscerate: the double's finishing blow on its target; with no target the blow goes
# the way its owner looks and finds nothing
function weapons:ability/acies/shadow_double/repeat/eviscerate:
    execute at @e[tag=weapons.mirroring, limit=1] run function weapons:ability/acies/shadow_double/repeat/eviscerate_hit

# as the player, at the double, turned as it is: the blow goes the way the double looks
function weapons:ability/acies/shadow_double/repeat/eviscerate_hit:
    execute as @e[tag=weapons.mirroring, limit=1]:
        image_plays("acies_eviscerate")
    reach("single_3")
    scoreboard players set #missing weapons.calc 0
    execute as @e[tag=weapons.target, limit=1] run function weapons:ability/acies/eviscerate/missing
    scoreboard players set #s.factor weapons.calc EVISCERATE_MORE
    scoreboard players operation #s.factor weapons.calc *= #missing weapons.calc
    scoreboard players operation #s.factor weapons.calc /= #thousand weapons.calc
    scoreboard players add #s.factor weapons.calc EVISCERATE_FACTOR
    scoreboard players set #t weapons.calc DOUBLE_FACTOR
    scoreboard players operation #s.factor weapons.calc *= #t weapons.calc
    scoreboard players operation #s.factor weapons.calc /= #thousand weapons.calc
    function weapons:combat/strike
    eviscerate_fx("shadow")

# --- Riposte: the double takes the stance, shown as on the player; an image cannot be hurt,
# so while the stance stands it answers the first enemy that comes within RIPOSTE_REACH (its
# tick: weapons:ability/acies/shadow_double/guard)
function weapons:ability/acies/shadow_double/repeat/riposte:
    execute as @e[tag=weapons.mirroring, limit=1] at @s run function weapons:ability/acies/shadow_double/repeat/riposte_stance

# as the double, turned to its target or its owner's look: its old shield goes, the stance
# is up for RIPOSTE_TICKS, the shield riding it at the height it has on the player
function weapons:ability/acies/shadow_double/repeat/riposte_stance:
    execute on passengers run kill @s[tag=weapons.d_parry]
    scoreboard players set @s DOUBLE_RIPOSTE RIPOSTE_TICKS
    image_plays("acies_parry", RIPOSTE_TICKS)
    riposte_stance_fx("shadow", "ride", (0.0, 1.3 - DOUBLE_RIDE, 1.0), "weapons.d_parry")

# as the double, a tick of its stance: the first enemy within RIPOSTE_REACH is answered with
# a critical hit, and the stance is spent
function weapons:ability/acies/shadow_double/guard:
    scoreboard players remove @s DOUBLE_RIPOSTE 1
    nearest(RIPOSTE_REACH, "weapons.answered")
    execute unless entity @e[tag=weapons.answered] run return 0
    scoreboard players set @s DOUBLE_RIPOSTE 0
    execute on passengers run kill @s[tag=weapons.d_parry]
    tag @e[tag=weapons.answered] add weapons.target
    tag @s add weapons.copying
    scoreboard players operation #owner weapons.calc = @s weapons.t.owner
    execute as @a if score @s weapons.pid = #owner weapons.calc at @e[tag=weapons.copying, limit=1] facing entity @e[tag=weapons.answered, limit=1] feet run function weapons:ability/acies/shadow_double/answer
    tag @s remove weapons.copying
    tag @e[tag=weapons.answered] remove weapons.answered

# as the player, at the double, facing the enemy its stance answers
function weapons:ability/acies/shadow_double/answer:
    execute as @e[tag=weapons.copying, limit=1]:
        image_plays("acies_riposte")
    scoreboard players set #force_crit weapons.calc 1
    scoreboard players set @s DOUBLE_ACTING 1
    hit(RIPOSTE_FACTOR * DOUBLE_FACTOR // 1000)
    scoreboard players set @s DOUBLE_ACTING 0
    riposte_answer_fx("shadow")

# --- Fan of Knives: the double throws its own fan at its target, or the way its owner looks
function weapons:ability/acies/shadow_double/repeat/fan_of_knives:
    execute at @e[tag=weapons.mirroring, limit=1] run function weapons:ability/acies/shadow_double/repeat/fan_throw

# as the player, at the double, turned as it is: the fan flies the way the double looks, as
# the player's own flies the way the player looks
function weapons:ability/acies/shadow_double/repeat/fan_throw:
    execute as @e[tag=weapons.mirroring, limit=1]:
        image_plays("acies_fan")
    function weapons:combat/payload
    scoreboard players set #s.factor weapons.calc (FAN_FACTOR * DOUBLE_FACTOR // 1000)
    function weapons:move/scale
    scoreboard players set #p.life weapons.calc FAN_LIFE
    fan_fx("shadow")

# --- Shadowstep: the double appears behind its target (with none, nothing: the step has
# nowhere to go, as the player's own cast); its next stab of its own carries the step
function weapons:ability/acies/shadow_double/repeat/shadowstep:
    execute unless entity @e[tag=weapons.mirror] run return 0
    boost(SHADOWSTEP_FACTOR)
    execute as @e[tag=weapons.mirroring, limit=1] at @s run function weapons:ability/acies/shadow_double/repeat/step

# as the double, at it: behind its mirror when a body two blocks tall could go there in a
# straight line from where it stands (weapons:move/way); with no free way it stays where it
# is, without the step's boost
function weapons:ability/acies/shadow_double/repeat/step:
    execute at @e[tag=weapons.mirror, limit=1] facing entity @s feet rotated ~ 0 positioned ^ ^ ^-1.5 run summon minecraft:marker ~ ~ ~ {Tags: ["weapons.way.goal"]}
    function weapons:move/way
    execute unless score #way weapons.calc matches 1 run return run function weapons:move/way/done
    execute positioned ~ ~1 ~:
        step_puff_fx("shadow")
    execute at @e[type=minecraft:marker, tag=weapons.way.end, limit=1] anchored eyes run tp @s ~ ~ ~ facing entity @e[tag=weapons.mirror, limit=1] eyes
    function weapons:move/way/done
    function weapons:ability/acies/shadow_double/repeat/stepping
    execute at @s positioned ~ ~1 ~:
        step_puff_fx("shadow")
    execute at @s:
        playsound minecraft:entity.enderman.teleport player @a ~ ~ ~ 0.5 1.6
        impact("dark", 1, shake=0)

# as the double: its next stab deals SHADOWSTEP_FACTOR of its usual one, grown by the Spell
# Efficiency of its owner (#boost, weapons:ability/acies/shadow_double/repeat/shadowstep)
function weapons:ability/acies/shadow_double/repeat/stepping:
    scoreboard players set @s DOUBLE_STEPPED 1
    scoreboard players set @s IMAGE_FACTOR DOUBLE_FACTOR
    scoreboard players operation @s IMAGE_FACTOR *= #boost weapons.calc
    scoreboard players operation @s IMAGE_FACTOR /= #thousand weapons.calc

# --- Umbral Blades: blades of shadow circle the double as long as the player's
# (weapons:ability/acies/shadow_double/umbral, run by the double's tick)
function weapons:ability/acies/shadow_double/repeat/umbral_blades:
    umbral_lasting()
    execute as @e[tag=weapons.mirroring, limit=1] at @s run function weapons:ability/acies/shadow_double/repeat/umbral_raise

# as the double: its old blades go, the new ones ride it at the height they have on the player
function weapons:ability/acies/shadow_double/repeat/umbral_raise:
    scoreboard players operation @s DOUBLE_UMBRAL = #t.life weapons.calc
    image_plays("acies_umbral")
    execute on passengers run kill @s[tag=weapons.d_umbral]
    umbral_raise_fx("shadow", "ride", (0.0, 0.9 - DOUBLE_RIDE, 0.0), "weapons.d_umbral")

# as the double, a tick its blades of shadow circle: a cut every UMBRAL_EVERY ticks; after the
# last one its blades go
function weapons:ability/acies/shadow_double/umbral:
    scoreboard players operation #t weapons.calc = @s DOUBLE_UMBRAL
    scoreboard players remove @s DOUBLE_UMBRAL 1
    execute if score @s DOUBLE_UMBRAL matches ..0 on passengers run kill @s[tag=weapons.d_umbral]
    scoreboard players set #n weapons.calc UMBRAL_EVERY
    scoreboard players operation #t weapons.calc %= #n weapons.calc
    execute unless score #t weapons.calc matches 0 run return 0
    around(UMBRAL_REACH)
    scoreboard players set #umbral.cut weapons.calc 1
    execute as @a[tag=weapons.master, limit=1] run scoreboard players set @s DOUBLE_ACTING 1
    thing_hit(UMBRAL_FACTOR * DOUBLE_FACTOR // 1000)
    execute as @a[tag=weapons.master, limit=1] run scoreboard players set @s DOUBLE_ACTING 0
    scoreboard players set #umbral.cut weapons.calc 0
    umbral_cut_fx("shadow")

# --- Blade Flurry: the double stabs along with every stab of the flurry, with the flurry's
# own needle, even with nobody in its reach (run by weapons:ability/acies/blade_flurry/stab)
function weapons:ability/acies/shadow_double/flurry_stab:
    scoreboard players operation #owner weapons.calc = @s weapons.pid
    execute as @e[type=minecraft:mannequin, tag=weapons.double] if score @s weapons.t.owner = #owner weapons.calc run tag @s add weapons.copying
    execute unless entity @e[tag=weapons.copying] run return 0
    execute at @e[tag=weapons.copying, limit=1]:
        nearest(DOUBLE_REACH, "weapons.target")
    # it turns to the enemy in its reach as a player would, from its eyes (anchored) or,
    # with none, the way its owner looks
    execute if entity @e[tag=weapons.target] as @e[tag=weapons.copying, limit=1] at @s anchored eyes run tp @s ~ ~ ~ facing entity @e[tag=weapons.target, limit=1] eyes
    execute unless entity @e[tag=weapons.target] run rotate @e[tag=weapons.copying, limit=1] ~ ~
    execute at @e[tag=weapons.copying, limit=1] run function weapons:ability/acies/shadow_double/flurry_jab
    tag @e[tag=weapons.copying] remove weapons.copying

# as the player, at the double, facing its stab: the hit of the image with the flurry's needle
function weapons:ability/acies/shadow_double/flurry_jab:
    function weapons:ability/acies/shadow_double/stab_hit
    flurry_stab_fx("shadow")

# the double's flurry lands again at once too, on the enemy next to it
# (#flurry.n stabs; run by weapons:ability/acies/blade_flurry/release)
function weapons:ability/acies/shadow_double/flurry_echo:
    scoreboard players operation #owner weapons.calc = @s weapons.pid
    execute as @e[type=minecraft:mannequin, tag=weapons.double] if score @s weapons.t.owner = #owner weapons.calc run tag @s add weapons.copying
    execute unless entity @e[tag=weapons.copying] run return 0
    execute at @e[tag=weapons.copying, limit=1]:
        nearest(DOUBLE_REACH, "weapons.target")
    scoreboard players set #s.factor weapons.calc FLURRY_ECHO
    scoreboard players operation #s.factor weapons.calc *= #flurry.n weapons.calc
    scoreboard players set #t weapons.calc DOUBLE_FACTOR
    scoreboard players operation #s.factor weapons.calc *= #t weapons.calc
    scoreboard players operation #s.factor weapons.calc /= #thousand weapons.calc
    scoreboard players set @s DOUBLE_ACTING 1
    execute at @e[tag=weapons.copying, limit=1] run function weapons:combat/strike
    scoreboard players set @s DOUBLE_ACTING 0
    execute at @e[tag=weapons.copying, limit=1]:
        flurry_release_fx("shadow")
    tag @e[tag=weapons.copying] remove weapons.copying

# --- Death Sentence: the double marks its target; when the mark ends, the enemy takes the
# share of the damage dealt to it meanwhile, as a hit of the double
D_SENTENCED = mark("d_sentenced", end="weapons:ability/acies/shadow_double/repeat/sentence_fall")
D_SENTENCED_BY = f"{D_SENTENCED}.by"
D_SENTENCE_SUM = counter("d_sentence_sum")  # on an enemy the double sentenced: the damage its owner dealt it meanwhile
hook("mark_after", "weapons:ability/acies/shadow_double/repeat/sentence_tally", D_SENTENCED)

function weapons:ability/acies/shadow_double/repeat/death_sentence:
    execute unless entity @e[tag=weapons.mirror] run return 0
    execute as @e[tag=weapons.mirroring, limit=1]:
        image_plays("acies_sentence")
    brand(D_SENTENCED, SENTENCE_TICKS, "weapons.mirror")
    scoreboard players set @e[tag=weapons.mirror] D_SENTENCE_SUM 0
    execute at @e[tag=weapons.mirroring, limit=1]:
        sentence_mark_fx("shadow", "d_sentenced", "weapons.mirror")

# as the marked enemy after a hit: what the double's owner dealt is counted
function weapons:ability/acies/shadow_double/repeat/sentence_tally:
    execute unless score @s D_SENTENCED_BY = #p.owner weapons.calc run return 0
    scoreboard players operation @s D_SENTENCE_SUM += #dealt weapons.calc

# as the enemy, on the last tick of the double's mark: the share, at the double's factor
function weapons:ability/acies/shadow_double/repeat/sentence_fall:
    scoreboard players operation #sentence weapons.calc = @s D_SENTENCE_SUM
    scoreboard players set @s D_SENTENCE_SUM 0
    scoreboard players set #t weapons.calc SENTENCE_SHARE
    scoreboard players operation #sentence weapons.calc *= #t weapons.calc
    scoreboard players operation #sentence weapons.calc /= #thousand weapons.calc
    scoreboard players set #t weapons.calc DOUBLE_FACTOR
    scoreboard players operation #sentence weapons.calc *= #t weapons.calc
    scoreboard players operation #sentence weapons.calc /= #thousand weapons.calc
    execute if score #sentence weapons.calc matches ..0 run return 0
    tag @s add weapons.sentenced
    scoreboard players operation #owner weapons.calc = @s D_SENTENCED_BY
    execute as @a if score @s weapons.pid = #owner weapons.calc run function weapons:ability/acies/shadow_double/repeat/sentence_hit
    tag @s remove weapons.sentenced
    sentence_fall_fx("shadow")

# as the owner: the double's sentence lands (a hit of the double for the nodes)
function weapons:ability/acies/shadow_double/repeat/sentence_hit:
    scoreboard players set @s DOUBLE_ACTING 1
    function weapons:ability/acies/death_sentence/execute
    scoreboard players set @s DOUBLE_ACTING 0

# --- Killing Spree: the double blinks from enemy to enemy within SPREE_REACH of it; with
# none near, its spree runs its time and finds nothing, as the player's own
# (weapons:ability/acies/shadow_double/spree, run by the double's tick)
function weapons:ability/acies/shadow_double/repeat/killing_spree:
    scoreboard players operation #me weapons.calc = @e[tag=weapons.mirroring, limit=1] weapons.t.a
    execute at @e[tag=weapons.mirroring, limit=1] as @e[distance=..48, type=!#weapons:not_target, type=!player] if score @s DOUBLE_SPREE_CUT = #me weapons.calc run scoreboard players set @s DOUBLE_SPREE_CUT 0
    execute at @e[tag=weapons.mirroring, limit=1] as @e[distance=..48, type=!#weapons:not_target, type=!player] if score @s DOUBLE_SPREE_LAST = #me weapons.calc run scoreboard players set @s DOUBLE_SPREE_LAST 0
    scoreboard players set @e[tag=weapons.mirroring] DOUBLE_SPREE SPREE_TICKS
    execute at @e[tag=weapons.mirroring, limit=1]:
        spree_cast_fx()

# as the double, a tick of its spree: a blink and a stab every SPREE_EVERY ticks
function weapons:ability/acies/shadow_double/spree:
    scoreboard players operation #t weapons.calc = @s DOUBLE_SPREE
    scoreboard players remove @s DOUBLE_SPREE 1
    scoreboard players set #n weapons.calc SPREE_EVERY
    scoreboard players operation #t weapons.calc %= #n weapons.calc
    execute unless score #t weapons.calc matches 0 run return 0
    scoreboard players operation #me weapons.calc = @s weapons.t.a
    execute as @e[distance=..(SPREE_REACH + 1), type=!#weapons:not_target, type=!player] if score @s DOUBLE_SPREE_CUT = #me weapons.calc run tag @s add weapons.cut
    nearest(SPREE_REACH, "weapons.prey", "weapons.cut")
    tag @e[tag=weapons.cut] remove weapons.cut
    execute unless entity @e[tag=weapons.prey] run function weapons:ability/acies/shadow_double/spree_round
    execute if entity @e[tag=weapons.prey] run function weapons:ability/acies/shadow_double/spree_stab
    tag @e[tag=weapons.prey] remove weapons.prey

# every enemy near was stabbed: a new round, but not the one stabbed last
function weapons:ability/acies/shadow_double/spree_round:
    execute as @e[distance=..48, type=!#weapons:not_target, type=!player] if score @s DOUBLE_SPREE_CUT = #me weapons.calc run scoreboard players set @s DOUBLE_SPREE_CUT 0
    execute as @e[distance=..(SPREE_REACH + 1), type=!#weapons:not_target, type=!player] if score @s DOUBLE_SPREE_LAST = #me weapons.calc run tag @s add weapons.cut
    nearest(SPREE_REACH, "weapons.prey", "weapons.cut")
    tag @e[tag=weapons.cut] remove weapons.cut

# as the double: behind the enemy of its spree when a body two blocks tall could go there in
# a straight line from where it stands (weapons:move/way), and the stab, shown as the
# player's own; with no free way it stays where it is, the enemy is not picked again this
# round, and the stab lands only with the enemy in the double's reach
function weapons:ability/acies/shadow_double/spree_stab:
    execute at @e[tag=weapons.prey, limit=1] facing entity @s feet rotated ~ 0 positioned ^ ^ ^-1.5 run summon minecraft:marker ~ ~ ~ {Tags: ["weapons.way.goal"]}
    function weapons:move/way
    execute if score #way weapons.calc matches 1 run return run function weapons:ability/acies/shadow_double/spree_step
    function weapons:move/way/done
    scoreboard players operation @e[tag=weapons.prey] DOUBLE_SPREE_CUT = #me weapons.calc
    execute unless entity @e[tag=weapons.prey, distance=..(DOUBLE_REACH)] run return 0
    function weapons:ability/acies/shadow_double/spree_land

# as the double: the blink behind the enemy of its spree, and the stab
function weapons:ability/acies/shadow_double/spree_step:
    execute positioned ~ ~1 ~:
        spree_blink_fx("shadow")
    execute at @e[type=minecraft:marker, tag=weapons.way.end, limit=1] anchored eyes run tp @s ~ ~ ~ facing entity @e[tag=weapons.prey, limit=1] eyes
    function weapons:move/way/done
    scoreboard players operation @e[tag=weapons.prey] DOUBLE_SPREE_CUT = #me weapons.calc
    function weapons:ability/acies/shadow_double/spree_land
    execute at @s positioned ~ ~1 ~:
        spree_blink_fx("shadow")

# as the double: the stab of its spree on the enemy, marked as the one stabbed last
function weapons:ability/acies/shadow_double/spree_land:
    execute as @e[distance=..48, type=!#weapons:not_target, type=!player] if score @s DOUBLE_SPREE_LAST = #me weapons.calc run scoreboard players set @s DOUBLE_SPREE_LAST 0
    scoreboard players operation @e[tag=weapons.prey] DOUBLE_SPREE_LAST = #me weapons.calc
    tag @s add weapons.copying
    tag @e[tag=weapons.prey, limit=1] add weapons.target
    # from the eyes, as a player behind the enemy looks at it (the stab turns the double to
    # this look: stab_hit)
    execute as @a[tag=weapons.master, limit=1] at @e[tag=weapons.copying, limit=1] anchored eyes facing entity @e[tag=weapons.prey, limit=1] eyes run function weapons:ability/acies/shadow_double/spree_hit
    tag @s remove weapons.copying

# as the player, at the double, facing the enemy of its spree: the stab of the image with
# the spree's own picture
function weapons:ability/acies/shadow_double/spree_hit:
    function weapons:ability/acies/shadow_double/stab_hit
    spree_hit_fx("shadow")

# --- Nightfall: darkness falls where the double stands too
function weapons:ability/acies/shadow_double/repeat/nightfall:
    execute at @e[tag=weapons.mirroring, limit=1] run function weapons:ability/acies/shadow_double/repeat/night_fall

# as the player, at the double: its own dark, the same as the owner's
function weapons:ability/acies/shadow_double/repeat/night_fall:
    execute as @e[tag=weapons.mirroring, limit=1]:
        image_plays("acies_nightfall")
    spawn(DARK, NIGHT_TICKS)
    spawn(NIGHT_RING, NIGHT_TICKS)
    nightfall_fx("shadow")

# ================================================================== sub effects, keystones, passives
# What the other nodes of the tree do (landryl/nodes.py): a module for each style
from weapons:nodes/acies_assassin import make_assassin
from weapons:nodes/acies_outlaw import make_outlaw
from weapons:nodes/acies_shadow import make_shadow

make_assassin()
make_outlaw()
make_shadow()

panel("acies")
