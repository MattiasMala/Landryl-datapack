# Gladius. As a player whose weapon is ready to attack (weapons:combat/attack), at their position:
# picks the move. The attack is a sweep that hits a cone of 90 degrees, 3 blocks long, from the
# right and then from the left (moves and their ticks: landryl/moves.py MOVES).
# Moveset nodes (definitions/tree_gladius.bolt):
#   Third Stroke     every third sweep is a thrust: a line 5 blocks long for 150%
#   Wide Arc         the sweep covers 150 degrees
#   Crusader Strike  every fourth sweep is a blow from above for 180%; when it hits an enemy it
#                    heals 4% of the max health
#   Guard Stance     sneaking with the button held: no attack, hits from the front deal 60% less
#                    (weapons:health/hurt); the next sweep deals 30% more per hit blocked, up to 3.
#                    It starts in weapons:combat/attack, before the cooldown is looked at.
#   Aerial Combo     in mid-air: the point down until the landing, then a hit all around
#   Flowing Blade    each sweep carries one block forward; every third is a spin that hits all around
# The attacks a count brings are seen (effects: module weapons:vfx): a needle for the thrust, a
# cut of light and a pillar from the sky on each enemy for the blow, a ring for the spin; the hits the guard blocked are
# small shields over the player until the sweep that uses them.
# Third Stroke and Flowing Blade both change the third sweep: with both, it is the spin when the
# ultimate in use is the one of Flowing Blade's style, the thrust otherwise.
from weapons:moves import every, owned, strike, style_of
from weapons:abilities import clear
from weapons:vfx import sky_beam, vfx
from weapons:impact import impact
from landryl.tree import ultimate_objective

THIRD_STROKE = owned("gladius", "third_stroke")
WIDE_ARC = owned("gladius", "wide_arc")
CRUSADER_STRIKE = owned("gladius", "crusader_strike")
AERIAL_COMBO = owned("gladius", "aerial_combo")
FLOWING_BLADE = owned("gladius", "flowing_blade")
ULTIMATE = ultimate_objective("gladius")
FLOWING_STYLE = style_of("gladius", "flowing_blade")
THRUST_FACTOR = 1500
BLOW_FACTOR = 1800
BLOW_HEAL = 80  # hundredths of the 20 vanilla HP: 4% of the max health (weapons:health/heal)
GUARD_TAKEN = 400  # thousandths of a hit from the front taken while guarding
GUARD_BONUS = 300  # thousandths added to the next sweep per hit blocked
GUARD_HITS = 3
DIVE_TICKS = 100  # a dive that never lands ends by itself
STEP = 2  # half blocks

execute if predicate weapons:airborne if score @s AERIAL_COMBO matches 1.. run return run function weapons:move/gladius/dive
scoreboard players add @s weapons.combo 1
execute if score @s weapons.guard matches 1.. run function weapons:move/gladius/guard_bonus
execute if score @s FLOWING_BLADE matches 1.. run function weapons:move/gladius/step
every(4)
execute if score #n weapons.calc matches 0 if score @s CRUSADER_STRIKE matches 1.. run return run function weapons:move/start/gladius_blow
every(3)
execute if score #n weapons.calc matches 0 if function weapons:move/gladius/third run return 1
every(2)
execute if score #n weapons.calc matches 0 if score @s WIDE_ARC matches 1.. run return run function weapons:move/start/gladius_wide_left
execute if score #n weapons.calc matches 0 run return run function weapons:move/start/gladius_sweep_left
execute if score @s WIDE_ARC matches 1.. run return run function weapons:move/start/gladius_wide
function weapons:move/start/gladius_sweep

# the third sweep: 1 when a node changes it
function weapons:move/gladius/third:
    execute if score @s FLOWING_BLADE matches 1.. if score @s THIRD_STROKE matches 1.. if score @s ULTIMATE matches (FLOWING_STYLE) run return run function weapons:move/start/gladius_spin
    execute if score @s THIRD_STROKE matches 1.. run return run function weapons:move/start/gladius_thrust
    execute if score @s FLOWING_BLADE matches 1.. run return run function weapons:move/start/gladius_spin
    return 0

function weapons:move/gladius/guard_bonus:
    scoreboard players set #t weapons.calc GUARD_BONUS
    scoreboard players operation #t weapons.calc *= @s weapons.guard
    scoreboard players operation #m.factor weapons.calc += #t weapons.calc
    scoreboard players set @s weapons.guard 0
    clear("weapons.guard")
    execute anchored eyes positioned ^ ^-0.3 ^1 anchored feet:
        vfx("burst", "gold", size=1.6)

function weapons:move/gladius/step:
    scoreboard players set #dash weapons.calc STEP
    function weapons:move/dash

function weapons:move/gladius/dive:
    scoreboard players set @s weapons.charge 0
    return run function weapons:move/start/gladius_dive

# --- what the moves do (as the player, at their position)
function weapons:move/gladius/sweep:
    function weapons:move/gladius/arc
    strike(1000)
    playsound minecraft:entity.player.attack.sweep player @a ~ ~ ~ 0.8 1

