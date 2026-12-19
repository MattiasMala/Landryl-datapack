execute if predicate weapons:airborne if score @s weapons.node.gladius.aerial_combo matches 1.. run return run function weapons:move/gladius/dive
scoreboard players add @s weapons.combo 1
execute if score @s weapons.guard matches 1.. run function weapons:move/gladius/guard_bonus
execute if score @s weapons.node.gladius.flowing_blade matches 1.. run function weapons:move/gladius/step
scoreboard players operation #n weapons.calc = @s weapons.combo
scoreboard players set #t weapons.calc 4
scoreboard players operation #n weapons.calc %= #t weapons.calc
execute if score #n weapons.calc matches 0 if score @s weapons.node.gladius.crusader_strike matches 1.. run return run function weapons:move/start/gladius_blow
scoreboard players operation #n weapons.calc = @s weapons.combo
scoreboard players set #t weapons.calc 3
scoreboard players operation #n weapons.calc %= #t weapons.calc
execute if score #n weapons.calc matches 0 if function weapons:move/gladius/third run return 1
scoreboard players operation #n weapons.calc = @s weapons.combo
scoreboard players set #t weapons.calc 2
scoreboard players operation #n weapons.calc %= #t weapons.calc
execute if score #n weapons.calc matches 0 if score @s weapons.node.gladius.wide_arc matches 1.. run return run function weapons:move/start/gladius_wide_left
execute if score #n weapons.calc matches 0 run return run function weapons:move/start/gladius_sweep_left
execute if score @s weapons.node.gladius.wide_arc matches 1.. run return run function weapons:move/start/gladius_wide
function weapons:move/start/gladius_sweep
