# As a projectile inside a solid block: it stops there. One that phases (weapons.p.phase) and
# finds the open again within PHASE_THICKNESS blocks ahead goes on from there instead. One that
# bursts deals its damage around the last point it was in the open; there too an ability may
# do something (weapons.p.event: weapons:ability/landed, #landed 2).
from landryl.combat import PHASE_THICKNESS, PROJECTILE_PARAMS

# an arrow of Clear Line flies through the light blocks (weapons:nodes/telum_marksman)
execute if score @s weapons.p.clear matches 1 if score @s weapons.p.arrow matches 1 if block ~ ~ ~ #weapons:clear_line run return run function weapons:node/telum/clear_line/through
execute if score @s weapons.p.phase matches 1.. if function weapons:combat/projectile/phase run return 0
# a thrown knife of an Outlaw with Ricochet bounces once instead of stopping (weapons:node/acies/ricochet)
execute if function weapons:node/acies/ricochet/deflect run return 0
# a missile of an Arcanist with Refraction bounces once off glass and ice (weapons:node/focus/refraction)
execute if entity @s[tag=weapons.node.refraction] if function weapons:node/focus/refraction/deflect run return 0
execute if score @s weapons.p.burst matches 1.. positioned ^ ^ ^-0.5 run return run function weapons:combat/projectile/impact
scoreboard players set #landed weapons.calc 2
execute if score @s weapons.p.event matches 1.. positioned ^ ^ ^-0.5 run function weapons:combat/projectile/stopped
particle minecraft:smoke ~ ~ ~ 0.1 0.1 0.1 0.02 4
kill @s
return 1

# As a projectile that phases, inside a block: 1 when it found the open within PHASE_THICKNESS
# blocks ahead (and is there now)
function weapons:combat/projectile/phase:
    for phase_step in range(1, PHASE_THICKNESS * 2 + 2):
        PHASE_AHEAD = phase_step * 0.5
        execute positioned ^ ^ ^PHASE_AHEAD if block ~ ~ ~ #weapons:passable run return run tp @s ~ ~ ~
    return 0

# As a projectile that stops without hitting an entity, at the point where it stops: what the
# ability that shot it does there.
function weapons:combat/projectile/stopped:
    function weapons:combat/projectile/load
    function weapons:ability/landed
    tag @a[tag=weapons.owner] remove weapons.owner

# As a projectile: what it carries into #p.<name>, how far it flew (#p.steps), and the tag
# weapons.owner to its owner.
function weapons:combat/projectile/load:
    for param in PROJECTILE_PARAMS:
        scoreboard players operation f"#p.{param}" weapons.calc = @s f"weapons.p.{param}"
    scoreboard players operation #p.steps weapons.calc = @s weapons.p.steps
    execute as @a if score @s weapons.pid = #p.owner weapons.calc run tag @s add weapons.owner

# As a projectile that pierces, at its position, with the entities it touches tagged
# weapons.target: the ones it has not gone through yet take the hit, and it flies on. The
# others it leaves alone: other players, armor stands that are not training dummies.
function weapons:combat/projectile/pierce:
    tag @a[tag=weapons.target] remove weapons.target
    tag @e[type=minecraft:armor_stand, tag=weapons.target, tag=!weapons.dummy] remove weapons.target
    scoreboard players operation #serial_now weapons.calc = @s weapons.p.serial
    execute as @e[tag=weapons.target] if score @s weapons.pierced = #serial_now weapons.calc run tag @s remove weapons.target
    execute if entity @e[tag=weapons.target] run function weapons:combat/projectile/through
    execute unless block ~ ~ ~ #weapons:passable run return run function weapons:combat/projectile/hit_block
    return 0

function weapons:combat/projectile/through:
    function weapons:combat/projectile/load
    execute rotated ~ 0 as @e[tag=weapons.target] positioned as @s run function weapons:combat/hit
    scoreboard players operation @e[tag=weapons.target] weapons.pierced = @s weapons.p.serial
    scoreboard players set #landed weapons.calc 1
    execute if score #p.event weapons.calc matches 1.. run function weapons:ability/landed
    execute if score #p.arrow weapons.calc matches 1 run function weapons:ability/arrow
    tag @e[tag=weapons.target] remove weapons.target
    tag @a[tag=weapons.owner] remove weapons.owner
    particle minecraft:crit ~ ~ ~ 0.2 0.2 0.2 0.3 6 force
