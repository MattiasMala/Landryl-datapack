execute unless score @s weapons.a.fuel_wider matches 0.. run scoreboard players set @s weapons.a.fuel_wider 0
scoreboard players operation #fuel.owner weapons.calc = @s weapons.t.owner
scoreboard players set #fuel weapons.calc 0
execute as @a if score @s weapons.pid = #fuel.owner weapons.calc run function weapons:node/focus/fuel/owner
execute unless score #fuel weapons.calc matches 1 run return 0
scoreboard players operation #reach weapons.calc = @s weapons.a.fuel_wider
scoreboard players add #reach weapons.calc 4
scoreboard players operation #reach weapons.calc *= #range weapons.calc
scoreboard players operation #reach weapons.calc *= #ten weapons.calc
execute store result storage weapons:tmp fuel.far double 0.001 run scoreboard players get #reach weapons.calc
scoreboard players set #fuel.in weapons.calc 0
function weapons:node/focus/fuel/within with storage weapons:tmp fuel
execute unless score #fuel.in weapons.calc matches 1 run return 0
scoreboard players add @s weapons.t.life 40
execute if score @s weapons.a.fuel_wider matches ..3 run function weapons:node/focus/fuel/crater_wider
execute at @s run function weapons:node/focus/fuel/fed
