scoreboard players operation #t weapons.calc = @s weapons.t.age
scoreboard players set #n weapons.calc 3
scoreboard players operation #t weapons.calc %= #n weapons.calc
execute unless score #t weapons.calc matches 0 run return 0
execute at @s as @a[tag=weapons.master, limit=1] if score @s weapons.node.hasta.soaked matches 1.. if score @s weapons.attack matches 6 run function weapons:node/hasta/soaked/leave
