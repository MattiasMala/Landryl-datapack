tag @e[tag=weapons.lum.prey] add weapons.target
scoreboard players set #s.factor weapons.calc 600
scoreboard players set #s.push weapons.calc 0
function weapons:combat/strike
execute at @e[tag=weapons.struck] positioned ~ ~1 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/57
execute at @e[tag=weapons.struck, sort=nearest, limit=1] run function weapons:impact/hit/37
