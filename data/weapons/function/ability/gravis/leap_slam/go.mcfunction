scoreboard players set #look weapons.calc 16
function weapons:ability/range/aim
scoreboard players set #look.through weapons.calc 0
function weapons:ability/look
scoreboard players set #launch weapons.calc 54
execute if entity @e[type=minecraft:marker, tag=weapons.point, distance=2.5..] run scoreboard players set #launch weapons.calc 67
execute if entity @e[type=minecraft:marker, tag=weapons.point, distance=3.5..] run scoreboard players set #launch weapons.calc 80
execute if entity @e[type=minecraft:marker, tag=weapons.point, distance=4.5..] run scoreboard players set #launch weapons.calc 93
execute if entity @e[type=minecraft:marker, tag=weapons.point, distance=5.5..] run scoreboard players set #launch weapons.calc 106
execute if entity @e[type=minecraft:marker, tag=weapons.point, distance=6.5..] run scoreboard players set #launch weapons.calc 119
execute if entity @e[type=minecraft:marker, tag=weapons.point, distance=7.5..] run scoreboard players set #launch weapons.calc 132
function weapons:ability/look/done
function weapons:ability/launch/band
function weapons:ability/launch
scoreboard players set @s weapons.a.leap 0
execute positioned ~ ~0.08 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/172
playsound minecraft:entity.goat.long_jump player @a ~ ~ ~ 0.9 0.7
function weapons:impact/hit/40
