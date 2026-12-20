function weapons:ability/range/flight
function weapons:ability/homing
execute anchored eyes positioned ^ ^ ^0.3 rotated ~-28 ~-10 summon minecraft:item_display run function weapons:ability/shot/80
function weapons:impact/hit/16
execute if score @s weapons.node.focus.refraction matches 1.. as @e[tag=weapons.projectile, type=minecraft:item_display, distance=..4] if score @s weapons.p.serial = #serial weapons.calc run tag @s add weapons.node.refraction
