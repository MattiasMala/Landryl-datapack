execute unless entity @s[predicate=weapons:on_ground] run return 0
scoreboard players operation #ledge.fall weapons.calc = @s weapons.a.ledge_y
execute store result score #t weapons.calc run data get entity @s Pos[1] 1
scoreboard players operation #ledge.fall weapons.calc -= #t weapons.calc
execute unless score #ledge.fall weapons.calc matches 4.. run return 0
scoreboard players set @s weapons.a.ledge 0
scoreboard players operation #ledge.by weapons.calc = @s weapons.a.ledge.by
execute as @a if score @s weapons.pid = #ledge.by weapons.calc run tag @s add weapons.pusher
scoreboard players set #push weapons.calc 0
execute as @a[tag=weapons.pusher, limit=1] if score @s weapons.node.hasta.reach_advantage matches 1.. if score @s weapons.attack matches 6 run scoreboard players set #push weapons.calc 1
execute unless score #push weapons.calc matches 1 run return run tag @a[tag=weapons.pusher] remove weapons.pusher
scoreboard players remove #ledge.fall weapons.calc 3
scoreboard players set #t weapons.calc 25
scoreboard players operation #ledge.fall weapons.calc *= #t weapons.calc
scoreboard players operation #s.add weapons.calc = #ledge.fall weapons.calc
scoreboard players set #s.factor weapons.calc 0
tag @s add weapons.target
scoreboard players set #ledge.strike weapons.calc 1
execute as @a[tag=weapons.pusher, limit=1] run function weapons:combat/strike
scoreboard players set #ledge.strike weapons.calc 0
tag @a[tag=weapons.pusher] remove weapons.pusher
execute positioned ~ ~0.5 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/288
function weapons:impact/hit/9
