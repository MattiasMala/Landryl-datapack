scoreboard players add @s weapons.combo 1
scoreboard players operation #n weapons.calc = @s weapons.combo
scoreboard players set #t weapons.calc 3
scoreboard players operation #n weapons.calc %= #t weapons.calc
execute if score #n weapons.calc matches 0 run function weapons:move/focus/charge_up
function weapons:move/start/focus_beam
scoreboard players set @s weapons.m.factor 4000
scoreboard players operation @s weapons.m.factor /= @s weapons.cooldown
scoreboard players set @s weapons.cooldown 4
scoreboard players set @s weapons.m.interval 4
return 1
