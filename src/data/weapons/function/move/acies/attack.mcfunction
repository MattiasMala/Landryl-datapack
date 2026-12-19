# Acies. As a player whose weapon is ready to attack (weapons:combat/attack), at their position:
# picks the move. The attack is a stab at the first enemy on the view line, 3 blocks away at
# most, with one hand and then the other (moves and their ticks: landryl/moves.py MOVES).
# Moveset nodes (definitions/tree_acies.bolt):
#   Twin Fangs          every third stab strikes twice (two needles are seen, and a cross on the enemy)
#   Coup de Grace       sneaking: a slower stab (twice the cooldown) for 250%, a critical hit on
#                       an enemy below half health
#   Finishing Flourish  after three stabs in a row on one enemy, a slash that hits a cone
#   Slide Cut           sprinting, with an enemy in reach: through it, then the stab from behind
#   Vanishing Strike    after three stabs in a row on one enemy, the next attack starts behind it
#   Long Shadow         5 blocks instead of 3
# The third stab in a row on an enemy leaves a spark over it when a node makes the next attack
# a special one (effects: module weapons:vfx).
from weapons:moves import every, owned, strike
from weapons:vfx import vfx
from landryl.moves import move_id

TWIN_FANGS = owned("acies", "twin_fangs")
COUP_DE_GRACE = owned("acies", "coup_de_grace")
FINISHING_FLOURISH = owned("acies", "finishing_flourish")
SLIDE_CUT = owned("acies", "slide_cut")
VANISHING_STRIKE = owned("acies", "vanishing_strike")
LONG_SHADOW = owned("acies", "long_shadow")
COUP_COOLDOWN = 2000  # thousandths of the weapon's cooldown
COUP_FACTOR = 2500
STREAK = 3  # stabs in a row on one enemy before the special one
VANISH_RANGE = 8  # blocks: how far the enemy of the last stabs can be to get behind it
TWIN = move_id("acies_twin")

execute if predicate weapons:sneaking if score @s COUP_DE_GRACE matches 1.. run return run function weapons:move/acies/heavy
execute if predicate weapons:sprinting if score @s SLIDE_CUT matches 1.. if function weapons:move/acies/in_reach run return run function weapons:move/start/acies_slide
scoreboard players add @s weapons.combo 1
execute if score @s weapons.streak matches (STREAK).. if function weapons:move/acies/fourth run return 1
every(3)
execute if score #n weapons.calc matches 0 if score @s TWIN_FANGS matches 1.. run return run function weapons:move/start/acies_twin
every(2)
execute if score #n weapons.calc matches 0 run return run function weapons:move/start/acies_stab_left
function weapons:move/start/acies_stab

function weapons:move/acies/heavy:
    scoreboard players set #cool weapons.calc COUP_COOLDOWN
    return run function weapons:move/start/acies_coup

# the enemy on the view line gets the tag weapons.target
function weapons:move/acies/reach:
    execute if score @s LONG_SHADOW matches 1.. anchored eyes positioned ^ ^ ^ anchored feet run function weapons:move/area/single_5
    execute unless score @s LONG_SHADOW matches 1.. anchored eyes positioned ^ ^ ^ anchored feet run function weapons:move/area/single_3

# 1 when there is an enemy to stab
function weapons:move/acies/in_reach:
    function weapons:move/acies/reach
    execute store result score #n weapons.calc if entity @e[tag=weapons.target]
    tag @e[tag=weapons.target] remove weapons.target
    execute if score #n weapons.calc matches 1.. run return 1
    return 0

# after STREAK stabs on one enemy: 1 when a node makes this attack a special one
function weapons:move/acies/fourth:
    execute unless score @s FINISHING_FLOURISH matches 1.. unless score @s VANISHING_STRIKE matches 1.. run return 0
    scoreboard players set @s weapons.streak 0
    execute if score @s VANISHING_STRIKE matches 1.. run function weapons:move/acies/vanish
    execute if score @s FINISHING_FLOURISH matches 1.. run return run function weapons:move/start/acies_flourish
    return run function weapons:move/start/acies_stab

