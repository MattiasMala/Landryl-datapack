scoreboard players set #near weapons.calc 0
execute if entity @e[distance=..8, type=!#weapons:not_target, type=!player, type=!minecraft:armor_stand, tag=!weapons.thing, tag=!weapons.companion] run scoreboard players set #near weapons.calc 1
execute if entity @e[distance=..8, type=minecraft:armor_stand, tag=weapons.dummy] run scoreboard players set #near weapons.calc 1
execute if score #near weapons.calc matches 0 run return run function weapons:ability/acies/killing_spree/none
scoreboard players set @s weapons.a.spree 60
scoreboard players operation #me weapons.calc = @s weapons.pid
execute as @e[distance=..48, type=!#weapons:not_target, type=!player] if score @s weapons.a.spree_cut = #me weapons.calc run scoreboard players set @s weapons.a.spree_cut 0
execute as @e[distance=..48, type=!#weapons:not_target, type=!player] if score @s weapons.a.spree_last = #me weapons.calc run scoreboard players set @s weapons.a.spree_last 0
playsound minecraft:entity.illusioner.prepare_mirror player @a ~ ~ ~ 0.8 1.4
function weapons:impact/hit/8
