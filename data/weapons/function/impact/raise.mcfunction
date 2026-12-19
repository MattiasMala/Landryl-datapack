execute positioned ~-0.5 ~-0.5 ~-0.5 if entity @a[dx=0, dy=0, dz=0] run return 0
execute positioned ~-0.5 ~-0.5 ~-0.5 if entity @e[tag=weapons.thing, dx=0, dy=0, dz=0] run return 0
execute as @e[type=minecraft:item_display, tag=weapons.raised, distance=..0.1, limit=1] run return run function weapons:impact/raise/again
execute summon minecraft:item_display run function weapons:impact/raise/new