# the enemies in the sweep get the tag weapons.target
function weapons:move/gladius/arc:
    execute if score @s WIDE_ARC matches 1.. anchored eyes positioned ^ ^ ^ anchored feet run function weapons:move/area/cone_75_3
    execute unless score @s WIDE_ARC matches 1.. anchored eyes positioned ^ ^ ^ anchored feet run function weapons:move/area/cone_45_3

function weapons:move/gladius/thrust:
    execute anchored eyes positioned ^ ^ ^ anchored feet run function weapons:move/area/line_5
    strike(THRUST_FACTOR)
    execute anchored eyes positioned ^-0.2 ^-0.3 ^0.5 anchored feet:
        vfx("thrust", "fire", kind="beam", size=0.6, length=5.0, ticks=1)
    playsound minecraft:entity.player.attack.strong player @a ~ ~ ~ 0.8 1

function weapons:move/gladius/blow:
    function weapons:move/gladius/arc
    strike(BLOW_FACTOR)
    execute positioned ~ ~1.1 ~:
        vfx("slash", "gold", kind="ground", size=5.4, bank=90, ticks=1)
    execute at @e[tag=weapons.struck]:
        sky_beam("gold", 1.0)
    execute at @e[tag=weapons.struck, sort=nearest, limit=1]:
        impact("holy", 1)
    playsound minecraft:entity.player.attack.crit player @a ~ ~ ~ 0.9 1
    execute if score #s.count weapons.calc matches 1.. run function weapons:move/gladius/mend

# Crusader Strike: the blow hit an enemy
function weapons:move/gladius/mend:
    scoreboard players set #delta weapons.calc BLOW_HEAL
    function weapons:health/heal
    execute positioned ~ ~1 ~:
        vfx("heal", "gold", size=1.2)
    playsound minecraft:block.amethyst_block.chime player @a ~ ~ ~ 0.8 1.2

function weapons:move/gladius/spin:
    execute positioned ~ ~1 ~ rotated ~ 0 run function weapons:move/area/circle_3
    strike(1000)
    execute positioned ~ ~1 ~:
        vfx("spin", "wind", kind="ground", size=7.0, ticks=1)
    playsound minecraft:entity.player.attack.sweep player @a ~ ~ ~ 0.9 0.8

# Aerial Combo, every tick of the dive: it ends on the ground (or in water, or flying)
function weapons:move/gladius/diving:
    scoreboard players add @s weapons.charge 1
    execute unless predicate weapons:airborne run return run function weapons:move/gladius/land
    execute if score @s weapons.charge matches (DIVE_TICKS).. run function weapons:move/finish

function weapons:move/gladius/land:
    function weapons:move/defaults
    function weapons:move/start/gladius_land

# Guard Stance, every tick of the guard: it stays up while the player sneaks and holds the button
function weapons:move/gladius/guarding:
    scoreboard players set @s weapons.guarding 2
    execute unless predicate weapons:sneaking run return run function weapons:move/gladius/lower
    execute unless score @s weapons.holding matches 1.. run function weapons:move/gladius/lower

function weapons:move/gladius/lower:
    scoreboard players set @s weapons.busy 0
    function weapons:move/finish

# Guard Stance, as a player hit while the guard is up (weapons:health/hurt; #damage: the hit):
# a hit from the front deals less and counts for the next sweep. The attacker is in front when
# it is nearer to a point far ahead of the player than the player is. A fall has no attacker.
function weapons:move/gladius/block:
    execute if score @s weapons.hit.fall matches 1.. run return 0
    scoreboard players set #front weapons.calc 0
    execute rotated ~ 0 positioned ^ ^ ^1000 on attacker if entity @s[distance=..1000] run scoreboard players set #front weapons.calc 1
    execute if score #front weapons.calc matches 0 run return 0
    scoreboard players set #t weapons.calc GUARD_TAKEN
    scoreboard players operation #damage weapons.calc *= #t weapons.calc
    scoreboard players operation #damage weapons.calc /= #thousand weapons.calc
    execute unless score @s weapons.guard matches (GUARD_HITS).. run scoreboard players add @s weapons.guard 1
    function weapons:move/gladius/guard_show
    execute rotated ~ 0 positioned ^ ^1.2 ^0.9:
        vfx("shield", "gold", kind="wall", size=1.3, frames=(3,), ticks=4, level=True)
    playsound minecraft:item.shield.block player @a ~ ~ ~ 0.8 1

# as the player: a small shield over them for each hit the guard blocked
function weapons:move/gladius/guard_show:
    clear("weapons.guard")
    for blocked in range(GUARD_HITS):
        BLOCKED = blocked + 1
        GUARD_OFFSET = (round(0.45 * (blocked - (GUARD_HITS - 1) / 2), 3), 2.3, 0.0)
        execute if score @s weapons.guard matches (BLOCKED)..:
            vfx("shield", "gold", kind="board", size=0.4, frames=(1,), forever=True, follow="owner", offset=GUARD_OFFSET, label="weapons.guard")
