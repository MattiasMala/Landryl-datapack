execute unless score @s weapons.attack matches 3 run return 0
execute if score #cast.ultimate weapons.calc matches 1 run return 0
execute store result score #lucky.roll weapons.calc run random value 1..100
scoreboard players operation #lucky.chance weapons.calc = @s weapons.node.acies.lucky_coin
scoreboard players set #lucky.t weapons.calc 5
scoreboard players operation #lucky.chance weapons.calc *= #lucky.t weapons.calc
execute if score #lucky.roll weapons.calc > #lucky.chance weapons.calc run return 0
execute if score #cast.number weapons.calc matches 1 run scoreboard players set @s weapons.cd.acies.puncture 0
execute if score #cast.number weapons.calc matches 2 run scoreboard players set @s weapons.cd.acies.whirling_blades 0
execute if score #cast.number weapons.calc matches 3 run scoreboard players set @s weapons.cd.acies.eviscerate 0
execute if score #cast.number weapons.calc matches 4 run scoreboard players set @s weapons.cd.acies.blade_flurry 0
execute if score #cast.number weapons.calc matches 5 run scoreboard players set @s weapons.cd.acies.riposte 0
execute if score #cast.number weapons.calc matches 6 run scoreboard players set @s weapons.cd.acies.fan_of_knives 0
execute if score #cast.number weapons.calc matches 7 run scoreboard players set @s weapons.cd.acies.shadowstep 0
execute if score #cast.number weapons.calc matches 8 run scoreboard players set @s weapons.cd.acies.shadow_double 0
execute if score #cast.number weapons.calc matches 9 run scoreboard players set @s weapons.cd.acies.umbral_blades 0
playsound minecraft:block.amethyst_block.chime player @a ~ ~ ~ 0.8 1.8
execute positioned ~ ~1.2 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/56
