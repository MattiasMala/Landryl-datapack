function weapons:ability/range/caster
execute if score #range weapons.calc matches 100 run tag @e[distance=..2, type=!#weapons:not_target, type=!player, tag=!weapons.thing, tag=!weapons.companion] add weapons.target
execute unless score #range weapons.calc matches 100 run function weapons:ability/acies/umbral_blades/cut/nested_execute_0
scoreboard players set #umbral.cut weapons.calc 1
scoreboard players set #s.factor weapons.calc 300
scoreboard players set #s.push weapons.calc 0
function weapons:combat/strike
scoreboard players set #umbral.cut weapons.calc 0
execute at @e[tag=weapons.struck] positioned ~ ~1 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/20
execute if score #s.count weapons.calc matches 1.. run playsound minecraft:entity.player.attack.sweep player @a ~ ~ ~ 0.4 1.8
