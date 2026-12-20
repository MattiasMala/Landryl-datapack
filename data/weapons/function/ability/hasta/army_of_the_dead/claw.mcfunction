tag @s remove weapons.wound
tag @s add weapons.lunging
item modify entity @s contents weapons:vfx/frame_3
tag @e[tag=weapons.sought] add weapons.target
scoreboard players set #s.factor weapons.calc 300
scoreboard players set #s.push weapons.calc 0
execute as @a[tag=weapons.master, limit=1] run function weapons:combat/strike
scoreboard players set #main weapons.calc 0
execute at @e[tag=weapons.sought] positioned ~ ~1 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/280
playsound minecraft:entity.vex.charge player @a ~ ~ ~ 0.4 0.8
