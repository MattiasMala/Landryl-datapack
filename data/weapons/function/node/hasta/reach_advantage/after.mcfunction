execute unless score #dealt weapons.calc matches 1.. run return 0
execute if score #ledge.strike weapons.calc matches 1 run return 0
execute if entity @s[tag=weapons.dummy] run return 0
scoreboard players set #push weapons.calc 0
execute as @a[tag=weapons.owner, limit=1] if score @s weapons.node.hasta.reach_advantage matches 1.. if score @s weapons.attack matches 6 run scoreboard players set #push weapons.calc 1
execute unless score #push weapons.calc matches 1 run return 0
execute unless entity @a[tag=weapons.owner, distance=4..] run return 0
execute positioned as @a[tag=weapons.owner, limit=1] facing entity @s feet rotated ~ 0 positioned as @s run function weapons:node/hasta/reach_advantage/after/nested_execute_0
scoreboard players operation #mark.by weapons.calc = @a[tag=weapons.owner, limit=1] weapons.pid
scoreboard players set @s weapons.a.ledge 60
scoreboard players operation @s weapons.a.ledge.by = #mark.by weapons.calc
tag @s add weapons.marked
execute store result score @s weapons.a.ledge_y run data get entity @s Pos[1] 1
execute positioned ~ ~0.8 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/281
