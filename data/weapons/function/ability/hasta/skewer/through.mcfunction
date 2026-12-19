scoreboard players add #skewer_seq weapons.calc 1
scoreboard players operation @e[tag=weapons.target] weapons.a.skewered = #p.owner weapons.calc
scoreboard players operation @e[tag=weapons.target] weapons.a.skewer_seq = #skewer_seq weapons.calc
execute at @e[tag=weapons.target] positioned ~ ~1 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/269
execute unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/270
execute at @e[tag=weapons.target, sort=nearest, limit=1] run function weapons:impact/hit/9
