scoreboard players operation #slam.n weapons.calc = @s weapons.t.a
scoreboard players operation #slam.r weapons.calc = @s weapons.t.b
scoreboard players set #slam.replay weapons.calc 1
scoreboard players set #slam.wide weapons.calc 1
execute as @a[tag=weapons.master, limit=1] run function weapons:node/gravis/tectonic_shift/replay
scoreboard players set #slam.replay weapons.calc 0
scoreboard players set #slam.wide weapons.calc 0
