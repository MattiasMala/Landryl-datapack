function weapons:move/gladius/arc
scoreboard players set #s.factor weapons.calc 2200
scoreboard players set #s.push weapons.calc 0
function weapons:combat/strike
execute positioned ~ ~1.1 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/123
execute at @e[tag=weapons.struck] positioned ~ ~1 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/124
execute at @e[tag=weapons.struck, sort=nearest, limit=1] run function weapons:impact/hit/4
execute if score @s weapons.node.gladius.earthsplitter matches 1.. run function weapons:node/gladius/earthsplitter/crack
