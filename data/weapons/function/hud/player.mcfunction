execute unless score @s weapons.pid matches 1.. run return 0
execute store result storage weapons:hud pid int 1 run scoreboard players get @s weapons.pid
execute unless score @s weapons.hud matches 1.. run function weapons:hud/new
execute store result score #hud weapons.calc run time query gametime
scoreboard players set #t weapons.calc 2
scoreboard players operation #hud weapons.calc %= #t weapons.calc
execute unless score #hud weapons.calc matches 0 run return 0
execute if score @s weapons.attack matches 1 run return run function weapons:hud/line/focus
execute if score @s weapons.attack matches 2 run return run function weapons:hud/line/telum
execute if score @s weapons.attack matches 3 run return run function weapons:hud/line/acies
execute if score @s weapons.attack matches 4 run return run function weapons:hud/line/gladius
execute if score @s weapons.attack matches 5 run return run function weapons:hud/line/gravis
execute if score @s weapons.attack matches 6 run return run function weapons:hud/line/hasta
execute if score @s weapons.hud matches 2 run function weapons:hud/hide
