particle minecraft:soul ~ ~0.4 ~ 0.1 0.15 0.1 0.004 1
execute unless entity @a[tag=weapons.master, distance=..1.2] run return 0
execute as @a[tag=weapons.master, limit=1] unless score @s weapons.a.souls matches ..4 run return 0
execute as @a[tag=weapons.master, limit=1] run function weapons:node/hasta/soul_lantern/take
execute unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/285
playsound minecraft:particle.soul_escape player @a ~ ~ ~ 1 1.2
function weapons:ability/thing/remove
