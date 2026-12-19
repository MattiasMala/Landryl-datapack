function weapons:ability/range/caster
execute if score #range weapons.calc matches 100 run tag @e[distance=..4, type=!#weapons:not_target, type=!player, tag=!weapons.thing, tag=!weapons.companion] add weapons.target
execute unless score #range weapons.calc matches 100 run function weapons:ability/gladius/sweeping_edge/hit/nested_execute_0
scoreboard players set #s.factor weapons.calc 1500
scoreboard players set #s.push weapons.calc 2
scoreboard players set #s.away weapons.calc 1
function weapons:combat/strike
execute positioned ~ ~1 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/119
execute at @e[tag=weapons.struck] positioned ~ ~1 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/120
playsound minecraft:entity.player.attack.sweep player @a ~ ~ ~ 1 0.7
execute at @e[tag=weapons.struck, sort=nearest, limit=1] run function weapons:impact/hit/4
execute if score @s weapons.node.gladius.collision matches 1.. run function weapons:node/gladius/collision/swept
