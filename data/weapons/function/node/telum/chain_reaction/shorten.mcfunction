execute store result score #fuse weapons.calc run data get entity @s fuse
execute if score #fuse weapons.calc matches ..10 run return 0
data merge entity @s {fuse: 10s}
playsound minecraft:entity.tnt.primed player @a ~ ~ ~ 1 1.4
