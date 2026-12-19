scoreboard players add @s weapons.combo 1
function weapons:move/telum/fourth
scoreboard players operation #n weapons.calc = @s weapons.combo
scoreboard players set #t weapons.calc 3
scoreboard players operation #n weapons.calc %= #t weapons.calc
execute if score #n weapons.calc matches 0 if score @s weapons.node.telum.double_nock matches 1.. run return run function weapons:move/start/telum_double
return run function weapons:move/start/telum_shot
