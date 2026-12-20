execute at @e[type=minecraft:marker, tag=weapons.way.end, limit=1] run tp @s ~ ~ ~
function weapons:move/way/done
function weapons:move/display/moved
execute at @s positioned ~ ~1 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/81
playsound minecraft:entity.enderman.teleport player @a ~ ~ ~ 0.7 1.6
function weapons:impact/hit/12
