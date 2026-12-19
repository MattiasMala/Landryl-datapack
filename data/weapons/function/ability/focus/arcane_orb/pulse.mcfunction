function weapons:ability/range/caster
execute if score #range weapons.calc matches 100 run tag @e[distance=..4, type=!#weapons:not_target, type=!player, tag=!weapons.thing, tag=!weapons.companion] add weapons.target
execute unless score #range weapons.calc matches 100 run function weapons:ability/focus/arcane_orb/pulse/nested_execute_0
scoreboard players set #s.factor weapons.calc 400
scoreboard players set #s.push weapons.calc 0
execute as @a[tag=weapons.master, limit=1] run function weapons:combat/strike
execute unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/78
execute at @e[tag=weapons.struck] positioned ~ ~1 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/79
playsound minecraft:block.amethyst_block.chime player @a ~ ~ ~ 1 0.8
function weapons:impact/hit/12
