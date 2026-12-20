# Telum abilities (definitions/tree_telum.bolt, docs/spells). This function is the test panel
# of the category: its abilities, each cast by a click.
# What each ability does (as the player, at their position; moves and their ticks: landryl/moves.py):
#   Piercing Shot    an arrow that flies straight through every enemy in its path: 150% each
#   Sniper's Mark    the enemy looked at (SNIPE_RANGE blocks at most) is marked for 10 s: an
#                    arrow of the archer that hits it also hits up to 3 enemies behind it
#                    (within SNIPE_REACH blocks of a point SNIPE_BEHIND blocks further on) for
#                    60% of its damage
#   Barrage          5 arrows, one every 2 ticks, at the point looked at when it starts: 70% each
#   Call Wolf        a wolf for 30 s (a tamed wolf of the game that cannot be hurt): it attacks
#                    what the arrows of the archer hit (made angry at it, as a wolf of the game
#                    gets: no hit, so it is never seen hurt); when it is on its prey it deals 50%
#                    every WOLF_EVERY ticks. One at a time
#   Hawk Strike      a hawk dives on the enemy looked at within 30 blocks: 180%; then it
#                    circles over it for 8 s (longer with Spell Duration), and the arrows of
#                    the archer deal 20% more to it (more with Spell Efficiency)
#   Kill Command     every pet of the archer (entities tagged weapons.pet: the wolf, the hawk,
#                    the pets to come) is at once on the enemy looked at and deals
#                    COMMAND_FACTOR of its damage (the wolf's 50%; the hawk's is taken as
#                    HAWK_PET). The same leap, for the damage of each pet, is what the moveset
#                    node Pack Volley does where its arrow hits (weapons:move/telum/attack)
#   Explosive Arrow  an arrow that deals nothing and sticks to the enemy or the block it hits
#                    (the model arrow_bomb, its fuse burning); 1.5 s later 160% within 3
#                    blocks, plus 30% for each more arrow stuck on the same enemy (or within
#                    BOMB_SAME blocks on a block) meanwhile
#   Ballista         for 15 s, BALLISTA_AHEAD blocks in front (the model ballista): it turns to
#                    the nearest enemy within 20 blocks and every BALLISTA_EVERY ticks shoots a
#                    bolt of the archer's weapon at it (the model ballista_bolt); its string is
#                    seen sprung, wound back and loaded again. 2 at most: one more takes the
#                    place of the oldest (torn down: Salvage, weapons:nodes/telum_saboteur)
#   Blast Mine       a mine is thrown and stays where it lands; when the archer sneaks, every
#                    mine of theirs (armed after MINE_ARM ticks) deals 200% within 4 blocks.
#                    4 at most, as the ballista
# The numbers the texts do not give are choices to tune.
from weapons:abilities import ability, advance, arc, around, begin, boost, brand, cap, counter, eid, finish, hook, icon, kind, landing, lasting, look, mark, nearest, own, panel, scale_hit, unicon
from weapons:abilities import efficiency, seek, settle, shot, shot_function, spawn, thing_hit
from weapons:vfx import dress, frame, model, sky_beam, vfx, wake
from weapons:nodes/telum_beastmaster import second_wolf
from weapons:impact import impact
from weapons:terrain import crawl, rise, sight
from landryl.terrain import FALL_DEPTH

PIERCE_FACTOR = 1500
SNIPE_RANGE = 40
SNIPE_TICKS = 200
SNIPE_FACTOR = 600
SNIPE_SPLITS = 3
SNIPE_BEHIND = 4
SNIPE_REACH = 5
BARRAGE_FACTOR = 700
BARRAGE_RANGE = 40
BARRAGE_AIM = 14  # ticks the point aimed at is kept
WOLF_TICKS = 600
WOLF_FACTOR = 500
WOLF_EVERY = 20
WOLF_REACH = 2.5
WOLF_ANGER = 400  # ticks the wolf stays on the prey it is sent on
HAWK_RANGE = 30
HAWK_FACTOR = 1800
HAWK_PET = 500  # the damage of the hawk as a pet (Kill Command): not in the texts
HAWK_SPEED = 1.4  # blocks a tick of its dive
HAWK_FLIGHT = 60  # ticks its dive lasts at most
HAWK_TURN = 14  # degrees a tick of its circling
HAWK_SIZE = 1.3  # times its own size the hawk is shown: wings about 2 blocks from tip to tip
HARRY_TICKS = 160
HARRY_TAKEN = 1200  # thousandths of an arrow of the archer a harried enemy takes
COMMAND_RANGE = 40
COMMAND_FACTOR = 2500
BOMB_FACTOR = 1600
BOMB_MORE = 300
BOMB_FUSE = 30
BOMB_REACH = 3
BOMB_SAME = 1.5
BOMB_SIZE = 1.2  # times its own size the explosive arrow is shown: 1.5 blocks long
BALLISTA_TICKS = 300
BALLISTA_RANGE = 20
BALLISTA_EVERY = 20
BALLISTA_MOST = 2
BALLISTA_AHEAD = 2
BALLISTA_SIZE = 1.25  # times its own size the ballista is shown: about 2.3 blocks across its arms
BALLISTA_RAIL = 1.1  # blocks over the ground its bolt leaves from: its rail at that size
BALLISTA_SPRUNG = 3  # ticks after a shot its string is seen forward
BALLISTA_WOUND = 12  # ticks after a shot it is seen loaded again
# what a new item display runs to be the bolt of a ballista
BALLISTA_BOLT = shot_function("ballista_bolt", None, {"kind": "model", "size": BALLISTA_SIZE, "centred": True, "glide": True, "forever": True})
MINE_FACTOR = 2000
MINE_REACH = 4
MINE_MOST = 4
MINE_ARM = 10
MINE_TICKS = 2400
MINE_FLIGHT = 30
COMMAND_WOLF = WOLF_FACTOR * COMMAND_FACTOR // 1000
COMMAND_HAWK = HAWK_PET * COMMAND_FACTOR // 1000

# ------------------------------------------------------------------ Piercing Shot
ability("telum", "piercing_shot")

function weapons:ability/telum/piercing_shot/start:
    begin("telum_pierce")

function weapons:ability/telum/piercing_shot/loose:
    function weapons:combat/payload
    scoreboard players set #p.arrow weapons.calc 1
    scoreboard players set #s.factor weapons.calc PIERCE_FACTOR
    function weapons:move/scale
    scoreboard players set #p.pierce weapons.calc 1
    shot(0, 0, "arrow", "gold", homing=False, kind="model", size=1.5, centred=True, glide=True, forever=True, dust="gold")
    playsound minecraft:item.crossbow.shoot player @a ~ ~ ~ 0.9 0.8
    impact("shot", 1)

# ------------------------------------------------------------------ Sniper's Mark
ability("telum", "sniper_s_mark")
SNIPED = mark("sniped")
SNIPED_BY = f"{SNIPED}.by"

function weapons:ability/telum/sniper_s_mark/start:
    begin("telum_mark")

