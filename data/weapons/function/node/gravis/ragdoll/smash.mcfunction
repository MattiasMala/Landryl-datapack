scoreboard players operation #body weapons.calc = @s weapons.eid
execute as @e[distance=..1.0, type=!#weapons:not_target, type=!player, tag=!weapons.thing] unless score @s weapons.a.ragdoll.hit = #body weapons.calc run tag @s add weapons.target
tag @e[type=minecraft:armor_stand, tag=weapons.target, tag=!weapons.dummy] remove weapons.target
tag @e[tag=weapons.target] add weapons.sighting
execute positioned ~ ~1 ~ if predicate weapons:free as @e[tag=weapons.sighting] run function weapons:terrain/sight/check
execute as @e[tag=weapons.sighting] run function weapons:terrain/sight/check
tag @e[tag=weapons.unseen] remove weapons.target
tag @e[tag=weapons.unseen] remove weapons.unseen
execute unless entity @e[tag=weapons.target] run return 0
scoreboard players operation @e[tag=weapons.target] weapons.a.ragdoll.hit = #body weapons.calc
scoreboard players set #s.factor weapons.calc 800
scoreboard players set #s.push weapons.calc 0
scoreboard players set #s.away weapons.calc 1
scoreboard players set #main weapons.calc 1
execute as @a[tag=weapons.master, limit=1] run function weapons:combat/strike
scoreboard players set #main weapons.calc 0
execute positioned ~ ~1 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/222
function weapons:impact/hit/38
