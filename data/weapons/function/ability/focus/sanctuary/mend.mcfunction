function weapons:node/focus/luminary/giving
function weapons:ability/efficiency
tag @s add weapons.self
tag @a[distance=..5.0, gamemode=!spectator, tag=!weapons.self] add weapons.in_reach
tag @e[distance=..5.0, tag=weapons.companion] add weapons.in_reach
function weapons:ability/range/caster
execute if score #range weapons.calc matches 100 run tag @e[tag=weapons.in_reach, distance=..2.5] add weapons.ranged
execute unless score #range weapons.calc matches 100 run function weapons:ability/focus/sanctuary/mend/nested_execute_0
tag @e[tag=weapons.in_reach] remove weapons.in_reach
tag @e[tag=weapons.ranged] add weapons.ally
tag @e[tag=weapons.ranged] remove weapons.ranged
tag @s remove weapons.self
execute as @e[tag=weapons.ally] at @s run function weapons:ability/focus/sanctuary/mend/nested_execute_1
tag @e[tag=weapons.ally] remove weapons.ally
function weapons:node/focus/luminary/given
