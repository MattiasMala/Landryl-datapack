execute unless score @s weapons.a.fuel_wider matches 0.. run scoreboard players set @s weapons.a.fuel_wider 0
scoreboard players set #fuel weapons.calc 0
execute as @a if score @s weapons.pid = #fuel.owner weapons.calc run function weapons:node/focus/fuel/owner
execute unless score #fuel weapons.calc matches 1 run return 0
scoreboard players add @s weapons.t.life 40
execute as @e[tag=weapons.wall_flame, distance=..8] if score @s weapons.t.owner = #fuel.owner weapons.calc run scoreboard players add @s weapons.t.life 40
execute if score @s weapons.a.fuel_wider matches ..3 run function weapons:node/focus/fuel/wall_wider
function weapons:node/focus/fuel/fed
