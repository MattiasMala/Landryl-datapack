scoreboard players set #lum.heal weapons.calc 0
scoreboard players operation #lum.pid weapons.calc = @s weapons.p.owner
execute as @a if score @s weapons.pid = #lum.pid weapons.calc at @s run function weapons:node/focus/luminary/giving
