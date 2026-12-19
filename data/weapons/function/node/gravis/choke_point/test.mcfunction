scoreboard players set #choke weapons.calc 0
execute unless score @s weapons.node.gravis.choke_point matches 1.. run return 0
execute unless score @s weapons.attack matches 5 run return 0
scoreboard players set #choke.left weapons.calc 0
scoreboard players set #choke.right weapons.calc 0
execute rotated ~ 0 positioned ^1 ^1.0 ^ unless block ~ ~ ~ #weapons:passable run scoreboard players set #choke.left weapons.calc 1
execute rotated ~ 0 positioned ^2 ^1.0 ^ unless block ~ ~ ~ #weapons:passable run scoreboard players set #choke.left weapons.calc 1
execute rotated ~ 0 positioned ^-1 ^1.0 ^ unless block ~ ~ ~ #weapons:passable run scoreboard players set #choke.right weapons.calc 1
execute rotated ~ 0 positioned ^-2 ^1.0 ^ unless block ~ ~ ~ #weapons:passable run scoreboard players set #choke.right weapons.calc 1
execute if score #choke.left weapons.calc matches 1 if score #choke.right weapons.calc matches 1 run scoreboard players set #choke weapons.calc 1
