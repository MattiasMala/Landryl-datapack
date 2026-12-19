scoreboard players set #gain weapons.calc 12
scoreboard players operation #gain weapons.calc += @s weapons.id.manaRegen
execute if score #gain weapons.calc matches ..0 run return 0
scoreboard players set #t weapons.calc 10
scoreboard players operation #gain weapons.calc *= #t weapons.calc
scoreboard players set #t weapons.calc 5
scoreboard players operation #t weapons.calc *= @s weapons.skill.intelligence
scoreboard players add #t weapons.calc 1000
scoreboard players operation #gain weapons.calc *= #t weapons.calc
scoreboard players operation #gain weapons.calc /= #thousand weapons.calc
function weapons:ability/mana/give
