particle minecraft:sweep_attack ~ ~1 ~ 2.5 0.6 2.5 0 2
scoreboard players operation #t weapons.calc = @s weapons.a.cuts
scoreboard players set #n weapons.calc 5
scoreboard players operation #t weapons.calc %= #n weapons.calc
execute unless score #t weapons.calc matches 0 run return 0
function weapons:ability/range/caster
execute if score #range weapons.calc matches 100 run tag @e[distance=..6, type=!#weapons:not_target, type=!player, tag=!weapons.thing, tag=!weapons.companion] add weapons.target
execute unless score #range weapons.calc matches 100 run function weapons:ability/gladius/hundred_cuts/each/nested_execute_0
scoreboard players set #s.factor weapons.calc 500
scoreboard players set #s.push weapons.calc 0
function weapons:combat/strike
scoreboard players operation #vfx.owner weapons.calc = @s weapons.pid
execute unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/144
execute at @e[tag=weapons.struck] positioned ~ ~1 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/145
playsound minecraft:entity.player.attack.sweep player @a ~ ~ ~ 0.6 1.6
function weapons:impact/hit/2
