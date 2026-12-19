execute unless score @s weapons.m.flag matches 1 run return 0
execute positioned ~ ~1 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/353
execute if score #s.count weapons.calc matches 0 run return 0
scoreboard players set #p.knockback weapons.calc 1
tag @s add weapons.owner
execute as @e[tag=weapons.struck, type=!minecraft:armor_stand] at @s facing entity @a[tag=weapons.owner, limit=1] feet rotated ~ 0 run function weapons:combat/knockback
tag @s remove weapons.owner
execute at @e[tag=weapons.struck] positioned ~ ~1 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/354
