execute unless entity @a[tag=weapons.master, distance=..2.5] run return run function weapons:node/focus/leyline/close
scoreboard players set @s weapons.t.age 0
particle minecraft:dust{color: [0.706d, 0.549d, 0.973d], scale: 0.8d} ~ ~0.15 ~ 2.0 0.2 2.0 0 2 force
