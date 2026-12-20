attribute @s minecraft:knockback_resistance modifier remove weapons:unbreakable
scoreboard players operation #owner weapons.calc = @s weapons.pid
execute as @e[type=minecraft:item_display, tag=weapons.unbreakable] if score @s weapons.vfx.owner = #owner weapons.calc run kill @s
execute positioned ~ ~0.08 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/209
execute unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/210
playsound minecraft:block.glass.break player @a ~ ~ ~ 1 0.6
function weapons:impact/hit/23
scoreboard players operation #s.add weapons.calc = @s weapons.a.spared
scoreboard players set @s weapons.a.spared 0
scoreboard players set #t weapons.calc 500
scoreboard players operation #s.add weapons.calc *= #t weapons.calc
scoreboard players operation #s.add weapons.calc /= #thousand weapons.calc
execute if score #s.add weapons.calc matches ..0 run return run scoreboard players set #s.add weapons.calc 0
tag @e[distance=..10.0, type=!#weapons:not_target, type=!player, tag=!weapons.thing, tag=!weapons.companion] add weapons.in_reach
function weapons:ability/range/caster
execute if score #range weapons.calc matches 100 run tag @e[tag=weapons.in_reach, distance=..5] add weapons.ranged
execute unless score #range weapons.calc matches 100 run function weapons:ability/gravis/unbreakable/burst/nested_execute_0
tag @e[tag=weapons.in_reach] remove weapons.in_reach
tag @e[tag=weapons.ranged] add weapons.sighting
execute positioned ~ ~1 ~ if predicate weapons:free as @e[tag=weapons.sighting] run function weapons:terrain/sight/check
execute as @e[tag=weapons.sighting] run function weapons:terrain/sight/check
tag @e[tag=weapons.unseen] remove weapons.ranged
tag @e[tag=weapons.unseen] remove weapons.unseen
tag @e[tag=weapons.ranged] add weapons.target
tag @e[tag=weapons.ranged] remove weapons.ranged
scoreboard players set #s.factor weapons.calc 0
scoreboard players set #s.push weapons.calc 0
function weapons:combat/strike
