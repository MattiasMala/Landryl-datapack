scoreboard players set #t weapons.calc 150
scoreboard players operation #twice weapons.calc = @s weapons.hp
scoreboard players operation #twice weapons.calc += @s weapons.hp
execute if score #twice weapons.calc < @s weapons.max_hp run scoreboard players set #t weapons.calc 300
scoreboard players operation #heal weapons.calc = #s.dealt weapons.calc
scoreboard players operation #heal weapons.calc *= #t weapons.calc
scoreboard players operation #heal weapons.calc /= #thousand weapons.calc
function weapons:ability/efficiency/own/heal
function weapons:health/mend
execute positioned ~ ~1 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/179
