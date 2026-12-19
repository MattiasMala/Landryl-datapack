scoreboard players set @s weapons.a.cry 2
function weapons:ability/range/caster
execute if score #range weapons.calc matches 100 run tag @e[distance=..8, type=!#weapons:not_target, type=!player, tag=!weapons.thing, tag=!weapons.companion] add weapons.cowed
execute unless score #range weapons.calc matches 100 run function weapons:ability/gravis/intimidating_cry/roar/nested_execute_0
function weapons:ability/efficiency
execute as @e[tag=weapons.cowed] facing entity @s feet rotated ~ 0 positioned as @s run function weapons:ability/gravis/intimidating_cry/roar/nested_execute_1
function weapons:node/gravis/collateral/thrown
tag @e[tag=weapons.cowed] remove weapons.cowed
execute positioned ~ ~0.08 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/174
scoreboard players operation #owner weapons.calc = @s weapons.pid
execute as @e[type=minecraft:item_display, tag=weapons.cry] if score @s weapons.vfx.owner = #owner weapons.calc run kill @s
scoreboard players operation #vfx.owner weapons.calc = @s weapons.pid
execute unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/175
playsound minecraft:entity.ravager.roar player @a ~ ~ ~ 1 0.9
function weapons:impact/hit/28
