tag @e[type=minecraft:marker, tag=weapons.grave, distance=..12, sort=nearest, limit=6] add weapons.rising
execute unless entity @e[tag=weapons.rising] run return run function weapons:ability/hasta/army_of_the_dead/none
execute at @e[tag=weapons.rising] run function weapons:ability/hasta/army_of_the_dead/rise
kill @e[tag=weapons.rising]
playsound minecraft:entity.zombie_villager.converted player @a ~ ~ ~ 0.8 0.6
execute positioned ~ ~0.08 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/278
function weapons:impact/hit/8
