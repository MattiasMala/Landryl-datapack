scoreboard players add @s weapons.combo 1
function weapons:move/focus/charge_up
scoreboard players operation #n weapons.calc = @s weapons.combo
scoreboard players set #t weapons.calc 5
scoreboard players operation #n weapons.calc %= #t weapons.calc
execute if score #n weapons.calc matches 0 if score @s weapons.node.focus.halo matches 1.. run scoreboard players set #m.flag weapons.calc 1
execute if score #m.level weapons.calc matches 1.. run return run function weapons:move/start/focus_release
scoreboard players operation #n weapons.calc = @s weapons.combo
scoreboard players set #t weapons.calc 3
scoreboard players operation #n weapons.calc %= #t weapons.calc
execute if score #n weapons.calc matches 0 if score @s weapons.node.focus.flame_fan matches 1.. run return run function weapons:move/start/focus_fan
return run function weapons:move/start/focus_bolt
