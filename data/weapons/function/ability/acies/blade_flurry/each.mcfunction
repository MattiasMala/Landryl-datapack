execute if score @s weapons.a.flurry_wait matches 1.. run scoreboard players remove @s weapons.a.flurry_wait 1
execute if score @s weapons.a.flurry_wait matches 1.. run return 0
execute if score @s weapons.busy matches 1.. run return 0
scoreboard players set @s weapons.a.flurry_wait 6
scoreboard players operation @s weapons.a.flurry_wait -= @s weapons.a.flurry
execute if score @s weapons.a.flurry_wait matches ..2 run scoreboard players set @s weapons.a.flurry_wait 3
scoreboard players add @s weapons.a.flurry 1
scoreboard players operation #n weapons.calc = @s weapons.a.flurry
scoreboard players set #t weapons.calc 2
scoreboard players operation #n weapons.calc %= #t weapons.calc
execute if score #n weapons.calc matches 0 run return run function weapons:ability/acies/blade_flurry/left
function weapons:move/defaults
scoreboard players set #cool weapons.calc 0
function weapons:move/start/acies_flurry
