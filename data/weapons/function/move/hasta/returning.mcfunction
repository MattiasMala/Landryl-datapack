scoreboard players set #detached weapons.calc 1
scoreboard players add @s weapons.charge 1
tag @s add weapons.owner
execute as @e[type=minecraft:item_display, tag=weapons.mine, limit=1] at @s facing entity @a[tag=weapons.owner, limit=1] eyes run tp @s ^ ^ ^2.5
tag @s remove weapons.owner
execute anchored eyes positioned ^ ^ ^ if entity @e[type=minecraft:item_display, tag=weapons.mine, distance=..3] run return run function weapons:move/hasta/caught
execute if score @s weapons.charge matches 60.. run function weapons:move/hasta/caught
