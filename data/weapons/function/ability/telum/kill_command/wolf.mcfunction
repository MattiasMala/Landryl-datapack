execute facing entity @s feet rotated ~ 0 positioned ^ ^ ^1.2 if block ~ ~ ~ #weapons:passable run tp @s ~ ~ ~ facing entity @e[tag=weapons.prey, limit=1] feet
function weapons:ability/telum/call_wolf/send
scoreboard players set @s weapons.t.b 20
tag @e[tag=weapons.prey] add weapons.target
scoreboard players set #s.factor weapons.calc 1250
execute if score #leap weapons.calc matches 1 run scoreboard players set #s.factor weapons.calc 500
scoreboard players set #s.push weapons.calc 0
function weapons:node/telum/pets
execute as @a[tag=weapons.master, limit=1] run function weapons:combat/strike
