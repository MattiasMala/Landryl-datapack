execute unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/263
execute unless score #landed weapons.calc matches 1 run return 0
function weapons:impact/hit/39
tag @e[tag=weapons.target] add weapons.shocked
scoreboard players set #jumps weapons.calc 4
execute at @e[tag=weapons.target, sort=nearest, limit=1] run function weapons:ability/hasta/storm_lance/jump
tag @e[tag=weapons.shocked] remove weapons.shocked
