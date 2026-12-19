execute if score @s weapons.a.ricochet_done matches 1.. run return 0
execute unless entity @s[type=minecraft:item_display] run return 0
scoreboard players operation #ricochet.owner weapons.calc = @s weapons.p.owner
scoreboard players set #ricochet.on weapons.calc 0
execute as @a if score @s weapons.pid = #ricochet.owner weapons.calc if score @s weapons.node.acies.ricochet matches 1.. if score @s weapons.attack matches 3 run scoreboard players set #ricochet.on weapons.calc 1
execute unless score #ricochet.on weapons.calc matches 1 run return 0
execute store result score #ricochet.yaw weapons.calc run data get entity @s Rotation[0] 1000
execute store result score #ricochet.pitch weapons.calc run data get entity @s Rotation[1] 1000
scoreboard players set #ricochet.minus weapons.calc -1
scoreboard players operation #ricochet.yabs weapons.calc = #ricochet.yaw weapons.calc
execute if score #ricochet.yabs weapons.calc matches ..-1 run scoreboard players operation #ricochet.yabs weapons.calc *= #ricochet.minus weapons.calc
scoreboard players operation #ricochet.pabs weapons.calc = #ricochet.pitch weapons.calc
execute if score #ricochet.pabs weapons.calc matches ..-1 run scoreboard players operation #ricochet.pabs weapons.calc *= #ricochet.minus weapons.calc
execute unless function weapons:node/acies/ricochet/reflect run return 0
scoreboard players set @s weapons.a.ricochet_done 1
execute unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/60
playsound minecraft:block.anvil.land player @a ~ ~ ~ 0.3 1.9
return 1