# as the archer, on the tick the move starts (the bow held out, pointing): the enemy looked
# at gets the mark
function weapons:ability/telum/sniper_s_mark/mark:
    look(SNIPE_RANGE)
    execute unless entity @e[tag=weapons.aim] run return run function weapons:ability/telum/sniper_s_mark/none
    brand(SNIPED, SNIPE_TICKS, "weapons.aim")
    execute as @e[tag=weapons.aim, limit=1] at @s:
        icon("mark_sniper", "gold", SNIPE_TICKS, "sniper")
        execute positioned ~ ~1 ~:
            vfx("circle", "gold", kind="board", size=2.2, frames=(3, 2, 1, 0), ticks=2)
    function weapons:ability/look/done
    playsound minecraft:block.note_block.bell player @s ~ ~ ~ 0.8 1.6

function weapons:ability/telum/sniper_s_mark/none:
    function weapons:ability/look/done
    playsound minecraft:block.fire.extinguish player @s ~ ~ ~ 0.4 1.6
    function weapons:ability/refund

# as an arrow where it hit the entities tagged weapons.target: one marked by its archer
# sends it on to the enemies behind
hook("arrow", "weapons:ability/telum/sniper_s_mark/split")

function weapons:ability/telum/sniper_s_mark/split:
    execute as @e[tag=weapons.target] if score @s SNIPED matches 1.. if score @s SNIPED_BY = #p.owner weapons.calc run tag @s add weapons.sniped
    execute unless entity @e[tag=weapons.sniped] run return 0
    execute at @e[tag=weapons.sniped, limit=1] rotated as @s rotated ~ 0 positioned ^ ^ ^SNIPE_BEHIND run function weapons:ability/telum/sniper_s_mark/behind
    tag @e[tag=weapons.sniped] remove weapons.sniped

