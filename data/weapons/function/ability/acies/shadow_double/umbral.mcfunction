scoreboard players operation #t weapons.calc = @s weapons.a.double_umbral
scoreboard players remove @s weapons.a.double_umbral 1
execute if score @s weapons.a.double_umbral matches ..0 on passengers run kill @s[tag=weapons.d_umbral]
scoreboard players set #n weapons.calc 10
scoreboard players operation #t weapons.calc %= #n weapons.calc
execute unless score #t weapons.calc matches 0 run return 0
tag @e[distance=..4.0, type=!#weapons:not_target, type=!player, tag=!weapons.thing, tag=!weapons.companion] add weapons.in_reach
function weapons:ability/range/caster
execute if score #range weapons.calc matches 100 run tag @e[tag=weapons.in_reach, distance=..2] add weapons.ranged
execute unless score #range weapons.calc matches 100 run function weapons:ability/acies/shadow_double/umbral/nested_execute_0
tag @e[tag=weapons.in_reach] remove weapons.in_reach
tag @e[tag=weapons.ranged] add weapons.sighting
execute positioned ~ ~1 ~ if predicate weapons:free as @e[tag=weapons.sighting] run function weapons:terrain/sight/check
execute as @e[tag=weapons.sighting] run function weapons:terrain/sight/check
tag @e[tag=weapons.unseen] remove weapons.ranged
tag @e[tag=weapons.unseen] remove weapons.unseen
tag @e[tag=weapons.ranged] add weapons.target
tag @e[tag=weapons.ranged] remove weapons.ranged
scoreboard players set #umbral.cut weapons.calc 1
execute as @a[tag=weapons.master, limit=1] run scoreboard players set @s weapons.a.double_acting 1
scoreboard players set #s.factor weapons.calc 120
scoreboard players set #s.push weapons.calc 0
scoreboard players set #s.away weapons.calc 1
execute as @a[tag=weapons.master, limit=1] run function weapons:combat/strike
scoreboard players set #main weapons.calc 0
execute as @a[tag=weapons.master, limit=1] run scoreboard players set @s weapons.a.double_acting 0
scoreboard players set #umbral.cut weapons.calc 0
execute at @e[tag=weapons.struck] positioned ~ ~1 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/20
execute if score #s.count weapons.calc matches 1.. run playsound minecraft:entity.player.attack.sweep player @a ~ ~ ~ 0.4 1.8
