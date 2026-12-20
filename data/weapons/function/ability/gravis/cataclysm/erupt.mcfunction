scoreboard players set #slam.n weapons.calc 4
scoreboard players set #slam.r weapons.calc 16
execute if function weapons:node/gravis/slam/claim run return 0
tag @e[distance=..24.0, type=!#weapons:not_target, type=!player, tag=!weapons.thing, tag=!weapons.companion, predicate=weapons:on_ground] add weapons.in_reach
execute if score #slam.wide weapons.calc matches 1 run function weapons:ability/gravis/cataclysm/erupt/nested_execute_1
execute unless score #slam.wide weapons.calc matches 1 run function weapons:ability/gravis/cataclysm/erupt/nested_execute_3
scoreboard players set #s.factor weapons.calc 4000
scoreboard players set #s.push weapons.calc 0
execute as @a[tag=weapons.master, limit=1] run function weapons:combat/strike
scoreboard players set #main weapons.calc 0
execute rotated 0 0 positioned ^ ^ ^5 unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/215
execute rotated 45 0 positioned ^ ^ ^5 unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/215
execute rotated 90 0 positioned ^ ^ ^5 unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/215
execute rotated 135 0 positioned ^ ^ ^5 unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/215
execute rotated 180 0 positioned ^ ^ ^5 unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/215
execute rotated 225 0 positioned ^ ^ ^5 unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/215
execute rotated 270 0 positioned ^ ^ ^5 unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/215
execute rotated 315 0 positioned ^ ^ ^5 unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/215
execute positioned ~ ~0.08 ~ run function weapons:ability/gravis/cataclysm/erupt/nested_execute_4
execute unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/216
function weapons:ability/range/caster
execute if score #range weapons.calc matches ..56 run function weapons:impact/hit/59
execute if score #range weapons.calc matches 57..68 run function weapons:impact/hit/60
execute if score #range weapons.calc matches 69..81 run function weapons:impact/hit/61
execute if score #range weapons.calc matches 82..93 run function weapons:impact/hit/62
execute if score #range weapons.calc matches 94..106 run function weapons:impact/hit/63
execute if score #range weapons.calc matches 107..118 run function weapons:impact/hit/64
execute if score #range weapons.calc matches 119..131 run function weapons:impact/hit/65
execute if score #range weapons.calc matches 132..143 run function weapons:impact/hit/66
execute if score #range weapons.calc matches 144.. run function weapons:impact/hit/67
function weapons:node/gravis/slam
