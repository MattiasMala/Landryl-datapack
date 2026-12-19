scoreboard players operation #crash.by weapons.calc = @s weapons.a.rubble_crash.by
tag @s add weapons.rubble_crashing
execute as @a if score @s weapons.pid = #crash.by weapons.calc run function weapons:node/gravis/rubble/crush
tag @s remove weapons.rubble_crashing
