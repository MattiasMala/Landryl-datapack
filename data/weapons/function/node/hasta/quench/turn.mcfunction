setblock ~ ~ ~ minecraft:stone
scoreboard players operation #quench.owner weapons.calc = @a[tag=weapons.master, limit=1] weapons.pid
execute summon minecraft:marker run function weapons:node/hasta/quench/stone
particle minecraft:cloud ~ ~1 ~ 0.3 0.1 0.3 0.01 6
playsound minecraft:block.fire.extinguish player @a ~ ~ ~ 0.6 0.9
