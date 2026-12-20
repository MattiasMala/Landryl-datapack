scoreboard players set @s weapons.a.cry 2
tag @e[distance=..16.0, type=!#weapons:not_target, type=!player, tag=!weapons.thing, tag=!weapons.companion] add weapons.in_reach
function weapons:ability/range/caster
execute if score #range weapons.calc matches 100 run tag @e[tag=weapons.in_reach, distance=..8] add weapons.ranged
execute unless score #range weapons.calc matches 100 run function weapons:ability/gravis/intimidating_cry/roar/nested_execute_0
tag @e[tag=weapons.in_reach] remove weapons.in_reach
tag @e[tag=weapons.ranged] add weapons.sighting
execute positioned ~ ~1 ~ if predicate weapons:free as @e[tag=weapons.sighting] run function weapons:terrain/sight/check
execute as @e[tag=weapons.sighting] run function weapons:terrain/sight/check
tag @e[tag=weapons.unseen] remove weapons.ranged
tag @e[tag=weapons.unseen] remove weapons.unseen
tag @e[tag=weapons.ranged] add weapons.cowed
tag @e[tag=weapons.ranged] remove weapons.ranged
function weapons:ability/efficiency
execute as @e[tag=weapons.cowed] facing entity @s feet rotated ~ 0 positioned as @s run function weapons:ability/gravis/intimidating_cry/roar/nested_execute_1
function weapons:node/gravis/collateral/thrown
tag @e[tag=weapons.cowed] remove weapons.cowed
execute positioned ~ ~0.08 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/180
scoreboard players operation #owner weapons.calc = @s weapons.pid
execute as @e[type=minecraft:item_display, tag=weapons.cry] if score @s weapons.vfx.owner = #owner weapons.calc run kill @s
scoreboard players operation #vfx.owner weapons.calc = @s weapons.pid
execute unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/181
playsound minecraft:entity.ravager.roar player @a ~ ~ ~ 1 0.9
function weapons:impact/hit/28
