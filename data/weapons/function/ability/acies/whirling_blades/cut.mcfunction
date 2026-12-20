scoreboard players operation #me weapons.calc = @s weapons.pid
execute as @e[distance=..2, type=!#weapons:not_target, type=!player] unless score @s weapons.a.whirl_cut = #me weapons.calc run tag @s add weapons.target
tag @e[tag=weapons.target] add weapons.sighting
execute positioned ~ ~1 ~ if predicate weapons:free as @e[tag=weapons.sighting] run function weapons:terrain/sight/check
execute as @e[tag=weapons.sighting] run function weapons:terrain/sight/check
tag @e[tag=weapons.unseen] remove weapons.target
tag @e[tag=weapons.unseen] remove weapons.unseen
execute unless entity @e[tag=weapons.target] run return 0
scoreboard players operation @e[tag=weapons.target] weapons.a.whirl_cut = #me weapons.calc
scoreboard players set #s.factor weapons.calc 1200
scoreboard players set #s.push weapons.calc 0
function weapons:combat/strike
execute at @e[tag=weapons.struck] positioned ~ ~1 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/4
playsound minecraft:entity.player.attack.sweep player @a ~ ~ ~ 0.6 1.7
execute at @e[tag=weapons.struck, sort=nearest, limit=1] run function weapons:impact/hit/2
