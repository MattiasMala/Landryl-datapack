function weapons:ability/range/caster
execute if score #range weapons.calc matches 100 run tag @e[distance=..4, type=!#weapons:not_target, type=!player, tag=!weapons.thing, tag=!weapons.companion] add weapons.target
execute unless score #range weapons.calc matches 100 run function weapons:ability/hasta/wildfire_trap/fire/nested_execute_0
scoreboard players set #s.factor weapons.calc 1800
scoreboard players set #s.push weapons.calc 0
scoreboard players set #s.away weapons.calc 1
execute as @a[tag=weapons.master, limit=1] run function weapons:combat/strike
function weapons:impact/hit/10
execute as @a[tag=weapons.master, limit=1] run function weapons:ability/hasta/wildfire_trap/ignite
execute positioned ~ ~1 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/237
execute positioned ~ ~0.08 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/238
particle minecraft:lava ~ ~0.5 ~ 1 0.3 1 0 12
scoreboard players operation @s weapons.t.age = @s weapons.t.life
function weapons:node/hasta/tripwire/sprung
