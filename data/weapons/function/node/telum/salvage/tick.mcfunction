particle minecraft:dust{color: [0.969d, 0.58d, 0.114d], scale: 0.6d} ~ ~0.5 ~ 0.2 0.2 0.2 0 1 force
execute if entity @a[tag=weapons.master, distance=..1.2] run function weapons:node/telum/salvage/picked
