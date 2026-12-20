tag @s add weapons.trench
tp @s ~ ~ ~ ~ ~
scoreboard players set #i.step weapons.calc 0
execute at @s run function weapons:impact/trench/12/walk
kill @s
