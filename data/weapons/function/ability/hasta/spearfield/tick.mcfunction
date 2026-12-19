execute as @e[distance=..2, type=!#weapons:not_target, type=!player, tag=!weapons.thing] run function weapons:ability/hasta/spearfield/walk
execute unless entity @e[tag=weapons.target] run return 0
scoreboard players set #s.factor weapons.calc 500
scoreboard players set #s.push weapons.calc 0
execute as @a[tag=weapons.master, limit=1] run function weapons:combat/strike
execute at @e[tag=weapons.struck] unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/242
playsound minecraft:item.trident.hit player @a ~ ~ ~ 0.5 1.4
function weapons:node/hasta/tripwire/sprung
