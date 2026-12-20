scoreboard players set #fuel weapons.calc 0
execute if score @s weapons.node.focus.fuel matches 1.. if score @s weapons.attack matches 1 run scoreboard players set #fuel weapons.calc 1
function weapons:ability/range
