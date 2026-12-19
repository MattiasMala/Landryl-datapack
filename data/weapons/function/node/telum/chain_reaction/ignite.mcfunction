setblock ~ ~ ~ minecraft:air
execute align xyz positioned ~0.5 ~ ~0.5 summon minecraft:tnt run data merge entity @s {fuse: 10s}
playsound minecraft:entity.tnt.primed player @a ~ ~ ~ 1 1
