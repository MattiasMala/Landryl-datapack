execute anchored eyes positioned ^ ^ ^ anchored feet run function weapons:move/area/single_3
scoreboard players set #s.factor weapons.calc 2000
scoreboard players set #s.push weapons.calc 0
function weapons:combat/strike
scoreboard players set @e[tag=weapons.struck] weapons.a.sundered 120
scoreboard players operation @e[tag=weapons.struck] weapons.a.sundered.by = @s weapons.pid
tag @e[tag=weapons.struck] add weapons.marked
scoreboard players set #boost weapons.calc 1250
function weapons:ability/efficiency/boost
scoreboard players operation @e[tag=weapons.struck] weapons.a.sunder_taken = #boost weapons.calc
execute as @e[tag=weapons.struck] run function weapons:ability/gladius/sunder/seen
execute as @e[tag=weapons.struck] at @s run function weapons:ability/gladius/sunder/hit/nested_execute_0
execute at @e[tag=weapons.struck] positioned ~ ~1 ~ run function weapons:ability/gladius/sunder/hit/nested_execute_1
playsound minecraft:item.shield.break player @a ~ ~ ~ 0.8 0.8
execute at @e[tag=weapons.struck, sort=nearest, limit=1] run function weapons:impact/hit/4
