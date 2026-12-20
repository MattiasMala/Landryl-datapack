execute unless predicate weapons:free run return run function weapons:node/telum/pin/wall
tag @e[distance=..1.8, type=!#weapons:not_target, type=!player, tag=!weapons.thing, tag=!weapons.companion] add weapons.pin_near
tag @e[type=minecraft:armor_stand, tag=weapons.pin_near, tag=!weapons.dummy] remove weapons.pin_near
tag @e[tag=weapons.pin_near] add weapons.sighting
execute positioned ~ ~1 ~ if predicate weapons:free as @e[tag=weapons.sighting] run function weapons:terrain/sight/check
execute as @e[tag=weapons.sighting] run function weapons:terrain/sight/check
tag @e[tag=weapons.unseen] remove weapons.pin_near
tag @e[tag=weapons.unseen] remove weapons.unseen
scoreboard players operation #pin.s weapons.calc = @s weapons.a.pin_hit
execute as @e[tag=weapons.pin_near] if score @s weapons.a.pin_hit = #pin.s weapons.calc run tag @s remove weapons.pin_near
execute unless entity @e[tag=weapons.pin_near] run return 0
scoreboard players operation @e[tag=weapons.pin_near] weapons.a.pin_hit = #pin.s weapons.calc
tag @e[tag=weapons.pin_near] add weapons.target
tag @e[tag=weapons.pin_near] remove weapons.pin_near
scoreboard players set #s.factor weapons.calc 800
scoreboard players set #s.push weapons.calc 0
execute if score @s weapons.a.pin_main matches 1 run scoreboard players set #main weapons.calc 1
execute as @a[tag=weapons.master, limit=1] run function weapons:combat/strike
scoreboard players set #main weapons.calc 0
execute at @e[tag=weapons.struck] positioned ~ ~0.8 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/333
