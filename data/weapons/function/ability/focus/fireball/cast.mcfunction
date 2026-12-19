function weapons:combat/payload
scoreboard players set #s.factor weapons.calc 1400
function weapons:move/scale
scoreboard players set #p.burst weapons.calc 3
scoreboard players set #p.speed weapons.calc 3
scoreboard players set #p.life weapons.calc 24
scoreboard players set #p.event weapons.calc 1
function weapons:ability/range/flight
function weapons:ability/homing
execute anchored eyes positioned ^ ^ ^0.3 rotated ~ ~ summon minecraft:item_display run function weapons:ability/shot/66
playsound minecraft:entity.blaze.shoot player @a ~ ~ ~ 0.8 0.9
