function weapons:ability/range/caster
execute if score #range weapons.calc matches 100 run tag @e[distance=..5, type=!#weapons:not_target, type=!player, tag=!weapons.thing, tag=!weapons.companion] add weapons.target
execute unless score #range weapons.calc matches 100 run function weapons:ability/gladius/divine_storm/burst/nested_execute_0
scoreboard players set #s.factor weapons.calc 2000
scoreboard players set #s.push weapons.calc 0
function weapons:combat/strike
function weapons:ability/efficiency
tag @s add weapons.self
tag @a[distance=..5, gamemode=!spectator, tag=!weapons.self] add weapons.ally
tag @e[distance=..5, tag=weapons.companion] add weapons.ally
tag @s remove weapons.self
execute as @e[tag=weapons.ally] at @s run function weapons:ability/gladius/divine_storm/burst/nested_execute_1
tag @e[tag=weapons.ally] remove weapons.ally
execute positioned ~ ~0.1 ~ run function weapons:ability/gladius/divine_storm/burst/nested_execute_2
execute at @e[tag=weapons.struck] unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/132
playsound minecraft:entity.lightning_bolt.thunder player @a ~ ~ ~ 0.5 1.8
function weapons:impact/hit/14
