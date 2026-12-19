# As a projectile at the point where it stops, having touched entities (tag weapons.target) or
# a block: the nearest entity touched takes the hit. A projectile that bursts (weapons.p.burst,
# blocks) hits instead every entity within that distance of the entity it touched (of its feet,
# as distances between entities are measured), or of this point when it touched a block.
# The hit runs as the target, at its position, facing the projectile's direction. Then an
# ability may do something there (weapons.p.event: weapons:ability/landed, #landed 1; the
# entities hit still have the tag weapons.target, the owner weapons.owner).
from landryl.combat import PROJECTILE_BURSTS

function weapons:combat/projectile/load
for burst in PROJECTILE_BURSTS:
    execute if score #p.burst weapons.calc matches (burst) at @e[tag=weapons.target, sort=nearest, limit=1] run tag @e[distance=..(burst), type=!#weapons:not_target, type=!player, tag=!weapons.companion] add weapons.burst
    execute if score #p.burst weapons.calc matches (burst) unless entity @e[tag=weapons.target] run tag @e[distance=..(burst), type=!#weapons:not_target, type=!player, tag=!weapons.companion] add weapons.burst
tag @e[tag=weapons.burst] add weapons.target
tag @e[tag=weapons.burst] remove weapons.burst
# in a burst, armor stands only count when they are training dummies
execute if score #p.burst weapons.calc matches 1.. run tag @e[type=minecraft:armor_stand, tag=weapons.target, tag=!weapons.dummy] remove weapons.target
# only the entity that takes the hit keeps the tag
execute unless score #p.burst weapons.calc matches 1.. run tag @e[tag=weapons.target, sort=nearest, limit=1] add weapons.first
execute unless score #p.burst weapons.calc matches 1.. run tag @e[tag=weapons.target, tag=!weapons.first] remove weapons.target
tag @e[tag=weapons.first] remove weapons.first
execute rotated ~ 0 as @e[tag=weapons.target] positioned as @s run function weapons:combat/hit
scoreboard players set #landed weapons.calc 1
execute if score #p.event weapons.calc matches 1.. run function weapons:ability/landed
execute if score #p.arrow weapons.calc matches 1 run function weapons:ability/arrow
tag @e[tag=weapons.target] remove weapons.target
tag @a[tag=weapons.owner] remove weapons.owner
particle minecraft:crit ~ ~ ~ 0.2 0.2 0.2 0.3 8 force
kill @s
return 1
