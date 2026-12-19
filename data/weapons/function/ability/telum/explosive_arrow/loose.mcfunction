function weapons:combat/payload
scoreboard players set #p.damage weapons.calc 0
scoreboard players set #p.event weapons.calc 9
function weapons:ability/range/flight
function weapons:ability/homing
execute anchored eyes positioned ^ ^ ^0.3 rotated ~ ~ summon minecraft:item_display run function weapons:ability/shot/306
playsound minecraft:entity.arrow.shoot player @a ~ ~ ~ 0.9 0.9
playsound minecraft:entity.tnt.primed player @a ~ ~ ~ 0.5 1.6
