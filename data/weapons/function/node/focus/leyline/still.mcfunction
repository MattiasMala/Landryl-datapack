scoreboard players operation #leyline.x weapons.calc = @s weapons.a.leyline_x
scoreboard players operation #leyline.y weapons.calc = @s weapons.a.leyline_y
scoreboard players operation #leyline.z weapons.calc = @s weapons.a.leyline_z
execute store result score @s weapons.a.leyline_x run data get entity @s Pos[0] 100
execute store result score @s weapons.a.leyline_y run data get entity @s Pos[1] 100
execute store result score @s weapons.a.leyline_z run data get entity @s Pos[2] 100
scoreboard players add @s weapons.a.leyline_still 1
execute unless score @s weapons.a.leyline_x = #leyline.x weapons.calc run scoreboard players set @s weapons.a.leyline_still 0
execute unless score @s weapons.a.leyline_y = #leyline.y weapons.calc run scoreboard players set @s weapons.a.leyline_still 0
execute unless score @s weapons.a.leyline_z = #leyline.z weapons.calc run scoreboard players set @s weapons.a.leyline_still 0
execute if score @s weapons.a.leyline_still matches 40 run function weapons:node/focus/leyline/open
scoreboard players operation #owner weapons.calc = @s weapons.pid
execute as @e[tag=weapons.thing, tag=weapons.node.leyline] if score @s weapons.t.owner = #owner weapons.calc run tag @s add weapons.node.leyline.mine
execute if entity @e[tag=weapons.node.leyline.mine, distance=..2.5] run scoreboard players add @s weapons.range_more 20
execute if entity @e[tag=weapons.node.leyline.mine, distance=..2.5] run function weapons:node/focus/leyline/flow
tag @e[tag=weapons.node.leyline.mine] remove weapons.node.leyline.mine
