scoreboard players remove @s weapons.a.double_riposte 1
tag @e[distance=..4, type=!#weapons:not_target, type=!player, tag=!weapons.thing, tag=!weapons.companion, tag=!weapons.nothing] add weapons.near
tag @e[type=minecraft:armor_stand, tag=weapons.near, tag=!weapons.dummy] remove weapons.near
tag @e[tag=weapons.near] add weapons.sighting
execute positioned ~ ~1 ~ if predicate weapons:free as @e[tag=weapons.sighting] run function weapons:terrain/sight/check
execute as @e[tag=weapons.sighting] run function weapons:terrain/sight/check
tag @e[tag=weapons.unseen] remove weapons.near
tag @e[tag=weapons.unseen] remove weapons.unseen
tag @e[tag=weapons.near, sort=nearest, limit=1] add weapons.answered
tag @e[tag=weapons.near] remove weapons.near
execute unless entity @e[tag=weapons.answered] run return 0
scoreboard players set @s weapons.a.double_riposte 0
execute on passengers run kill @s[tag=weapons.d_parry]
tag @e[tag=weapons.answered] add weapons.target
tag @s add weapons.copying
scoreboard players operation #owner weapons.calc = @s weapons.t.owner
execute as @a if score @s weapons.pid = #owner weapons.calc at @e[tag=weapons.copying, limit=1] facing entity @e[tag=weapons.answered, limit=1] feet run function weapons:ability/acies/shadow_double/answer
tag @s remove weapons.copying
tag @e[tag=weapons.answered] remove weapons.answered
