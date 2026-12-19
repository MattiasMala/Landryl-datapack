scoreboard players set #shove weapons.calc 900
scoreboard players set #lift weapons.calc 250
function weapons:ability/shove
execute positioned ^ ^0.5 ^1 unless block ~ ~ ~ #weapons:passable run tag @s add weapons.node.walled
execute positioned ^ ^0.5 ^2 unless block ~ ~ ~ #weapons:passable run tag @s add weapons.node.walled
