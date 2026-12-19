function weapons:combat/payload
scoreboard players set #p.arrow weapons.calc 1
scoreboard players set #s.factor weapons.calc 1500
function weapons:move/scale
scoreboard players set #p.pierce weapons.calc 1
function weapons:ability/range/flight
function weapons:ability/homing
execute anchored eyes positioned ^ ^ ^0.3 rotated ~ ~ summon minecraft:item_display run function weapons:ability/shot/292
playsound minecraft:item.crossbow.shoot player @a ~ ~ ~ 0.9 0.8
function weapons:impact/hit/5
