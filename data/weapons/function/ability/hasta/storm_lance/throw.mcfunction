function weapons:combat/payload
scoreboard players set #s.factor weapons.calc 1500
function weapons:move/scale
scoreboard players set #p.life weapons.calc 16
scoreboard players set #p.event weapons.calc 6
function weapons:ability/range/flight
function weapons:ability/homing
execute anchored eyes positioned ^ ^ ^0.3 rotated ~ ~ summon minecraft:item_display run function weapons:ability/shot/268
playsound minecraft:item.trident.thunder player @a ~ ~ ~ 0.5 1.7
