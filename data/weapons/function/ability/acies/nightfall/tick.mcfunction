particle minecraft:large_smoke ~ ~1 ~ 3 0.8 3 0.01 6
scoreboard players operation #t weapons.calc = @s weapons.t.age
scoreboard players set #n weapons.calc 10
scoreboard players operation #t weapons.calc %= #n weapons.calc
execute unless score #t weapons.calc matches 1 run return 0
scoreboard players operation #owner weapons.calc = @s weapons.t.owner
scoreboard players operation #mark.by weapons.calc = @s weapons.t.owner
tag @s add weapons.luring
tag @e[distance=..8, type=!#weapons:not_target, type=!player, tag=!weapons.thing, tag=!weapons.companion] add weapons.in_dark
tag @e[tag=weapons.in_dark] add weapons.sighting
execute positioned ~ ~1 ~ if predicate weapons:free as @e[tag=weapons.sighting] run function weapons:terrain/sight/check
execute as @e[tag=weapons.sighting] run function weapons:terrain/sight/check
tag @e[tag=weapons.unseen] remove weapons.in_dark
tag @e[tag=weapons.unseen] remove weapons.unseen
execute as @e[tag=weapons.in_dark] unless score @s weapons.a.night_used = #owner weapons.calc run function weapons:ability/acies/nightfall/darkened
execute as @e[tag=weapons.in_dark, type=!minecraft:armor_stand] if function weapons:ability/acies/nightfall/hunting run damage @s 0 weapons:taunt by @e[type=minecraft:mannequin, tag=weapons.luring, limit=1]
tag @e[tag=weapons.in_dark] remove weapons.in_dark
tag @s remove weapons.luring
