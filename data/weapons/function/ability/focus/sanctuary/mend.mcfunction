function weapons:node/focus/luminary/giving
function weapons:ability/efficiency
tag @s add weapons.self
tag @a[distance=..2.5, gamemode=!spectator, tag=!weapons.self] add weapons.ally
tag @e[distance=..2.5, tag=weapons.companion] add weapons.ally
tag @s remove weapons.self
execute as @e[tag=weapons.ally] at @s run function weapons:ability/focus/sanctuary/mend/nested_execute_0
tag @e[tag=weapons.ally] remove weapons.ally
function weapons:node/focus/luminary/given
