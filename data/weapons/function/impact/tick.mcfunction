execute as @a[scores={weapons.shake=1..}] at @s run function weapons:impact/shake
execute as @e[type=minecraft:item_display, tag=weapons.heave] run function weapons:impact/heaved
execute as @e[type=minecraft:marker, tag=weapons.broken] if score @s weapons.broken matches ..59 at @s run function weapons:impact/legacy
execute as @e[type=minecraft:marker, tag=weapons.broken] at @s run function weapons:impact/legacy
