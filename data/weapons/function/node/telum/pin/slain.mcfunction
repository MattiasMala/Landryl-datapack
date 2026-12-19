execute unless score #p.arrow weapons.calc matches 1 run return 0
execute unless score #p.pet weapons.calc matches 0 run return 0
scoreboard players set #pin.go weapons.calc 0
execute as @a[tag=weapons.owner, limit=1] if score @s weapons.node.telum.pin matches 1.. if score @s weapons.attack matches 2 run scoreboard players set #pin.go weapons.calc 1
execute unless score #pin.go weapons.calc matches 1 run return 0
scoreboard players add #pin.serial weapons.calc 1
scoreboard players operation @s weapons.a.pin_hit = #pin.serial weapons.calc
scoreboard players set #shove weapons.calc 1500
scoreboard players set #lift weapons.calc 250
function weapons:ability/shove
execute as @a[tag=weapons.owner, limit=1] run function weapons:node/telum/pin/carry
