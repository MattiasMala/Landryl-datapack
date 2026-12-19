particle minecraft:cloud ~ ~0.8 ~ 1.4 0.5 1.4 0.01 3
scoreboard players operation #t weapons.calc = @s weapons.t.age
scoreboard players set #n weapons.calc 20
scoreboard players operation #t weapons.calc %= #n weapons.calc
execute unless score #t weapons.calc matches 0 run return 0
function weapons:ability/range/caster
execute if score #range weapons.calc matches 100 run tag @e[distance=..2.0, type=!#weapons:not_target, type=!player, tag=!weapons.thing, tag=!weapons.companion] add weapons.target
execute unless score #range weapons.calc matches 100 run function weapons:node/focus/steam/tick/nested_execute_0
scoreboard players set #s.factor weapons.calc 600
scoreboard players set #s.push weapons.calc 0
execute as @a[tag=weapons.master, limit=1] run function weapons:combat/strike
execute at @e[tag=weapons.struck] positioned ~ ~1 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/73
