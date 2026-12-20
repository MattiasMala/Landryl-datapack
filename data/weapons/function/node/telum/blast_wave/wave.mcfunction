execute unless entity @e[tag=weapons.node.blasted] run return 0
execute as @e[tag=weapons.node.blasted] facing entity @s feet rotated ~ 0 positioned as @s run function weapons:node/telum/blast_wave/throw
execute unless entity @e[tag=weapons.node.walled] run return 0
scoreboard players operation #wave weapons.calc = #blast.factor weapons.calc
scoreboard players set #t weapons.calc 600
scoreboard players operation #wave weapons.calc *= #t weapons.calc
scoreboard players operation #wave weapons.calc /= #thousand weapons.calc
scoreboard players operation #s.factor weapons.calc = #wave weapons.calc
tag @e[tag=weapons.node.walled] add weapons.target
execute at @e[tag=weapons.node.walled] positioned ~ ~1 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/340
execute at @e[tag=weapons.node.walled, sort=nearest, limit=1] run function weapons:impact/hit/76
tag @e[tag=weapons.node.walled] remove weapons.node.walled
function weapons:combat/strike
