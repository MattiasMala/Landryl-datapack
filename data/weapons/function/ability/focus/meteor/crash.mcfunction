tag @e[distance=..5, type=!#weapons:not_target, type=!player, tag=!weapons.thing] add weapons.target
scoreboard players set #s.factor weapons.calc 5000
scoreboard players set #s.push weapons.calc 0
scoreboard players set #s.away weapons.calc 1
execute as @a[tag=weapons.master, limit=1] run function weapons:combat/strike
execute unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/94
execute positioned ~ ~0.08 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/95
function weapons:impact/hit/16
execute as @a[tag=weapons.master, limit=1] run function weapons:ability/focus/meteor/crater
function weapons:node/focus/steam/meteor
