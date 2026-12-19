execute if score @s weapons.t.b matches 1.. run return 0
scoreboard players set #undertow.on weapons.calc 0
execute as @a[tag=weapons.master, limit=1] if score @s weapons.node.hasta.undertow matches 1.. if score @s weapons.attack matches 6 run scoreboard players set #undertow.on weapons.calc 1
execute unless score #undertow.on weapons.calc matches 1 run return 0
execute positioned ^ ^0.5 ^1 if block ~ ~ ~ #weapons:passable run return 0
function weapons:node/hasta/undertow/fall_back
