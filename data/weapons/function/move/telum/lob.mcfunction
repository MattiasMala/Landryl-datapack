scoreboard players set #main weapons.calc 1
function weapons:combat/payload
scoreboard players set #p.arrow weapons.calc 1
scoreboard players operation #s.factor weapons.calc = @s weapons.m.factor
function weapons:move/scale
scoreboard players set #p.gravity weapons.calc 7
scoreboard players set #p.burst weapons.calc 2
execute if score @s weapons.node.telum.demolitionist matches 1.. run scoreboard players set #p.burst weapons.calc 3
scoreboard players set #p.life weapons.calc 25
scoreboard players set #p.event weapons.calc 12
execute if score @s weapons.m.flag matches 1 run function weapons:move/telum/volley
scoreboard players set #p.trail weapons.calc 7
execute anchored eyes positioned ^ ^ ^0.3 rotated ~ ~-35 summon minecraft:marker run function weapons:combat/projectile/new
playsound minecraft:entity.arrow.shoot player @a ~ ~ ~ 0.8 0.8
