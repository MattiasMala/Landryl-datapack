tag @s add weapons.shade
scoreboard players operation @s weapons.t.a = #shade_slot weapons.calc
scoreboard players set #n weapons.calc 6
scoreboard players operation @s weapons.t.a %= #n weapons.calc
function weapons:vfx/set/273
data merge entity @s {teleport_duration: 4}
