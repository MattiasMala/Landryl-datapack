function weapons:ability/efficiency
tag @s add weapons.self
tag @a[distance=..2.0, gamemode=!spectator, tag=!weapons.self] add weapons.ally
tag @e[distance=..2.0, tag=weapons.companion] add weapons.ally
tag @s remove weapons.self
execute if entity @s[distance=..2.0] run tag @s add weapons.ally
execute as @e[tag=weapons.ally] at @s run function weapons:node/focus/consecrated_ground/mend/nested_execute_0
tag @e[tag=weapons.ally] remove weapons.ally
