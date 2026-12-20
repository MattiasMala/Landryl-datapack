# As a projectile, every tick: its moves of PROJECTILE_STEP blocks (weapons.p.speed of them,
# PROJECTILE_STEPS for a plain one), each one checking for an entity or a solid block; gone
# when its life (weapons.p.life, ticks) is over. One that seeks an entity (weapons.p.home)
# turns to its chest first (weapons:combat/chest); one that curves (weapons.p.curve: the Spell
# Homing of who shot it) turns part of the way to the enemy nearest to its way.
from landryl.combat import HOMING_AHEAD, PROJECTILE_GRAVITIES, PROJECTILE_MAX_STEPS
from weapons:terrain import sight

scoreboard players remove @s weapons.p.life 1
execute if score @s weapons.p.life matches ..0 run return run function weapons:combat/projectile/expire
scoreboard players operation #owner weapons.calc = @s weapons.p.owner
execute if score @s weapons.p.home matches 1.. run function weapons:combat/projectile/seek
execute if score @s weapons.p.curve matches 1.. unless score @s weapons.p.home matches 1.. run function weapons:combat/projectile/curve
execute if score @s weapons.p.deflect matches 1.. at @s run function weapons:node/gladius/deflecting_wind/gust
for step_index in range(PROJECTILE_MAX_STEPS):
    execute if score @s weapons.p.speed matches (step_index + 1).. at @s if function weapons:combat/projectile/step run return 0
# gravity: the projectile turns down a little every tick (an arc, like an arrow)
for gravity in PROJECTILE_GRAVITIES:
    execute if score @s weapons.p.gravity matches (gravity) at @s run tp @s ~ ~ ~ ~ ~gravity

# the entity it seeks, when it is still there: the projectile looks at its chest
function weapons:combat/projectile/seek:
    scoreboard players operation #home weapons.calc = @s weapons.p.home
    execute as @e[distance=..48, type=!#weapons:not_target, type=!player] if score @s weapons.eid = #home weapons.calc run tag @s add weapons.sought
    execute if entity @e[tag=weapons.sought] at @s run function weapons:combat/chest
    tag @e[tag=weapons.sought] remove weapons.sought

# the enemy nearest to the point HOMING_AHEAD blocks in front of it, within HOMING_AHEAD of that
# point, that the projectile sees (sight(): a block in the way hides it; never a pet or a
# summon, an armour stand only when it is a training dummy): the
# projectile turns weapons.p.curve percent of the way to face it. Its new direction is the sum
# of one step to the enemy and `keep` steps of its own direction, keep = (100 - curve) / curve.
function weapons:combat/projectile/curve:
    execute positioned ^ ^ ^HOMING_AHEAD run tag @e[distance=..(HOMING_AHEAD), type=!#weapons:not_target, type=!player, tag=!weapons.thing, tag=!weapons.companion] add weapons.near
    tag @e[type=minecraft:armor_stand, tag=weapons.near, tag=!weapons.dummy] remove weapons.near
    execute positioned ~ ~-1 ~:
        sight("weapons.near")
    execute positioned ^ ^ ^HOMING_AHEAD run tag @e[tag=weapons.near, sort=nearest, limit=1] add weapons.sought
    tag @e[tag=weapons.near] remove weapons.near
    execute unless entity @e[tag=weapons.sought, limit=1] run return 0
    scoreboard players set #keep weapons.calc 100
    scoreboard players operation #keep weapons.calc -= @s weapons.p.curve
    scoreboard players operation #keep weapons.calc *= #thousand weapons.calc
    scoreboard players operation #keep weapons.calc /= @s weapons.p.curve
    execute store result storage weapons:tmp curve.keep double 0.001 run scoreboard players get #keep weapons.calc
    function weapons:combat/projectile/curve/turn with storage weapons:tmp curve
    tag @e[tag=weapons.sought] remove weapons.sought

function weapons:combat/projectile/curve/turn:
    $execute facing entity @e[tag=weapons.sought, limit=1] eyes positioned ^ ^ ^1 rotated as @s positioned ^ ^ ^$(keep) facing entity @s feet facing ^ ^ ^-1 positioned as @s run tp @s ~ ~ ~ ~ ~

# its life is over in the air: an ability may do something there (weapons:ability/landed, #landed 3)
function weapons:combat/projectile/expire:
    scoreboard players set #landed weapons.calc 3
    execute if score @s weapons.p.event matches 1.. at @s run function weapons:combat/projectile/stopped
    kill @s
