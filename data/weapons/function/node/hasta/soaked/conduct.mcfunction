scoreboard players operation #soaked.by weapons.calc = @s weapons.a.soaked_arc.by
execute as @a if score @s weapons.pid = #soaked.by weapons.calc if score @s weapons.node.hasta.soaked matches 1.. if score @s weapons.attack matches 6 run tag @s add weapons.soaker
execute unless entity @a[tag=weapons.soaker] run return 0
tag @s add weapons.target
scoreboard players operation #s.factor weapons.calc = @s weapons.a.soaked_bolt
scoreboard players set #soaked.pass weapons.calc 1
execute as @a[tag=weapons.soaker, limit=1] run function weapons:node/hasta/soaked/zap
scoreboard players set #soaked.pass weapons.calc 0
tag @a[tag=weapons.soaker] remove weapons.soaker
execute positioned ~ ~1 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/267
particle minecraft:splash ~ ~1 ~ 0.3 0.3 0.3 0 6
