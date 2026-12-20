scoreboard players set #t.kind weapons.calc 12
scoreboard players set #t.life weapons.calc 60
function weapons:ability/duration/life
scoreboard players operation #t.owner weapons.calc = @s weapons.pid
execute summon minecraft:mannequin run function weapons:ability/thing/make/12
execute positioned ~ ~1 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/81
execute at @e[tag=weapons.aim, limit=1] run summon minecraft:marker ~ ~ ~ {Tags: ["weapons.node.displacement"]}
tp @e[tag=weapons.aim, limit=1] ~ ~ ~
execute at @e[type=minecraft:marker, tag=weapons.node.displacement, limit=1] run tp @s ~ ~ ~
kill @e[type=minecraft:marker, tag=weapons.node.displacement]
function weapons:move/display/moved
function weapons:ability/look/done
execute at @s positioned ~ ~1 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/81
playsound minecraft:entity.enderman.teleport player @a ~ ~ ~ 0.7 1.4
execute at @s run playsound minecraft:entity.enderman.teleport player @a ~ ~ ~ 0.7 1.6
function weapons:impact/hit/16
return 1
