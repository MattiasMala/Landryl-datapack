function weapons:ability/range/caster
execute if score #range weapons.calc matches 100 run tag @e[distance=..12, type=!#weapons:not_target, type=!player, tag=!weapons.thing, tag=!weapons.companion] add weapons.conducted
execute unless score #range weapons.calc matches 100 run function weapons:node/gravis/conductive/flood/nested_execute_0
execute as @e[tag=weapons.conducted] at @s unless block ~ ~ ~ minecraft:water run tag @s remove weapons.conducted
tag @e[tag=weapons.clapped, tag=weapons.conducted] remove weapons.conducted
execute unless entity @e[tag=weapons.conducted] run return 0
tag @e[tag=weapons.conducted] add weapons.target
scoreboard players operation #s.factor weapons.calc = #slam.f weapons.calc
function weapons:combat/strike
execute at @e[tag=weapons.conducted] unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/195
tag @e[tag=weapons.conducted] add weapons.clapped
tag @e[tag=weapons.conducted] remove weapons.conducted
