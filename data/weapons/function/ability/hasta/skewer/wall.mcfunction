execute unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/273
playsound minecraft:item.trident.hit_ground player @a ~ ~ ~ 1 0.6
function weapons:impact/hit/3
scoreboard players set #latest weapons.calc -1
execute as @e[distance=..60.0, type=!#weapons:not_target, type=!player] if score @s weapons.a.skewered = #p.owner weapons.calc run scoreboard players operation #latest weapons.calc > @s weapons.a.skewer_seq
execute as @e[distance=..60.0, type=!#weapons:not_target, type=!player] if score @s weapons.a.skewered = #p.owner weapons.calc if score @s weapons.a.skewer_seq = #latest weapons.calc run tag @s add weapons.nailing
execute unless entity @e[tag=weapons.nailing] run return 0
execute as @e[tag=weapons.nailing, limit=1] run function weapons:ability/hasta/skewer/prey
execute as @a[tag=weapons.owner, limit=1] run function weapons:ability/hasta/skewer/nail
tag @e[tag=weapons.nailing] remove weapons.nailing
