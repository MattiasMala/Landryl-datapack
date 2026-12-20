execute unless score #p.event weapons.calc matches 6 unless score #soaked.pass weapons.calc matches 1 run return 0
scoreboard players set #soaked.on weapons.calc 0
execute as @a[tag=weapons.owner, limit=1] if score @s weapons.node.hasta.soaked matches 1.. if score @s weapons.attack matches 6 run scoreboard players set #soaked.on weapons.calc 1
execute unless score #soaked.on weapons.calc matches 1 run return 0
function weapons:node/hasta/soaked/wet
execute unless score #wet weapons.calc matches 1 run return 0
scoreboard players set #t weapons.calc 1300
scoreboard players operation #hit_damage weapons.calc *= #t weapons.calc
scoreboard players operation #hit_damage weapons.calc /= #thousand weapons.calc
particle minecraft:splash ~ ~1 ~ 0.4 0.4 0.4 0 8
execute unless score #p.event weapons.calc matches 6 run return 0
tag @s add weapons.soaking
tag @e[distance=..6, type=!#weapons:not_target, type=!player, tag=!weapons.thing, tag=!weapons.companion, tag=!weapons.soaking] add weapons.soaked_near
tag @e[type=minecraft:armor_stand, tag=weapons.soaked_near, tag=!weapons.dummy] remove weapons.soaked_near
tag @e[tag=weapons.soaked_near] add weapons.sighting
execute positioned ~ ~1 ~ if predicate weapons:free as @e[tag=weapons.sighting] run function weapons:terrain/sight/check
execute as @e[tag=weapons.sighting] run function weapons:terrain/sight/check
tag @e[tag=weapons.unseen] remove weapons.soaked_near
tag @e[tag=weapons.unseen] remove weapons.unseen
execute as @e[tag=weapons.soaked_near] at @s run function weapons:node/hasta/soaked/reach
tag @e[tag=weapons.soaked_near] remove weapons.soaked_near
tag @s remove weapons.soaking
