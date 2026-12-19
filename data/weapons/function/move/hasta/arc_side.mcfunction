scoreboard players operation #n weapons.calc = @s weapons.combo
scoreboard players set #t weapons.calc 2
scoreboard players operation #n weapons.calc %= #t weapons.calc
execute if score #n weapons.calc matches 0 run return run function weapons:move/start/hasta_arc_left
return run function weapons:move/start/hasta_arc
