tag @e[tag=weapons.aim, limit=1] add weapons.prey
scoreboard players set #leap weapons.calc 0
tag @s add weapons.master
execute as @e[tag=weapons.pack] at @e[tag=weapons.prey, limit=1] run function weapons:ability/telum/kill_command/leap
tag @s remove weapons.master
execute at @e[tag=weapons.prey, limit=1] positioned ~ ~1 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/267
execute at @e[tag=weapons.prey, limit=1] run function weapons:impact/hit/22
tag @e[tag=weapons.prey] remove weapons.prey
playsound minecraft:entity.wolf.growl player @a ~ ~ ~ 1 0.8
