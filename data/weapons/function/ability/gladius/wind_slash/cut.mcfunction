function weapons:combat/payload
scoreboard players set #s.factor weapons.calc 1300
function weapons:move/scale
scoreboard players set #p.pierce weapons.calc 1
scoreboard players set #p.wide weapons.calc 1
scoreboard players set #p.life weapons.calc 7
function weapons:ability/range/flight
function weapons:ability/homing
execute anchored eyes positioned ^ ^ ^0.3 rotated ~ ~ summon minecraft:item_display run function weapons:ability/shot/139
playsound minecraft:entity.breeze.shoot player @a ~ ~ ~ 0.7 1.3
function weapons:impact/hit/5
