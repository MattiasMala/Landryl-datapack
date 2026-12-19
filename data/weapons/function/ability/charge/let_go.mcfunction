stopsound @a[distance=..48] player minecraft:block.respawn_anchor.charge
stopsound @a[distance=..48] player minecraft:block.beacon.activate
playsound minecraft:block.beacon.deactivate player @a ~ ~ ~ 0.5 1.5
execute if score @s weapons.move matches 130 run function weapons:ability/charge/lower/focus
execute if score @s weapons.move matches 111 run function weapons:ability/charge/lower/telum
execute if score @s weapons.move matches 20 run function weapons:ability/charge/lower/acies
execute if score @s weapons.move matches 43 run function weapons:ability/charge/lower/gladius
execute if score @s weapons.move matches 67 run function weapons:ability/charge/lower/gravis
execute if score @s weapons.move matches 92 run function weapons:ability/charge/lower/hasta
