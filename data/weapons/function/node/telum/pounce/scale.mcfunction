scoreboard players operation #pounce.d weapons.calc = #pet.y weapons.calc
scoreboard players operation #pounce.d weapons.calc -= #pounce.y weapons.calc
execute if score #pounce.d weapons.calc matches ..0 run return 0
execute if score #pounce.d weapons.calc matches 11.. run scoreboard players set #pounce.d weapons.calc 10
scoreboard players set #t weapons.calc 100
scoreboard players operation #pounce.d weapons.calc *= #t weapons.calc
scoreboard players add #pounce.d weapons.calc 1000
scoreboard players operation #hit_damage weapons.calc *= #pounce.d weapons.calc
scoreboard players operation #hit_damage weapons.calc /= #thousand weapons.calc
execute positioned ~ ~1 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/278
