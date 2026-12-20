execute unless score @s weapons.node.gladius.wall_kick matches 1.. run return 0
execute unless score @s weapons.attack matches 4 run return 0
scoreboard players set #t weapons.calc 1600
scoreboard players operation #s.factor weapons.calc *= #t weapons.calc
scoreboard players operation #s.factor weapons.calc /= #thousand weapons.calc
scoreboard players set @s weapons.a.wall_kick_sweep 0
execute positioned ~ ~1 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/169
