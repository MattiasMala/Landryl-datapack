scoreboard players operation #me weapons.calc = @s weapons.pid
execute as @e[distance=..6, type=!#weapons:not_target, type=!player, tag=!weapons.thing] if score @s weapons.a.rushed = #me weapons.calc run tag @s add weapons.target
scoreboard players set #s.factor weapons.calc 1500
scoreboard players set #s.push weapons.calc 0
function weapons:combat/strike
tag @e[tag=weapons.struck] add weapons.crushed
tag @e[distance=..3, type=!#weapons:not_target, type=!player, tag=!weapons.thing] add weapons.target
tag @e[tag=weapons.crushed, tag=weapons.target] remove weapons.target
tag @e[tag=weapons.crushed] remove weapons.crushed
scoreboard players set #s.factor weapons.calc 500
scoreboard players set #s.push weapons.calc 0
function weapons:combat/strike
execute store result score #vfx.pick weapons.calc run random value 0..2
execute if score #vfx.pick weapons.calc matches 0 unless score #displays weapons.option matches 0 rotated ~ ~ summon minecraft:item_display run function weapons:vfx/new/225
execute if score #vfx.pick weapons.calc matches 1 unless score #displays weapons.option matches 0 rotated ~ ~ summon minecraft:item_display run function weapons:vfx/new/226
execute if score #vfx.pick weapons.calc matches 2 unless score #displays weapons.option matches 0 rotated ~ ~ summon minecraft:item_display run function weapons:vfx/new/227
execute unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/228
playsound minecraft:block.anvil.land player @a ~ ~ ~ 0.8 0.5
function weapons:impact/hit/68
