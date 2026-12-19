tp @s ~ ~1.6 ~
scoreboard players set @s weapons.t.b 0
execute as @e[tag=weapons.prey, limit=1] run function weapons:ability/telum/hawk_strike/prey
scoreboard players operation @s weapons.t.target = #prey weapons.calc
tag @e[tag=weapons.prey] add weapons.target
scoreboard players set #s.factor weapons.calc 1250
execute if score #leap weapons.calc matches 1 run scoreboard players set #s.factor weapons.calc 500
scoreboard players set #s.push weapons.calc 0
function weapons:node/telum/pets
execute as @a[tag=weapons.master, limit=1] run function weapons:combat/strike
