execute store result score #x weapons.calc run data get entity @s Pos[0] 1000
execute store result score #z weapons.calc run data get entity @s Pos[2] 1000
execute positioned ^ ^ ^1 summon minecraft:marker run function weapons:combat/knockback_probe
scoreboard players operation #dx weapons.calc -= #x weapons.calc
scoreboard players operation #dz weapons.calc -= #z weapons.calc
scoreboard players operation #dx weapons.calc *= #p.knockback weapons.calc
scoreboard players operation #dz weapons.calc *= #p.knockback weapons.calc
execute store result entity @s Motion[0] double 0.0004 run scoreboard players get #dx weapons.calc
execute store result entity @s Motion[2] double 0.0004 run scoreboard players get #dz weapons.calc
data modify entity @s Motion[1] set value 0.3d
