particle minecraft:dust{color: [0.949d, 0.831d, 0.416d], scale: 1.0d} ~ ~1.0 ~ 0.4 0.2 0.4 0 2 force
scoreboard players operation #t weapons.calc = @s weapons.t.age
scoreboard players set #n weapons.calc 10
scoreboard players operation #t weapons.calc %= #n weapons.calc
execute unless score #t weapons.calc matches 0 run return 0
tag @e[distance=..6.0, type=!#weapons:not_target, type=!player, tag=!weapons.thing, tag=!weapons.companion] add weapons.in_reach
function weapons:ability/range/caster
execute if score #range weapons.calc matches 100 run tag @e[tag=weapons.in_reach, distance=..3] add weapons.ranged
execute unless score #range weapons.calc matches 100 run function weapons:node/gladius/beacon/tick/nested_execute_0
tag @e[tag=weapons.in_reach] remove weapons.in_reach
tag @e[tag=weapons.ranged] add weapons.sighting
execute positioned ~ ~1 ~ if predicate weapons:free as @e[tag=weapons.sighting] run function weapons:terrain/sight/check
execute as @e[tag=weapons.sighting] run function weapons:terrain/sight/check
tag @e[tag=weapons.unseen] remove weapons.ranged
tag @e[tag=weapons.unseen] remove weapons.unseen
tag @e[tag=weapons.ranged] add weapons.target
tag @e[tag=weapons.ranged] remove weapons.ranged
tag @e[type=minecraft:armor_stand, tag=weapons.target, tag=!weapons.dummy] remove weapons.target
execute unless entity @e[tag=weapons.target] run return 0
execute as @a[tag=weapons.master, limit=1] run function weapons:ability/gladius/judgment/judge
tag @e[tag=weapons.target] remove weapons.target
