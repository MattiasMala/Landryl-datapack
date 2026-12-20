function weapons:move/gravis/arc
scoreboard players set #s.factor weapons.calc 1000
scoreboard players set #s.push weapons.calc 0
function weapons:move/strike
playsound minecraft:entity.player.attack.sweep player @a ~ ~ ~ 0.9 0.7
execute if score @s weapons.m.level matches ..0 rotated ~ 0 positioned ^ ^ ^2 run function weapons:impact/hit/76
execute if score @s weapons.m.level matches 1 rotated ~ 0 positioned ^ ^ ^2.5 run function weapons:impact/hit/53
execute if score @s weapons.m.level matches 2.. rotated ~ 0 positioned ^ ^ ^3 run function weapons:impact/hit/43
