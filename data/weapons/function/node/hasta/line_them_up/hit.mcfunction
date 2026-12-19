execute unless score #lineup weapons.calc matches 1 run return 0
execute unless score #attack_hit weapons.calc matches 1 run return 0
execute unless score @s weapons.a.line_order matches 1.. run return 0
scoreboard players operation #line weapons.calc = @s weapons.a.line_order
scoreboard players set @s weapons.a.line_order 0
execute unless score #line weapons.calc matches 2.. run return 0
scoreboard players remove #line weapons.calc 1
scoreboard players set #t weapons.calc 200
scoreboard players operation #line weapons.calc *= #t weapons.calc
scoreboard players add #line weapons.calc 1000
scoreboard players operation #hit_damage weapons.calc *= #line weapons.calc
scoreboard players operation #hit_damage weapons.calc /= #thousand weapons.calc
execute positioned ~ ~1 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/278
