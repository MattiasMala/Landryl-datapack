scoreboard players add @s weapons.a.fuel_wider 1
scoreboard players operation #wall.left weapons.calc = @s weapons.t.life
scoreboard players operation #wall.left weapons.calc -= @s weapons.t.age
scoreboard players set #wall.fed weapons.calc 1
execute if score @s weapons.a.fuel_wider matches 1 rotated as @s as @a if score @s weapons.pid = #fuel.owner weapons.calc run function weapons:node/focus/fuel/wall/1
execute if score @s weapons.a.fuel_wider matches 2 rotated as @s as @a if score @s weapons.pid = #fuel.owner weapons.calc run function weapons:node/focus/fuel/wall/2
execute if score @s weapons.a.fuel_wider matches 3 rotated as @s as @a if score @s weapons.pid = #fuel.owner weapons.calc run function weapons:node/focus/fuel/wall/3
execute if score @s weapons.a.fuel_wider matches 4 rotated as @s as @a if score @s weapons.pid = #fuel.owner weapons.calc run function weapons:node/focus/fuel/wall/4
scoreboard players set #wall.fed weapons.calc 0
