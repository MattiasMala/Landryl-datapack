# Focus. As a player whose weapon is ready to attack (weapons:combat/attack), at their position:
# picks the move. The attack is a bolt that flies straight and hits the first entity it meets;
# it leaves on the first tick of the move (moves and their ticks: landryl/moves.py MOVES).
# Moveset nodes (definitions/tree_focus.bolt):
#   Charged Bolt    the button kept held charges the bolt for 2 s at most: up to 250% damage, and
#                   from half a second of charge it bursts within 2 blocks. The bolt of the press
#                   itself is not charged.
#   Flame Fan       every third bolt is three bolts in a fan
#   Arcane Barrage  each bolt gives a charge, 4 at most (the beam: one every BEAM_CHARGE hits);
#                   sneaking with charges: one bolt a tick for each, 60% damage each
#   Wand Beam       the attack is a beam 20 blocks long through every enemy: one hit every
#                   BEAM_TICKS ticks, each for the share of the weapon's hit that keeps the damage
#                   per second the same
#   Halo            every fifth bolt deals 80% within 4 blocks of where it lands
#   Mending Bolt    the bolts fly through other players and heal each 2% of their max health
# What a count brings is seen (effects: module weapons:vfx): flames at the staff for the fan,
# an orb over the player for each charge of the barrage, a circle at the staff and a ring of
# light where it lands for the halo.
# Wand Beam replaces the bolts the other nodes change: when one of those nodes is bought and the
# ultimate in use is the one of its style, the attack stays a bolt.
from weapons:moves import charge_factor, every, owned, shoot, strike, style_of
from weapons:abilities import clear, landing
from weapons:vfx import vfx
from landryl.moves import CHARGE_TICKS
from landryl.tree import ultimate_objective

CHARGED_BOLT = owned("focus", "charged_bolt")
FLAME_FAN = owned("focus", "flame_fan")
ARCANE_BARRAGE = owned("focus", "arcane_barrage")
WAND_BEAM = owned("focus", "wand_beam")
HALO = owned("focus", "halo")
MENDING_BOLT = owned("focus", "mending_bolt")
ULTIMATE = ultimate_objective("focus")
BOLT_NODES = ["charged_bolt", "flame_fan", "halo", "mending_bolt"]
FULL_CHARGE = CHARGE_TICKS["focus"]
BURST_CHARGE = 10  # ticks of charge from which the bolt bursts
CHARGED_BURST = 2  # blocks
FAN_ANGLE = 12  # degrees between two bolts of the fan
BARRAGE_MAX = 4
BARRAGE_FACTOR = 600
BEAM_TICKS = 4  # between two hits of the beam
BEAM_SHARE = BEAM_TICKS * 1000
BEAM_CHARGE = 3  # hits of the beam for one Arcane Barrage charge
HALO_FACTOR = 800
HALO_BURST = 4  # blocks
MEND_HEAL = 40  # hundredths of the 20 vanilla HP: 2% of the max health (weapons:health/heal)
HALO_LANDS = landing("weapons:move/focus/halo_lands")

execute if predicate weapons:sneaking if score @s ARCANE_BARRAGE matches 1.. if score @s weapons.barrage matches 1.. run return run function weapons:move/start/focus_barrage
execute if function weapons:move/focus/beams run return run function weapons:move/focus/beam_start
execute if score @s CHARGED_BOLT matches 1.. if score @s weapons.held_for matches 2.. run return run function weapons:move/focus/gather
function weapons:move/focus/pick

# 1 when the attack is the beam
function weapons:move/focus/beams:
    execute unless score @s WAND_BEAM matches 1.. run return 0
    for node_key in BOLT_NODES:
        BOLT_NODE = owned("focus", node_key)
        BOLT_STYLE = style_of("focus", node_key)
        execute if score @s ULTIMATE matches (BOLT_STYLE) if score @s BOLT_NODE matches 1.. run return 0
    return 1

function weapons:move/focus/beam_start:
    scoreboard players add @s weapons.combo 1
    every(BEAM_CHARGE)
    execute if score #n weapons.calc matches 0 run function weapons:move/focus/charge_up
    function weapons:move/start/focus_beam
    # the cooldown just set is the time between two attacks: this hit is BEAM_TICKS of it
    scoreboard players set @s weapons.m.factor BEAM_SHARE
    scoreboard players operation @s weapons.m.factor /= @s weapons.cooldown
    scoreboard players set @s weapons.cooldown BEAM_TICKS
    scoreboard players set @s weapons.m.interval BEAM_TICKS
    return 1

# Arcane Barrage: one more charge
function weapons:move/focus/charge_up:
    execute if score @s ARCANE_BARRAGE matches 1.. unless score @s weapons.barrage matches (BARRAGE_MAX).. run scoreboard players add @s weapons.barrage 1
    execute if score @s ARCANE_BARRAGE matches 1.. run function weapons:move/focus/charges

# as the player: an orb over them for each charge of the barrage
function weapons:move/focus/charges:
    clear("weapons.barrage")
    for charge in range(BARRAGE_MAX):
        CHARGES = charge + 1
        CHARGE_OFFSET = (round(0.45 * (charge - (BARRAGE_MAX - 1) / 2), 3), 2.3, 0.0)
        execute if score @s weapons.barrage matches (CHARGES)..:
            vfx("orb", "arcane", kind="board", size=0.35, ticks=3, forever=True, follow="owner", offset=CHARGE_OFFSET, label="weapons.barrage")

