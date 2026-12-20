function weapons:combat/payload
scoreboard players set #s.factor weapons.calc 1500
function weapons:move/scale
scoreboard players set #p.life weapons.calc 11
scoreboard players set #p.speed weapons.calc 3
scoreboard players set #p.event weapons.calc 2
function weapons:ability/range/flight
function weapons:ability/homing
execute anchored eyes positioned ^ ^ ^0.3 rotated ~ ~ summon minecraft:item_display run function weapons:ability/shot/132
playsound minecraft:item.trident.throw player @a ~ ~ ~ 0.8 0.7
