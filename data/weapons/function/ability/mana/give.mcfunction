scoreboard players operation @s weapons.mana += #gain weapons.calc
execute if score @s weapons.mana matches ..-1 run scoreboard players set @s weapons.mana 0
function weapons:ability/mana/cap