function weapons:move/focus/gather:
    scoreboard players set @s weapons.charge 0
    return run function weapons:move/start/focus_charge

# Charged Bolt, every tick of the charge: let go at the full charge or when the button is released
function weapons:move/focus/charging:
    scoreboard players add @s weapons.charge 1
    execute if score @s weapons.charge matches (FULL_CHARGE).. run return run function weapons:move/focus/release
    execute unless score @s weapons.holding matches 1.. run function weapons:move/focus/release

function weapons:move/focus/release:
    function weapons:move/defaults
    charge_factor("focus")
    execute if score @s weapons.charge matches (BURST_CHARGE).. run scoreboard players set #m.level weapons.calc 1
    scoreboard players set @s weapons.charge 0
    function weapons:move/focus/pick

function weapons:move/focus/pick:
    scoreboard players add @s weapons.combo 1
    function weapons:move/focus/charge_up
    every(5)
    execute if score #n weapons.calc matches 0 if score @s HALO matches 1.. run scoreboard players set #m.flag weapons.calc 1
    execute if score #m.level weapons.calc matches 1.. run return run function weapons:move/start/focus_release
    every(3)
    execute if score #n weapons.calc matches 0 if score @s FLAME_FAN matches 1.. run return run function weapons:move/start/focus_fan
    return run function weapons:move/start/focus_bolt

# --- what the moves do (as the player, at their position)
# what a bolt of this move carries
function weapons:move/focus/load:
    scoreboard players set #main weapons.calc 1
    function weapons:combat/payload
    scoreboard players operation #s.factor weapons.calc = @s weapons.m.factor
    execute if score @s weapons.m.flag matches 1 run function weapons:move/focus/ring
    function weapons:move/scale
    execute if score @s weapons.m.level matches 1.. unless score #p.burst weapons.calc matches 1.. run scoreboard players set #p.burst weapons.calc CHARGED_BURST
    execute if score @s MENDING_BOLT matches 1.. run scoreboard players set #p.mend weapons.calc MEND_HEAL

# Halo
function weapons:move/focus/ring:
    scoreboard players set #t weapons.calc HALO_FACTOR
    scoreboard players operation #s.factor weapons.calc *= #t weapons.calc
    scoreboard players operation #s.factor weapons.calc /= #thousand weapons.calc
    scoreboard players set #p.burst weapons.calc HALO_BURST
    scoreboard players set #p.event weapons.calc HALO_LANDS
    execute anchored eyes positioned ^ ^-0.2 ^1 anchored feet:
        vfx("circle", "gold", kind="wall", size=1.1, frames=(3,), ticks=3, level=False)

# as the bolt of a halo where it landed
function weapons:move/focus/halo_lands:
    vfx("burst", "gold", size=2.0)
    execute positioned ~ ~-0.6 ~:
        vfx("ring", "gold", kind="ground", size=8.0, ticks=1)
    execute as @a[tag=weapons.owner, limit=1] run function weapons:node/focus/lantern/light

function weapons:move/focus/bolt:
    function weapons:move/focus/load
    shoot("focus_bolt")
    playsound minecraft:entity.evoker.cast_spell player @a ~ ~ ~ 0.6 1.8

function weapons:move/focus/fan:
    function weapons:move/focus/load
    shoot("focus_bolt", -FAN_ANGLE)
    shoot("focus_bolt")
    shoot("focus_bolt", FAN_ANGLE)
    for flame_angle in (-FAN_ANGLE, 0, FAN_ANGLE):
        FLAME_ANGLE = flame_angle
        execute anchored eyes rotated ~FLAME_ANGLE ~ positioned ^ ^-0.25 ^0.9 anchored feet:
            vfx("flame", "fire", kind="wall", size=0.7, grow=0.5, drift=(0.0, 0.0, 1.6), ticks=1, level=False)
    playsound minecraft:entity.evoker.cast_spell player @a ~ ~ ~ 0.7 1.5

# Arcane Barrage: one bolt for one charge
function weapons:move/focus/volley:
    execute unless score @s weapons.barrage matches 1.. run return 0
    scoreboard players remove @s weapons.barrage 1
    function weapons:move/focus/charges
    scoreboard players set #main weapons.calc 1
    function weapons:combat/payload
    scoreboard players set #s.factor weapons.calc BARRAGE_FACTOR
    function weapons:move/scale
    execute if score @s MENDING_BOLT matches 1.. run scoreboard players set #p.mend weapons.calc MEND_HEAL
    shoot("focus_bolt")
    playsound minecraft:entity.evoker.cast_spell player @a ~ ~ ~ 0.5 2

function weapons:move/focus/beam:
    execute anchored eyes positioned ^ ^ ^ anchored feet run function weapons:move/area/line_20
    strike(1000)
    playsound minecraft:block.amethyst_block.resonate player @a ~ ~ ~ 0.5 1.6
    # the beam of an Arcanist with Refraction bounces once off glass, ice and water (weapons:node/focus/refraction)
    execute if score @s weapons.node.focus.refraction matches 1.. run function weapons:node/focus/refraction/beam