# Vanishing Strike: behind the enemy of the last stabs, when it is still near and a body
# could go there in a straight line (weapons:move/behind); with no free way the player stays,
# and the stab is a plain one from here. When the player did move (this function runs where
# they were), smoke where they left and where they are now
function weapons:move/acies/vanish:
    scoreboard players operation #id weapons.calc = @s weapons.streak_id
    execute as @e[type=!#weapons:not_target, type=!player, distance=..(VANISH_RANGE)] if score @s weapons.eid = #id weapons.calc run tag @s add weapons.aim
    function weapons:move/behind
    execute if score #way weapons.calc matches 1 run playsound minecraft:entity.enderman.teleport player @a ~ ~ ~ 0.4 1.8
    execute if score #way weapons.calc matches 1 run function weapons:node/acies/one_by_one/stepped
    execute unless entity @s[distance=..0.1] positioned ~ ~1 ~:
        vfx("puff", "shadow", size=1.8)
    execute unless entity @s[distance=..0.1] at @s positioned ~ ~1 ~:
        vfx("puff", "shadow", size=1.8)
    tag @e[tag=weapons.aim] remove weapons.aim

# --- what the moves do (as the player, at their position)
function weapons:move/acies/stab:
    function weapons:move/acies/reach
    strike(1000)
    function weapons:move/acies/streak
    execute if score @s weapons.move matches (TWIN) run function weapons:move/acies/fangs
    playsound minecraft:entity.player.attack.strong player @a ~ ~ ~ 0.8 1.3
    function weapons:ability/stab

# the stabs in a row on one enemy, after a stab (#s.count: 0 when it hit nothing); an enemy
# the stab killed ends them
function weapons:move/acies/streak:
    execute if score #s.count weapons.calc matches 0 run return run scoreboard players set @s weapons.streak 0
    execute unless entity @e[tag=weapons.struck, limit=1] run return run scoreboard players set @s weapons.streak 0
    execute as @e[tag=weapons.struck, limit=1] unless score @s weapons.eid matches 1.. run function weapons:move/new_eid
    scoreboard players operation #id weapons.calc = @e[tag=weapons.struck, limit=1] weapons.eid
    execute unless score @s weapons.streak_id = #id weapons.calc run scoreboard players set @s weapons.streak 0
    scoreboard players operation @s weapons.streak_id = #id weapons.calc
    scoreboard players add @s weapons.streak 1
    execute if score @s weapons.streak matches (STREAK) run function weapons:move/acies/primed

# Twin Fangs: each of its two stabs is seen, and the second crosses the first on the enemy
function weapons:move/acies/fangs:
    execute anchored eyes positioned ^-0.12 ^-0.3 ^0.4 anchored feet:
        vfx("thrust", "blood", kind="beam", size=0.3, length=2.6, ticks=1)
    execute if score @s weapons.move_t matches 3.. at @e[tag=weapons.struck] positioned ~ ~1 ~:
        vfx("cross", "blood", size=1.3)

# three stabs in a row on an enemy: a spark over it when the next attack is the special one of a node
function weapons:move/acies/primed:
    execute if score @s FINISHING_FLOURISH matches 1.. at @e[tag=weapons.struck, limit=1] positioned ~ ~2.3 ~:
        vfx("spark", "gold", size=1.0, ticks=3)
    execute unless score @s FINISHING_FLOURISH matches 1.. if score @s VANISHING_STRIKE matches 1.. at @e[tag=weapons.struck, limit=1] positioned ~ ~2.3 ~:
        vfx("spark", "shadow", size=1.0, ticks=3)

function weapons:move/acies/coup:
    function weapons:move/acies/reach
    execute as @e[tag=weapons.target, limit=1] run function weapons:move/acies/weak
    strike(COUP_FACTOR)
    function weapons:move/acies/streak
    playsound minecraft:entity.player.attack.crit player @a ~ ~ ~ 0.9 0.8
    function weapons:ability/stab

# as the enemy of a Coup de Grace: below half health, the hit is a critical hit
function weapons:move/acies/weak:
    execute store result score #hp weapons.calc run data get entity @s Health 200
    execute store result score #full weapons.calc run attribute @s minecraft:max_health get 100
    execute if score #hp weapons.calc < #full weapons.calc run scoreboard players set #force_crit weapons.calc 1

function weapons:move/acies/flourish:
    execute if score @s LONG_SHADOW matches 1.. anchored eyes positioned ^ ^ ^ anchored feet run function weapons:move/area/cone_45_5
    execute unless score @s LONG_SHADOW matches 1.. anchored eyes positioned ^ ^ ^ anchored feet run function weapons:move/area/cone_45_3
    strike(1000)
    execute if score @s LONG_SHADOW matches 1.. positioned ~ ~1.1 ~:
        vfx("slash", "gold", kind="ground", size=9.0, ticks=1)
    execute unless score @s LONG_SHADOW matches 1.. positioned ~ ~1.1 ~:
        vfx("slash", "gold", kind="ground", size=5.4, ticks=1)
    execute at @e[tag=weapons.struck] positioned ~ ~1 ~:
        vfx("burst", "gold", size=1.4)
    playsound minecraft:entity.player.attack.sweep player @a ~ ~ ~ 0.8 1.3

# Slide Cut: past the enemy on the view line when a body could go there in a straight line
# (weapons:move/behind; with no free way the player stays), then the stab from where the
# player is now
function weapons:move/acies/slide:
    function weapons:move/acies/reach
    tag @e[tag=weapons.target] add weapons.aim
    function weapons:move/behind
    tag @e[tag=weapons.aim] remove weapons.aim
    execute at @s run function weapons:move/acies/slide_stab

function weapons:move/acies/slide_stab:
    strike(1000)
    function weapons:move/acies/streak
    playsound minecraft:entity.player.attack.sweep player @a ~ ~ ~ 0.8 1.6
    function weapons:ability/stab
