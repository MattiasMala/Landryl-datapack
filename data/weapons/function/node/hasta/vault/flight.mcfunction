execute if score @s weapons.a.vaulting matches 28.. run return 0
execute unless entity @s[predicate=weapons:on_ground] run return 0
scoreboard players set @s weapons.a.vaulting 0
execute unless score @s weapons.node.hasta.vault matches 1.. run return 0
execute unless score @s weapons.attack matches 6 run return 0
function weapons:ability/range/caster
execute if score #range weapons.calc matches 100 run tag @e[distance=..1.5, type=!#weapons:not_target, type=!player, tag=!weapons.thing, tag=!weapons.companion] add weapons.target
execute unless score #range weapons.calc matches 100 run function weapons:node/hasta/vault/flight/nested_execute_0
execute unless entity @e[tag=weapons.target] run return 0
scoreboard players set #s.factor weapons.calc 1200
scoreboard players set #s.push weapons.calc 0
function weapons:combat/strike
function weapons:impact/hit/9
execute positioned ~ ~0.5 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/280
playsound minecraft:item.trident.hit player @a ~ ~ ~ 0.8 0.9
