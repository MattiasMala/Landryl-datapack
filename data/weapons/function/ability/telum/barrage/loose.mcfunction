scoreboard players operation #owner weapons.calc = @s weapons.pid
execute as @e[tag=weapons.thing, tag=weapons.barrage] if score @s weapons.t.owner = #owner weapons.calc run tag @s add weapons.aimed
function weapons:combat/payload
scoreboard players set #p.arrow weapons.calc 1
scoreboard players set #s.factor weapons.calc 700
function weapons:move/scale
scoreboard players set #p.event weapons.calc 8
function weapons:ability/range/flight
function weapons:ability/homing
execute anchored eyes positioned ^ ^ ^0.3 anchored feet facing entity @e[tag=weapons.aimed, limit=1] feet summon minecraft:item_display run function weapons:ability/shot/296
tag @e[tag=weapons.aimed] remove weapons.aimed
execute anchored eyes positioned ^ ^ ^1 anchored feet unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/297
playsound minecraft:entity.arrow.shoot player @a ~ ~ ~ 0.8 1.4
function weapons:impact/hit/42
