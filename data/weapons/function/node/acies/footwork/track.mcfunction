scoreboard players operation #footwork.x weapons.calc = @s weapons.a.footwork_x
scoreboard players operation #footwork.z weapons.calc = @s weapons.a.footwork_z
execute store result score @s weapons.a.footwork_x run data get entity @s Pos[0] 100
execute store result score @s weapons.a.footwork_z run data get entity @s Pos[2] 100
scoreboard players set @s weapons.a.footwork_moving 0
execute unless score @s weapons.a.footwork_x = #footwork.x weapons.calc run scoreboard players set @s weapons.a.footwork_moving 1
execute unless score @s weapons.a.footwork_z = #footwork.z weapons.calc run scoreboard players set @s weapons.a.footwork_moving 1
