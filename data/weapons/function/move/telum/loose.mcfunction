scoreboard players set #main weapons.calc 1
function weapons:combat/payload
scoreboard players set #p.arrow weapons.calc 1
scoreboard players operation #s.factor weapons.calc = @s weapons.m.factor
execute if score @s weapons.node.telum.scattershot matches 1.. run function weapons:move/telum/split
function weapons:move/scale
scoreboard players set #p.gravity weapons.calc 3
execute if score @s weapons.m.level matches 1.. run scoreboard players set #p.gravity weapons.calc 1
execute if score @s weapons.m.flag matches 1 run function weapons:move/telum/volley
scoreboard players set #p.trail weapons.calc 4
execute anchored eyes positioned ^ ^ ^0.3 rotated ~ ~ summon minecraft:marker run function weapons:combat/projectile/new
scoreboard players set #p.event weapons.calc 0
execute if score @s weapons.move matches 94 anchored eyes positioned ^-0.35 ^-0.15 ^0.9 anchored feet unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/352
execute if score @s weapons.node.telum.scattershot matches 1.. run function weapons:move/telum/fan
playsound minecraft:entity.arrow.shoot player @a ~ ~ ~ 0.8 1.2
