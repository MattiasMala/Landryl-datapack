scoreboard players set #range weapons.calc 100
execute if entity @s[type=minecraft:player] run return run function weapons:ability/range
execute if entity @a[tag=weapons.master, limit=1] run return run execute as @a[tag=weapons.master, limit=1] run function weapons:ability/range
execute as @a[tag=weapons.owner, limit=1] run function weapons:ability/range
