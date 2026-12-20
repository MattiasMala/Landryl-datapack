scoreboard players set #main weapons.calc 1
function weapons:combat/payload
scoreboard players operation #s.factor weapons.calc = @s weapons.m.factor
execute if score @s weapons.m.flag matches 1 run function weapons:move/focus/ring
function weapons:move/scale
execute if score @s weapons.m.level matches 1.. unless score #p.burst weapons.calc matches 1.. run scoreboard players set #p.burst weapons.calc 2
execute if score @s weapons.node.focus.mending_bolt matches 1.. run scoreboard players set #p.mend weapons.calc 40
