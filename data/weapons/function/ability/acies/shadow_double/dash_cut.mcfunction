execute as @e[distance=..2, type=!#weapons:not_target, type=!player, tag=!weapons.thing] unless score @s weapons.a.double_whirl = #me weapons.calc run tag @s add weapons.target
tag @e[tag=weapons.target] add weapons.sighting
execute positioned ~ ~1 ~ if predicate weapons:free as @e[tag=weapons.sighting] run function weapons:terrain/sight/check
execute as @e[tag=weapons.sighting] run function weapons:terrain/sight/check
tag @e[tag=weapons.unseen] remove weapons.target
tag @e[tag=weapons.unseen] remove weapons.unseen
execute unless entity @e[tag=weapons.target] run return 0
scoreboard players operation @e[tag=weapons.target] weapons.a.double_whirl = #me weapons.calc
tag @s add weapons.copying
scoreboard players operation #owner weapons.calc = @s weapons.t.owner
execute as @a if score @s weapons.pid = #owner weapons.calc at @e[tag=weapons.copying, limit=1] run function weapons:ability/acies/shadow_double/dash_hit
tag @s remove weapons.copying
