function weapons:ability/efficiency
tag @s add weapons.self
tag @a[distance=..6, gamemode=!spectator, tag=!weapons.self] add weapons.ally
tag @e[distance=..6, tag=weapons.companion] add weapons.ally
tag @s remove weapons.self
tag @s remove weapons.ally
execute as @a[tag=weapons.ally] at @s run function weapons:node/gladius/selfless/mend
tag @e[tag=weapons.ally] remove weapons.ally