# at the point behind the marked enemy: up to SNIPE_SPLITS enemies around it take a share of the arrow
function weapons:ability/telum/sniper_s_mark/behind:
    tag @e[distance=..(SNIPE_REACH), type=!#weapons:not_target, type=!player, tag=!weapons.thing, tag=!weapons.companion, tag=!weapons.target] add weapons.near
    tag @e[type=minecraft:armor_stand, tag=weapons.near, tag=!weapons.dummy] remove weapons.near
    # the arrow goes on from the marked enemy: only to the enemies it sees
    execute at @e[tag=weapons.sniped, limit=1]:
        sight("weapons.near")
    tag @e[tag=weapons.near, sort=nearest, limit=SNIPE_SPLITS] add weapons.split
    tag @e[tag=weapons.near] remove weapons.near
    execute unless entity @e[tag=weapons.split] run return 0
    scoreboard players set #s.factor weapons.calc SNIPE_FACTOR
    function weapons:move/scale
    execute at @e[tag=weapons.sniped, limit=1] as @e[tag=weapons.split] run function weapons:ability/telum/sniper_s_mark/fork
    tag @e[tag=weapons.split] remove weapons.split

# as an enemy behind, at the marked one: the arrow that split reaches it
function weapons:ability/telum/sniper_s_mark/fork:
    tag @s add weapons.arc_end
    arc("gold")
    tag @s remove weapons.arc_end
    execute facing entity @s feet rotated ~ 0 positioned as @s run function weapons:combat/hit
    execute at @s positioned ~ ~1 ~:
        vfx("spark", "gold", size=1.3)

# ------------------------------------------------------------------ Barrage
ability("telum", "barrage")
AIM = kind("telum/aim", setup="weapons:ability/telum/barrage/aimed", entity="minecraft:marker")
BARRAGE_LANDS = landing("weapons:ability/telum/barrage/lands")

function weapons:ability/telum/barrage/start:
    own("weapons.barrage")
    execute as @e[tag=weapons.own] run function weapons:ability/thing/remove
    look(BARRAGE_RANGE)
    execute if entity @e[tag=weapons.aim] at @e[type=minecraft:marker, tag=weapons.point, limit=1] positioned ~ ~0.9 ~:
        spawn(AIM, BARRAGE_AIM)
    execute unless entity @e[tag=weapons.aim] at @e[type=minecraft:marker, tag=weapons.point, limit=1]:
        spawn(AIM, BARRAGE_AIM)
    function weapons:ability/look/done
    begin("telum_barrage")

function weapons:ability/telum/barrage/aimed:
    tag @s add weapons.barrage

# one arrow at the point aimed at
function weapons:ability/telum/barrage/loose:
    own("weapons.barrage", "weapons.aimed")
    function weapons:combat/payload
    scoreboard players set #p.arrow weapons.calc 1
    scoreboard players set #s.factor weapons.calc BARRAGE_FACTOR
    function weapons:move/scale
    scoreboard players set #p.event weapons.calc BARRAGE_LANDS
    shot(0, 0, "arrow", "gold", "weapons.aimed", kind="model", size=1.2, centred=True, glide=True, forever=True, dust="gold")
    tag @e[tag=weapons.aimed] remove weapons.aimed
    execute anchored eyes positioned ^ ^ ^1 anchored feet:
        vfx("spark", "gold", size=0.9, ticks=1)
    playsound minecraft:entity.arrow.shoot player @a ~ ~ ~ 0.8 1.4
    impact("shot", 1, shake=0)

# as an arrow of the barrage where it stopped: a burst of light there
function weapons:ability/telum/barrage/lands:
    vfx("burst", "gold", size=1.3, ticks=1)
    playsound minecraft:entity.arrow.hit player @a ~ ~ ~ 0.7 1.3

# ------------------------------------------------------------------ Call Wolf
ability("telum", "call_wolf")
WOLF = kind("telum/wolf", tick="weapons:ability/telum/call_wolf/tick", end="weapons:ability/telum/call_wolf/gone", setup="weapons:ability/telum/call_wolf/setup", entity="minecraft:wolf", lasting=True)

function weapons:ability/telum/call_wolf/start:
    begin("telum_call")

# as the archer, on the tick the move starts (the bow raised in a call): the wolf comes
function weapons:ability/telum/call_wolf/call:
    cap("weapons.wolf", 1)
    second_wolf(WOLF, WOLF_TICKS)
    spawn(WOLF, WOLF_TICKS)
    execute positioned ~ ~0.6 ~:
        vfx("puff", "nature", size=2.0)
    playsound minecraft:entity.wolf.howl player @a ~ ~ ~ 0.8 1.2
    impact("roar", 1, shake=0)

# as the new wolf: tamed by its owner (it follows them and fights for them), never hurt, its
# own bite deals nothing
function weapons:ability/telum/call_wolf/setup:
    tag @s add weapons.wolf
    tag @s add weapons.pet
    tag @s add weapons.companion
    execute as @a if score @s weapons.pid = #t.owner weapons.calc run tag @s add weapons.tamer
    data modify entity @s Owner set from entity @a[tag=weapons.tamer, limit=1] UUID
    tag @a[tag=weapons.tamer] remove weapons.tamer
    data merge entity @s {PersistenceRequired: 1b, CollarColor: 13b}
    attribute @s minecraft:attack_damage base set 0
    attribute @s minecraft:movement_speed base set 0.4
    effect give @s minecraft:resistance infinite 255 true
    function weapons:node/telum/thick_fur/pet

# every tick: when its wait is over and its prey is in reach, the bite of the pack
function weapons:ability/telum/call_wolf/tick:
    execute if score @s weapons.t.b matches 1.. run scoreboard players remove @s weapons.t.b 1
    execute if score @s weapons.t.b matches 1.. run return 0
    execute on target if entity @s[distance=..(WOLF_REACH), type=!player, type=!#weapons:not_target, tag=!weapons.companion] run tag @s add weapons.target
    execute unless entity @e[tag=weapons.target] run return 0
    scoreboard players set @s weapons.t.b WOLF_EVERY
    function weapons:node/telum/pets
    thing_hit(WOLF_FACTOR, away=False)
    execute at @e[tag=weapons.struck] positioned ~ ~0.8 ~:
        vfx("claw", "nature", size=1.4)

function weapons:ability/telum/call_wolf/gone:
    execute positioned ~ ~0.6 ~:
        vfx("puff", "nature", size=2.0)

# as an arrow where it hit the entities tagged weapons.target: the wolf of its archer goes for
# the nearest of them
hook("arrow", "weapons:ability/telum/call_wolf/sic")

function weapons:ability/telum/call_wolf/sic:
    tag @e[tag=weapons.target, sort=nearest, limit=1] add weapons.prey
    execute as @e[type=minecraft:wolf, tag=weapons.wolf] if score @s weapons.t.owner = #p.owner weapons.calc run function weapons:ability/telum/call_wolf/send
    tag @e[tag=weapons.prey] remove weapons.prey

# as a wolf: it turns on the entity tagged weapons.prey for WOLF_ANGER ticks. The anger of a
# wolf of the game (angry_at, anger_end_time): reading it the game sets its target at once
function weapons:ability/telum/call_wolf/send:
    execute store result score #t weapons.calc run time query gametime
    scoreboard players add #t weapons.calc WOLF_ANGER
    execute store result entity @s anger_end_time long 1 run scoreboard players get #t weapons.calc
    data modify entity @s angry_at set from entity @e[tag=weapons.prey, limit=1] UUID

# ------------------------------------------------------------------ Hawk Strike
ability("telum", "hawk_strike")
HARRIED = mark("harried", end="weapons:ability/telum/hawk_strike/unharried")
HARRY_X = counter("harry_taken")  # on a harried enemy: thousandths of an arrow of the archer it takes (by their Spell Efficiency)
HARRIED_BY = f"{HARRIED}.by"
HAWK = kind("telum/hawk", tick="weapons:ability/telum/hawk_strike/tick", setup="weapons:ability/telum/hawk_strike/setup")

function weapons:ability/telum/hawk_strike/start:
    begin("telum_hawk")

# as the archer, on the tick the move starts (the bow swung up and forward): the hawk is sent
function weapons:ability/telum/hawk_strike/send:
    look(HAWK_RANGE)
    execute unless entity @e[tag=weapons.aim] run return run function weapons:ability/telum/hawk_strike/none
    own("weapons.hawk")
    execute as @e[tag=weapons.own] run function weapons:ability/thing/remove
    execute as @e[tag=weapons.aim, limit=1] run function weapons:ability/telum/hawk_strike/prey
    execute positioned ~ ~4 ~:
        spawn(HAWK, HAWK_FLIGHT)
    function weapons:ability/look/done
    playsound minecraft:entity.phantom.swoop player @a ~ ~ ~ 0.9 1.5

function weapons:ability/telum/hawk_strike/none:
    function weapons:ability/look/done
    playsound minecraft:block.fire.extinguish player @s ~ ~ ~ 0.4 1.6
    function weapons:ability/refund

# as the enemy the hawk goes for
function weapons:ability/telum/hawk_strike/prey:
    eid()
    scoreboard players operation #prey weapons.calc = @s weapons.eid

function weapons:ability/telum/hawk_strike/setup:
    tag @s add weapons.hawk
    tag @s add weapons.pet
    scoreboard players operation @s weapons.t.target = #prey weapons.calc
    # the dive: its wings folded back
    dress("hawk", None, kind="model", size=HAWK_SIZE, centred=True, frames=(3,), glide=True, forever=True)

# every tick: it dives on its prey (weapons.t.a 0), then circles over it (1); a hawk whose
# prey is gone leaves. One a Whistling Arrow called (weapons.t.b 1, weapons:move/telum/attack)
# circles over the lure of its archer while there is one, then goes back to its prey
function weapons:ability/telum/hawk_strike/tick:
    execute if score @s weapons.t.b matches 1 run function weapons:ability/telum/hawk_strike/called
    execute unless entity @e[tag=weapons.sought]:
        seek()
    execute unless entity @e[tag=weapons.sought] run return run function weapons:ability/telum/hawk_strike/leave
    execute if score @s weapons.t.a matches 1 run function weapons:ability/telum/hawk_strike/circle
    execute if score @s weapons.t.a matches 0 run function weapons:ability/telum/hawk_strike/dive
    tag @e[tag=weapons.sought] remove weapons.sought

# as a hawk a Whistling Arrow called: the lure of its archer is what it circles over
function weapons:ability/telum/hawk_strike/called:
    scoreboard players operation #owner weapons.calc = @s weapons.t.owner
    execute as @e[type=minecraft:mannequin, tag=weapons.lure] if score @s weapons.t.owner = #owner weapons.calc run tag @s add weapons.sought
    execute unless entity @e[tag=weapons.sought] run scoreboard players set @s weapons.t.b 0

function weapons:ability/telum/hawk_strike/leave:
    finish()

function weapons:ability/telum/hawk_strike/dive:
    execute facing entity @e[tag=weapons.sought, limit=1] eyes run tp @s ^ ^ ^HAWK_SPEED ~ ~
    execute at @s positioned ~ ~-1.2 ~ unless entity @e[tag=weapons.sought, distance=..1.8] run return 0
    function weapons:ability/telum/hawk_strike/strike

# on its prey: the hit, and from now on it harries it
function weapons:ability/telum/hawk_strike/strike:
    scoreboard players set @s weapons.t.a 1
    # it beats its wings from now on, turned along its circle and banked into it
    dress("hawk", None, kind="model", size=HAWK_SIZE, centred=True, frames=(0, 1, 2, 1), ticks=2, glide=True, forever=True, turn=(90.0, 0.0, -18.0))
    tag @e[tag=weapons.sought] add weapons.target
    function weapons:node/telum/pets
    thing_hit(HAWK_FACTOR, away=False)
    # it harries its prey HARRY_TICKS × the Spell Duration of the archer (#t.life), and their
    # arrows deal HARRY_TAKEN grown by their Spell Efficiency (#boost) to it
    execute as @a[tag=weapons.master, limit=1] run function weapons:ability/telum/hawk_strike/harry_for
    scoreboard players operation @s weapons.t.life = @s weapons.t.age
    scoreboard players operation @s weapons.t.life += #t.life weapons.calc
    execute as @a[tag=weapons.master, limit=1]:
        brand(HARRIED, HARRY_TICKS)
    scoreboard players operation @e[tag=weapons.struck] HARRIED = #t.life weapons.calc
    scoreboard players operation @e[tag=weapons.struck] HARRY_X = #boost weapons.calc
    execute as @e[tag=weapons.struck] at @s:
        icon("mark_harried", "nature", 0, "harried")
    execute at @e[tag=weapons.struck] positioned ~ ~1 ~:
        vfx("claw", "nature", size=2.2)
    playsound minecraft:entity.phantom.bite player @a ~ ~ ~ 0.9 1.4
    execute at @e[tag=weapons.struck, sort=nearest, limit=1]:
        impact("cut", 1)

function weapons:ability/telum/hawk_strike/harry_for:
    lasting(HARRY_TICKS)
    boost(HARRY_TAKEN)

# as a harried enemy on the last tick of the harrying: its sign goes
function weapons:ability/telum/hawk_strike/unharried:
    unicon("harried")

function weapons:ability/telum/hawk_strike/circle:
    execute at @s run tp @s ~ ~ ~ ~HAWK_TURN 0
    execute at @e[tag=weapons.sought, limit=1] rotated as @s rotated ~ 0 positioned ^ ^2.8 ^1.6 run tp @s ~ ~ ~

# as a harried enemy about to take a hit: an arrow of who sent the hawk deals more
hook("mark_hit", "weapons:ability/telum/hawk_strike/harry", HARRIED)

function weapons:ability/telum/hawk_strike/harry:
    execute unless score #p.arrow weapons.calc matches 1 run return 0
    execute unless score @s HARRIED_BY = #p.owner weapons.calc run return 0
    scoreboard players operation #hit_damage weapons.calc *= @s HARRY_X
    scoreboard players operation #hit_damage weapons.calc /= #thousand weapons.calc

# ------------------------------------------------------------------ Kill Command
ability("telum", "kill_command")

function weapons:ability/telum/kill_command/start:
    begin("telum_command")

# as the archer, on the tick the move starts (the bow cut down at the target): the pets leap
function weapons:ability/telum/kill_command/command:
    look(COMMAND_RANGE)
    own("weapons.pet", "weapons.pack")
    scoreboard players set #go weapons.calc 0
    execute if entity @e[tag=weapons.aim] if entity @e[tag=weapons.pack] run scoreboard players set #go weapons.calc 1
    execute if score #go weapons.calc matches 1 run function weapons:ability/telum/kill_command/order
    execute if score #go weapons.calc matches 0 run playsound minecraft:block.fire.extinguish player @s ~ ~ ~ 0.4 1.6
    execute if score #go weapons.calc matches 0 run function weapons:ability/refund
    tag @e[tag=weapons.pack] remove weapons.pack
    function weapons:ability/look/done

function weapons:ability/telum/kill_command/order:
    tag @e[tag=weapons.aim, limit=1] add weapons.prey
    scoreboard players set #leap weapons.calc 0
    tag @s add weapons.master
    execute as @e[tag=weapons.pack] at @e[tag=weapons.prey, limit=1] run function weapons:ability/telum/kill_command/leap
    tag @s remove weapons.master
    execute at @e[tag=weapons.prey, limit=1] positioned ~ ~1 ~:
        vfx("burst", "nature", size=2.6)
    execute at @e[tag=weapons.prey, limit=1]:
        impact("cut", 1)
    tag @e[tag=weapons.prey] remove weapons.prey
    playsound minecraft:entity.wolf.growl player @a ~ ~ ~ 1 0.8

# as a pet, at the prey: on it at once, and its hit
function weapons:ability/telum/kill_command/leap:
    execute if entity @s[tag=weapons.wolf] run function weapons:ability/telum/kill_command/wolf
    execute if entity @s[tag=weapons.hawk] run function weapons:ability/telum/kill_command/hawk
    execute if entity @s[tag=weapons.wild_ally] run function weapons:node/telum/wild_call/leap
    execute positioned ~ ~1 ~:
        vfx("claw", "nature", size=2.0)

function weapons:ability/telum/kill_command/wolf:
    execute facing entity @s feet rotated ~ 0 positioned ^ ^ ^1.2 if block ~ ~ ~ #weapons:passable run tp @s ~ ~ ~ facing entity @e[tag=weapons.prey, limit=1] feet
    function weapons:ability/telum/call_wolf/send
    scoreboard players set @s weapons.t.b WOLF_EVERY
    tag @e[tag=weapons.prey] add weapons.target
    scoreboard players set #s.factor weapons.calc COMMAND_WOLF
    execute if score #leap weapons.calc matches 1 run scoreboard players set #s.factor weapons.calc WOLF_FACTOR
    scoreboard players set #s.push weapons.calc 0
    function weapons:node/telum/pets
    execute as @a[tag=weapons.master, limit=1] run function weapons:combat/strike

function weapons:ability/telum/kill_command/hawk:
    tp @s ~ ~1.6 ~
    scoreboard players set @s weapons.t.b 0
    execute as @e[tag=weapons.prey, limit=1] run function weapons:ability/telum/hawk_strike/prey
    scoreboard players operation @s weapons.t.target = #prey weapons.calc
    tag @e[tag=weapons.prey] add weapons.target
    scoreboard players set #s.factor weapons.calc COMMAND_HAWK
    execute if score #leap weapons.calc matches 1 run scoreboard players set #s.factor weapons.calc HAWK_PET
    scoreboard players set #s.push weapons.calc 0
    function weapons:node/telum/pets
    execute as @a[tag=weapons.master, limit=1] run function weapons:combat/strike

# Pack Volley (weapons:move/telum/volley_lands), as the archer, the enemy their arrow hit tagged
# weapons.prey: their pets leap on it, each for its own damage
function weapons:ability/telum/kill_command/volley:
    own("weapons.pet", "weapons.pack")
    function weapons:node/telum/wild_call/muster
    scoreboard players set #leap weapons.calc 1
    tag @s add weapons.master
    execute as @e[tag=weapons.pack] at @e[tag=weapons.prey, limit=1] run function weapons:ability/telum/kill_command/leap
    tag @s remove weapons.master
    tag @e[tag=weapons.pack] remove weapons.pack

# ------------------------------------------------------------------ Explosive Arrow
ability("telum", "explosive_arrow")
BOMB_LANDS = landing("weapons:ability/telum/explosive_arrow/lands")
BOMB = kind("telum/bomb", tick="weapons:ability/telum/explosive_arrow/tick", end="weapons:ability/telum/explosive_arrow/blow", setup="weapons:ability/telum/explosive_arrow/setup")

function weapons:ability/telum/explosive_arrow/start:
    begin("telum_explosive")

function weapons:ability/telum/explosive_arrow/loose:
    function weapons:combat/payload
    scoreboard players set #p.damage weapons.calc 0
    scoreboard players set #p.event weapons.calc BOMB_LANDS
    shot(0, 0, "arrow_bomb", None, kind="model", size=BOMB_SIZE, centred=True, ticks=2, glide=True, forever=True)
    playsound minecraft:entity.arrow.shoot player @a ~ ~ ~ 0.9 0.9
    playsound minecraft:entity.tnt.primed player @a ~ ~ ~ 0.5 1.6

# as the arrow where it stopped: it sticks there, on the enemy it touched or on the block
function weapons:ability/telum/explosive_arrow/lands:
    execute if score #landed weapons.calc matches 1 run tag @e[tag=weapons.target, sort=nearest, limit=1] add weapons.stuck
    execute as @a[tag=weapons.owner, limit=1] run function weapons:ability/telum/explosive_arrow/stick
    tag @e[tag=weapons.stuck] remove weapons.stuck

# as the archer, at that point: one more arrow on what carries a bomb of theirs makes that
# bomb stronger; otherwise a new bomb
function weapons:ability/telum/explosive_arrow/stick:
    scoreboard players set #seek weapons.calc 0
    execute as @e[tag=weapons.stuck, limit=1] run function weapons:ability/telum/explosive_arrow/carrier
    own("weapons.bomb")
    execute if score #seek weapons.calc matches 1.. as @e[tag=weapons.own] if score @s weapons.t.target = #seek weapons.calc run tag @s add weapons.same
    execute if score #seek weapons.calc matches 0 run tag @e[tag=weapons.own, scores={weapons.t.target=0}, distance=..(BOMB_SAME), sort=nearest, limit=1] add weapons.same
    tag @e[tag=weapons.own] remove weapons.own
    execute if entity @e[tag=weapons.same] run return run function weapons:ability/telum/explosive_arrow/more
    spawn(BOMB, BOMB_FUSE)

function weapons:ability/telum/explosive_arrow/carrier:
    eid()
    scoreboard players operation #seek weapons.calc = @s weapons.eid

function weapons:ability/telum/explosive_arrow/more:
    scoreboard players add @e[tag=weapons.same, limit=1] weapons.t.a 1
    execute at @e[tag=weapons.same, limit=1]:
        vfx("spark", "fire", size=1.2)
    tag @e[tag=weapons.same] remove weapons.same
    playsound minecraft:block.note_block.hat player @a ~ ~ ~ 1 1.4

# as the new bomb: the arrow as it flew, stuck where it stopped, its fuse burning
function weapons:ability/telum/explosive_arrow/setup:
    tag @s add weapons.bomb
    scoreboard players operation @s weapons.t.target = #seek weapons.calc
    dress("arrow_bomb", None, kind="model", size=BOMB_SIZE, centred=True, ticks=2, glide=True, forever=True)

# every tick: it stays on the enemy that carries it
function weapons:ability/telum/explosive_arrow/tick:
    particle minecraft:smoke ~ ~0.2 ~ 0.05 0.05 0.05 0.01 1
    execute unless score @s weapons.t.target matches 1.. run return 0
    seek()
    execute at @e[tag=weapons.sought, limit=1] run tp @s ~ ~1.2 ~
    tag @e[tag=weapons.sought] remove weapons.sought

# its fuse is over
function weapons:ability/telum/explosive_arrow/blow:
    scoreboard players set #s.factor weapons.calc BOMB_MORE
    scoreboard players operation #s.factor weapons.calc *= @s weapons.t.a
    scoreboard players add #s.factor weapons.calc BOMB_FACTOR
    execute as @a[tag=weapons.master, limit=1] run function weapons:node/telum/blasts/begin {reach: (BOMB_REACH * 1000)}
    scoreboard players set #s.push weapons.calc 0
    scoreboard players set #s.away weapons.calc 1
    around(BOMB_REACH)
    execute as @a[tag=weapons.master, limit=1] run function weapons:combat/strike
    vfx("burst", "fire", size=6.0)
    execute positioned ~ ~-0.8 ~:
        vfx("ring", "fire", kind="ground", size=6.0, ticks=1, reach=True)
    impact("blast", 2, reach=True)
    execute as @a[tag=weapons.master, limit=1] run function weapons:node/telum/blasts/done

# ------------------------------------------------------------------ Ballista
ability("telum", "ballista")
BALLISTA = kind("telum/ballista", tick="weapons:ability/telum/ballista/tick", end="weapons:ability/telum/ballista/gone", setup="weapons:ability/telum/ballista/setup", lasting=True)

function weapons:ability/telum/ballista/start:
    begin("telum_build")

# as the archer, on the tick the move starts (the bow brought down in front): the ballista stands
function weapons:ability/telum/ballista/build:
    cap("weapons.ballista", BALLISTA_MOST, "weapons:node/telum/salvage/torn")
    spawn(BALLISTA, BALLISTA_TICKS)
    playsound minecraft:block.wood.place player @a ~ ~ ~ 1 0.8
    playsound minecraft:item.crossbow.loading_end player @a ~ ~ ~ 1 0.7

# loaded: the frames of the model are shown by its shots (weapons.t.a: ticks since the last one)
function weapons:ability/telum/ballista/setup:
    tag @s add weapons.ballista
    advance(BALLISTA_AHEAD)
    dress("ballista", None, kind="model", size=BALLISTA_SIZE, frames=(0,), hold=True, glide=True, forever=True)

# every tick: it turns to the nearest enemy; every BALLISTA_EVERY ticks: a bolt of its owner's
# weapon at it
function weapons:ability/telum/ballista/tick:
    execute if score @s weapons.t.a matches 1.. run function weapons:ability/telum/ballista/wind
    nearest(BALLISTA_RANGE, "weapons.quarry")
    execute facing entity @e[tag=weapons.quarry, limit=1] feet rotated ~ 0 run tp @s ~ ~ ~ ~ ~
    execute if score @s weapons.t.b matches 1.. run scoreboard players remove @s weapons.t.b 1
    execute if score @s weapons.t.b matches 1.. run return run tag @e[tag=weapons.quarry] remove weapons.quarry
    execute unless entity @e[tag=weapons.quarry] run return run scoreboard players set @s weapons.t.b 5
    scoreboard players set @s weapons.t.b BALLISTA_EVERY
    scoreboard players set @s weapons.t.a 1
    frame(1)
    execute as @a[tag=weapons.master, limit=1] run function weapons:ability/telum/ballista/shoot
    tag @e[tag=weapons.quarry] remove weapons.quarry

# as a ballista that shot: its string forward, then wound back, then loaded again
function weapons:ability/telum/ballista/wind:
    scoreboard players add @s weapons.t.a 1
    execute if score @s weapons.t.a matches (BALLISTA_SPRUNG + 1):
        frame(2)
        playsound minecraft:item.crossbow.loading_middle player @a ~ ~ ~ 0.5 0.8
    execute if score @s weapons.t.a matches (BALLISTA_WOUND + 1):
        frame(0)
        playsound minecraft:item.crossbow.loading_end player @a ~ ~ ~ 0.5 0.9
        scoreboard players set @s weapons.t.a 0

# as its owner, at the ballista: the bolt leaves its rail
function weapons:ability/telum/ballista/shoot:
    function weapons:combat/payload
    scoreboard players set #p.arrow weapons.calc 1
    execute positioned ~ ~BALLISTA_RAIL ~ facing entity @e[tag=weapons.quarry, limit=1] eyes positioned ^ ^ ^0.6 summon minecraft:item_display run function BALLISTA_BOLT
    playsound minecraft:item.crossbow.shoot player @a ~ ~ ~ 0.8 0.9
    impact("shot", 1, shake=0)

function weapons:ability/telum/ballista/gone:
    execute positioned ~ ~1 ~:
        vfx("puff", "fire", size=2.0)

# ------------------------------------------------------------------ Blast Mine
ability("telum", "blast_mine")
MINE_LANDS = landing("weapons:ability/telum/blast_mine/lands")
MINE = kind("telum/mine", tick="weapons:ability/telum/blast_mine/tick", end="weapons:node/telum/salvage/mine_gone", setup="weapons:ability/telum/blast_mine/setup", lasting=True)

function weapons:ability/telum/blast_mine/start:
    begin("telum_mine")

function weapons:ability/telum/blast_mine/throw:
    function weapons:combat/payload
    scoreboard players set #p.damage weapons.calc 0
    scoreboard players set #p.gravity weapons.calc 7
    scoreboard players set #p.speed weapons.calc 2
    scoreboard players set #p.life weapons.calc MINE_FLIGHT
    scoreboard players set #p.event weapons.calc MINE_LANDS
    shot(0, -10, "mine", None, homing=False, kind="board", size=0.8, frames=(0,), glide=True, forever=True)
    playsound minecraft:entity.snowball.throw player @a ~ ~ ~ 0.8 0.6

# as the mine where it stopped: it stays there
function weapons:ability/telum/blast_mine/lands:
    execute as @a[tag=weapons.owner, limit=1] run function weapons:ability/telum/blast_mine/lay

function weapons:ability/telum/blast_mine/lay:
    cap("weapons.blast_mine", MINE_MOST, "weapons:node/telum/salvage/torn")
    spawn(MINE, MINE_TICKS)
    playsound minecraft:block.metal.place player @a ~ ~ ~ 0.9 1.2

function weapons:ability/telum/blast_mine/setup:
    tag @s add weapons.blast_mine
    settle()
    model("mine")

# every tick, once armed: its owner sneaks, and it goes off
function weapons:ability/telum/blast_mine/tick:
    execute if score @s weapons.t.age matches ..(MINE_ARM) run return 0
    execute unless entity @a[tag=weapons.master, predicate=weapons:sneaking] run return 0
    function weapons:ability/telum/blast_mine/blow

# as a mine that goes off (the owner's sneak, or Chain Reaction), at its position
function weapons:ability/telum/blast_mine/blow:
    execute if score @s weapons.t.age >= @s weapons.t.life run return 0
    execute as @a[tag=weapons.master, limit=1] run function weapons:node/telum/blasts/begin {reach: (MINE_REACH * 1000)}
    around(MINE_REACH)
    thing_hit(MINE_FACTOR)
    vfx("burst", "fire", size=8.0)
    execute positioned ~ ~0.08 ~:
        vfx("ring", "fire", kind="ground", size=8.0, ticks=1, reach=True)
    impact("blast", 2, reach=True)
    tag @s add weapons.node.blown
    finish()
    execute as @a[tag=weapons.master, limit=1] run function weapons:node/telum/blasts/done

# ================================================================== ultimates
# Cast with the node they need to be the ultimate in use and a full super (module
# weapons:abilities ultimate). What each does (as the player, at their position):
#   Snipe       held (3 s at most), then let go: one arrow, straight and twice as fast as the
#               others, 100% held for no time up to 600% held to the end; it goes through walls
#               up to 2 blocks thick (projectile value phase) and flies 80 blocks
#   Stampede    three beasts (a lane each, 2.4 blocks apart) run 25 blocks ahead in 1 s: 300%
#               once to every enemy they run into, thrown ahead and up
#   Blast Rain  where the player looks (RAIN_RANGE blocks at most), for 4 s, every RAIN_EVERY
#               ticks a blast from above at another point within 6 blocks: 60% within 2.5
#               blocks of it (20 blasts)
from weapons:abilities import channel, counter, hold, shove, ultimate
from landryl.abilities import scatter
from landryl.combat import PROJECTILE_MAX_STEPS

# ------------------------------------------------------------------ Snipe
ultimate("telum", "snipe")
LONGSHOT_LIMIT = 60
LONGSHOT_LOW = 1000
LONGSHOT_HIGH = 6000
LONGSHOT_LIFE = 20  # ticks: 80 blocks at PROJECTILE_MAX_STEPS
LONGSHOT_SIZE = 2.5  # times its own size the arrow of light is shown
LONGSHOT_WAKE = 10  # ticks a copy of the arrow stays where it flew: the arrow is too fast for the eye, its way is seen
LONGSHOT_LANDS = landing("weapons:ability/telum/snipe/lands")
LONGSHOT = channel("weapons:ability/telum/snipe/aim", "weapons:ability/telum/snipe/release", LONGSHOT_LIMIT)
LONGSHOT_HELD = counter("longshot_held")  # the ticks Snipe was held

function weapons:ability/telum/snipe/start:
    hold(LONGSHOT)
    begin("telum_aim")
    playsound minecraft:item.crossbow.loading_start player @a ~ ~ ~ 1 0.6

# every tick it is held: a light at the tip of the arrow, brighter at full draw
function weapons:ability/telum/snipe/aim:
    scoreboard players set @s weapons.busy 2
    execute anchored eyes positioned ^ ^ ^1.2 run particle minecraft:end_rod ~ ~ ~ 0.02 0.02 0.02 0 1 force
    execute if score @s weapons.channel_t matches (LONGSHOT_LIMIT - 1).. anchored eyes positioned ^ ^ ^1.2 run particle minecraft:dust{color: [1.0, 0.8, 0.2], scale: 1.5} ~ ~ ~ 0.05 0.05 0.05 0 2 force
    execute if score @s weapons.channel_t matches (LONGSHOT_LIMIT - 1) run playsound minecraft:block.note_block.chime player @s ~ ~ ~ 1 1.6

function weapons:ability/telum/snipe/release:
    scoreboard players operation @s LONGSHOT_HELD = @s weapons.channel_t
    begin("telum_snipe")

# the arrow: the share grows with the ticks it was held
function weapons:ability/telum/snipe/loose:
    function weapons:combat/payload
    scoreboard players set #p.arrow weapons.calc 1
    scoreboard players operation #s.factor weapons.calc = @s LONGSHOT_HELD
    execute if score #s.factor weapons.calc matches (LONGSHOT_LIMIT + 1).. run scoreboard players set #s.factor weapons.calc LONGSHOT_LIMIT
    scoreboard players set #t weapons.calc (LONGSHOT_HIGH - LONGSHOT_LOW)
    scoreboard players operation #s.factor weapons.calc *= #t weapons.calc
    scoreboard players set #t weapons.calc LONGSHOT_LIMIT
    scoreboard players operation #s.factor weapons.calc /= #t weapons.calc
    scoreboard players add #s.factor weapons.calc LONGSHOT_LOW
    function weapons:move/scale
    scoreboard players set #p.speed weapons.calc PROJECTILE_MAX_STEPS
    scoreboard players set #p.life weapons.calc LONGSHOT_LIFE
    scoreboard players set #p.phase weapons.calc 1
    scoreboard players set #p.event weapons.calc LONGSHOT_LANDS
    # an arrow of light (the model arrow) that leaves a copy of itself where it is, every tick: a line of arrows along its way
    shot(0, 0, "arrow", "gold", homing=False, kind="model", size=LONGSHOT_SIZE, centred=True, glide=True, forever=True, dust="gold", wake=wake("arrow", "gold", kind="model", size=LONGSHOT_SIZE, centred=True, life=LONGSHOT_WAKE))
    execute anchored eyes positioned ^ ^ ^1.5:
        vfx("burst", "gold", size=2.2)
        vfx("ring", "gold", kind="wall", size=3.0, ticks=1, level=False)
    playsound minecraft:item.crossbow.shoot player @a ~ ~ ~ 1 0.5
    playsound minecraft:entity.firework_rocket.blast_far player @a ~ ~ ~ 0.8 0.8
    impact("shot", 3)

# as the arrow where it hit an enemy (#landed 1) or stopped: the place is seen
function weapons:ability/telum/snipe/lands:
    vfx("burst", "gold", size=2.6)
    vfx("ring", "gold", kind="wall", size=3.0, ticks=1, level=False)
    execute if score #landed weapons.calc matches 1 at @e[tag=weapons.target, sort=nearest, limit=1]:
        impact("thrust", 2)

# ------------------------------------------------------------------ Stampede
ultimate("telum", "stampede")
HERD_TICKS = 20
HERD_SPEED = 1.25  # blocks a tick
HERD_LANE = 2.4
HERD_REACH = 1.8
HERD_FACTOR = 3000
HERD_SHOVE = 1.2
HERD_LIFT = 0.5
HERD_SIZE = 2.0  # times its own size a beast is shown: about 2 blocks tall and 3 long
HERD_HIT = counter("herd_hit")  # on an enemy: the weapons.pid of the player whose stampede ran into it
HERD = kind("telum/herd", tick="weapons:ability/telum/stampede/run", setup="weapons:ability/telum/stampede/beast")

function weapons:ability/telum/stampede/start:
    begin("telum_stampede")

function weapons:ability/telum/stampede/charge:
    scoreboard players operation #me weapons.calc = @s weapons.pid
    execute as @e[distance=..48, type=!#weapons:not_target, type=!player] if score @s HERD_HIT = #me weapons.calc run scoreboard players set @s HERD_HIT 0
    for herd_lane in (-HERD_LANE, 0, HERD_LANE):
        HERD_SIDE = herd_lane
        execute rotated ~ 0 positioned ^HERD_SIDE ^ ^-1:
            spawn(HERD, HERD_TICKS)
    playsound minecraft:entity.wolf.howl player @a ~ ~ ~ 1 0.8
    playsound minecraft:entity.ravager.step player @a ~ ~ ~ 1 0.6
    impact("roar", 3)

# as a new beast: a spectral beast at the gallop (the model beast)
function weapons:ability/telum/stampede/beast:
    tag @s add weapons.herd
    settle()
    dress("beast", "nature", kind="model", size=HERD_SIZE, ticks=2, glide=True, forever=True)

# every tick: ahead on the ground (up a step, down a drop, as far as weapons:terrain allows;
# stopped by a higher wall or a deeper drop); the enemies it runs into for the first time and
# sees take the hit and are thrown
HERD_STEP = crawl(HERD_SPEED)
function weapons:ability/telum/stampede/run:
    execute at @s run function HERD_STEP
    execute at @s run particle minecraft:block{block_state: "minecraft:dirt"} ~ ~0.1 ~ 0.4 0.1 0.4 0 6
    execute at @s run particle minecraft:cloud ~ ~0.2 ~ 0.3 0.1 0.3 0.02 1
    scoreboard players operation #owner weapons.calc = @s weapons.t.owner
    execute at @s as @e[distance=..(HERD_REACH), type=!#weapons:not_target, type=!player, tag=!weapons.thing] unless score @s HERD_HIT = #owner weapons.calc run tag @s add weapons.target
    execute at @s:
        sight()
    execute if entity @e[tag=weapons.target] at @s run function weapons:ability/telum/stampede/trample

function weapons:ability/telum/stampede/trample:
    scoreboard players operation @e[tag=weapons.target] HERD_HIT = #owner weapons.calc
    function weapons:node/telum/pets
    thing_hit(HERD_FACTOR, away=False)
    efficiency("weapons.master")
    execute rotated as @s as @e[tag=weapons.struck]:
        shove(HERD_SHOVE, HERD_LIFT, efficient=True)
    execute at @e[tag=weapons.struck] positioned ~ ~1 ~:
        vfx("claw", "nature", size=1.4)
    playsound minecraft:entity.wolf.growl player @a ~ ~ ~ 0.8 0.8
    execute at @e[tag=weapons.struck, sort=nearest, limit=1]:
        impact("slam", 1, shake=0)

# ------------------------------------------------------------------ Blast Rain
ultimate("telum", "blast_rain")
RAIN_RANGE = 30
RAIN_COUNT = 20
RAIN_EVERY = 4
RAIN_SPREAD = 6
RAIN_RADIUS = 2.5
RAIN_FACTOR = 600
RAIN_AHEAD = 2  # blasts before its own the arrow of a blast starts to fall
RAIN_HEIGHT = 24.0  # blocks it falls from
RAIN_GROUND = 8  # blocks up or down from the middle that a blast looks for the ground in its own column
# how far over the ground of a blast the arrow is seen falling from, and how tall its beam of
# fire is: the first pair whose fall fits under what is over the ground there (the sky, a roof)
RAIN_SKIES = ((RAIN_HEIGHT, 32.0), (12.0, 12.0), (6.0, 6.0), (3.0, 3.0))
RAIN_POINTS = scatter(RAIN_COUNT, RAIN_SPREAD)
# the rain is a thing on the ground of the point aimed at, shown as the circle of the volley;
# it lasts longer with the Spell Duration of the archer: the blasts go on, the points of the
# scatter coming round again
RAIN = kind("telum/rain", tick="weapons:ability/telum/blast_rain/fall", setup="weapons:ability/telum/blast_rain/setup", lasting=True)

function weapons:ability/telum/blast_rain/start:
    begin("telum_rain")

# where the volley falls: around the ground under the point aimed at (FALL_DEPTH blocks down at most)
function weapons:ability/telum/blast_rain/mark:
    look(RAIN_RANGE)
    scoreboard players set #drop weapons.calc FALL_DEPTH
    execute as @e[tag=weapons.point, limit=1] at @s run function weapons:terrain/ground
    execute at @e[tag=weapons.point, limit=1]:
        spawn(RAIN, (RAIN_COUNT * RAIN_EVERY))
        playsound minecraft:entity.firework_rocket.launch player @a ~ ~ ~ 1 0.6
    function weapons:ability/look/done
    # the volley leaves the bow; each blast breaks the ground where it falls
    impact("shot", 3)

# as the new rain: level, the circle of the volley on the ground, for as long as it lasts
function weapons:ability/telum/blast_rain/setup:
    tp @s ~ ~ ~ ~ 0
    dress("circle", "fire", kind="ground", size=(RAIN_SPREAD * 2.0 + RAIN_RADIUS), frames=(0, 1, 2, 3), ticks=3, hold=True, forever=True, offset=(0.0, 0.08, 0.0))

# every RAIN_EVERY ticks: the next blast, at its point of the scatter, on the ground there;
# the arrow of a blast is seen falling RAIN_AHEAD blasts before it (the first ones are not),
# when the rain still lasts then
function weapons:ability/telum/blast_rain/fall:
    scoreboard players operation #t weapons.calc = @s weapons.t.age
    scoreboard players set #n weapons.calc RAIN_EVERY
    scoreboard players operation #t weapons.calc %= #n weapons.calc
    execute unless score #t weapons.calc matches 1 run return 0
    scoreboard players operation #blast weapons.calc = @s weapons.t.age
    scoreboard players operation #blast weapons.calc /= #n weapons.calc
    scoreboard players operation #coming weapons.calc = #blast weapons.calc
    scoreboard players add #coming weapons.calc RAIN_AHEAD
    scoreboard players set #n weapons.calc RAIN_COUNT
    scoreboard players operation #blast weapons.calc %= #n weapons.calc
    scoreboard players operation #coming weapons.calc %= #n weapons.calc
    scoreboard players operation #t weapons.calc = @s weapons.t.age
    scoreboard players add #t weapons.calc (RAIN_AHEAD * RAIN_EVERY)
    execute if score #t weapons.calc > @s weapons.t.life run scoreboard players set #coming weapons.calc -1
    for rain_index in range(RAIN_COUNT):
        RAIN_INDEX = rain_index
        RAIN_X = RAIN_POINTS[rain_index][0]
        RAIN_Z = RAIN_POINTS[rain_index][1]
        execute if score #blast weapons.calc matches (RAIN_INDEX) positioned ~RAIN_X ~ ~RAIN_Z run function weapons:ability/telum/blast_rain/landed
        execute if score #coming weapons.calc matches (RAIN_INDEX) positioned ~RAIN_X ~ ~RAIN_Z run function weapons:ability/telum/blast_rain/falling

# at the point of a blast in its column, level with the middle: the ground there
# (RAIN_GROUND blocks up or down at most); then, when the place RAIN_HEIGHT blocks over that
# ground is free, from there down onto the first block the arrow meets (a roof, a tree, or that
# ground); and what is over it (#rise: free half blocks, the fall of RAIN_HEIGHT at most). A
# marker tagged weapons.rain_point is left where the blast falls.
function weapons:ability/telum/blast_rain/ground:
    scoreboard players set #drop weapons.calc RAIN_GROUND
    execute summon minecraft:marker run function weapons:ability/telum/blast_rain/point

function weapons:ability/telum/blast_rain/point:
    tag @s add weapons.rain_point
    function weapons:terrain/ground
    execute at @s positioned ~ ~RAIN_HEIGHT ~ if predicate weapons:free run function weapons:ability/telum/blast_rain/from_sky
    execute at @s summon minecraft:marker run function weapons:ability/telum/blast_rain/sky

# as the marker of a blast, RAIN_HEIGHT blocks over its ground: down onto the first block there
function weapons:ability/telum/blast_rain/from_sky:
    tp @s ~ ~ ~
    scoreboard players set #drop weapons.calc (round(RAIN_HEIGHT) + 1)
    execute at @s run function weapons:terrain/ground

function weapons:ability/telum/blast_rain/sky:
    rise(RAIN_HEIGHT)
    kill @s

function weapons:ability/telum/blast_rain/landed:
    function weapons:ability/telum/blast_rain/ground
    execute at @e[type=minecraft:marker, tag=weapons.rain_point, limit=1] run function weapons:ability/telum/blast_rain/blast
    kill @e[type=minecraft:marker, tag=weapons.rain_point]

function weapons:ability/telum/blast_rain/falling:
    function weapons:ability/telum/blast_rain/ground
    execute at @e[type=minecraft:marker, tag=weapons.rain_point, limit=1] run function weapons:ability/telum/blast_rain/arrow
    kill @e[type=minecraft:marker, tag=weapons.rain_point]

# an explosive arrow comes down from the sky (or from under a roof) on the ground of a blast to come
function weapons:ability/telum/blast_rain/arrow:
    for rain_fall, rain_beam in RAIN_SKIES:
        RAIN_FALL_HALVES = round(rain_fall * 2)
        execute if score #rise weapons.calc matches (RAIN_FALL_HALVES).. run return run function f"weapons:ability/telum/blast_rain/arrow/{round(rain_fall)}"
    function f"weapons:ability/telum/blast_rain/arrow/{round(RAIN_SKIES[-1][0])}"

for rain_fall, rain_beam in RAIN_SKIES:
    function f"weapons:ability/telum/blast_rain/arrow/{round(rain_fall)}":
        vfx("arrow_bomb", None, kind="model", size=1.6, centred=True, frames=(0, 1), ticks=2, life=(RAIN_AHEAD * RAIN_EVERY), offset=(0.0, rain_fall, 0.0), drift=(0.0, -rain_fall, 0.0), turn=(0.0, -90.0, 0.0))
    function f"weapons:ability/telum/blast_rain/beam/{round(rain_fall)}":
        sky_beam("fire", 1.6, rain_beam, 1)

function weapons:ability/telum/blast_rain/blast:
    execute as @a[tag=weapons.master, limit=1] run function weapons:node/telum/blasts/begin {reach: (int(RAIN_RADIUS * 1000))}
    around(RAIN_RADIUS)
    thing_hit(RAIN_FACTOR)
    function weapons:ability/telum/blast_rain/beam
    vfx("burst", "fire", size=3.0)
    impact("blast", 2, shake=30, reach=True)
    execute as @a[tag=weapons.master, limit=1] run function weapons:node/telum/blasts/done

# the beam of fire over a blast, as tall as fits over its ground (#rise)
function weapons:ability/telum/blast_rain/beam:
    for rain_fall, rain_beam in RAIN_SKIES:
        RAIN_FALL_HALVES = round(rain_fall * 2)
        execute if score #rise weapons.calc matches (RAIN_FALL_HALVES).. run return run function f"weapons:ability/telum/blast_rain/beam/{round(rain_fall)}"
    function f"weapons:ability/telum/blast_rain/beam/{round(RAIN_SKIES[-1][0])}"

# ================================================================== sub effects, keystones, passives
# What the other nodes of the tree do (landryl/nodes.py): a module for each style
from weapons:nodes/telum_marksman import make_marksman
from weapons:nodes/telum_beastmaster import make_beastmaster
from weapons:nodes/telum_saboteur import make_saboteur

make_marksman()
make_beastmaster()
make_saboteur()

panel("telum")
