execute facing entity @s feet rotated ~ 0 positioned ^ ^ ^1.2 if block ~ ~ ~ #weapons:passable run tp @s ~ ~ ~ facing entity @e[tag=weapons.prey, limit=1] feet
scoreboard players set @s weapons.a.wild_bite 20
scoreboard players operation #wild.owner weapons.calc = @s weapons.t.owner
execute as @e[tag=weapons.prey, limit=1] unless score @s weapons.a.wild_quarry = #wild.owner weapons.calc at @s run function weapons:node/telum/wild_call/claim
tag @e[tag=weapons.prey] add weapons.target
scoreboard players set #s.factor weapons.calc 750
execute if score #leap weapons.calc matches 1 run scoreboard players set #s.factor weapons.calc 300
scoreboard players set #s.push weapons.calc 0
function weapons:node/telum/pets
execute as @a[tag=weapons.master, limit=1] run function weapons:combat/strike
damage @e[tag=weapons.prey, limit=1] 0 weapons:taunt by @s
