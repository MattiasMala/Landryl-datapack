execute store result score #high.d weapons.calc run data get entity @s Pos[1] 1
scoreboard players operation #high.d weapons.calc -= #high.y weapons.calc
execute if score #high.d weapons.calc matches ..0 run return 0
execute if score #high.d weapons.calc matches 6.. run scoreboard players set #high.d weapons.calc 5
scoreboard players set #t weapons.calc 80
scoreboard players operation #high.d weapons.calc *= #t weapons.calc
scoreboard players add #high.d weapons.calc 1000
scoreboard players operation #hit_damage weapons.calc *= #high.d weapons.calc
scoreboard players operation #hit_damage weapons.calc /= #thousand weapons.calc
execute positioned ~ ~1 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/333
