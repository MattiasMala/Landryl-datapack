scoreboard players set #look weapons.calc 32
function weapons:ability/range/aim
scoreboard players set #look.through weapons.calc 0
function weapons:ability/look
function weapons:ability/look/ground
execute at @e[type=minecraft:marker, tag=weapons.point, limit=1] run function weapons:ability/hasta/whirlpool/open/nested_execute_0
execute at @e[type=minecraft:marker, tag=weapons.point, limit=1] run function weapons:ability/hasta/whirlpool/open/nested_execute_1
execute at @e[type=minecraft:marker, tag=weapons.point, limit=1] run function weapons:impact/hit/70
function weapons:ability/look/done
playsound minecraft:ambient.underwater.enter player @a ~ ~ ~ 1 0.7
