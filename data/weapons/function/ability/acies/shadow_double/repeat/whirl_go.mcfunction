scoreboard players operation #me weapons.calc = @s weapons.t.a
execute as @e[distance=..32, type=!#weapons:not_target, type=!player] if score @s weapons.a.double_whirl = #me weapons.calc run scoreboard players set @s weapons.a.double_whirl 0
execute at @s run tp @s ~ ~ ~ ~ 0
scoreboard players set @s weapons.a.double_dash 6
scoreboard players set @s weapons.move 8
scoreboard players set @s weapons.move_t 0
scoreboard players set @s weapons.body_t 13
scoreboard players add @s weapons.body 1
execute unless score @s weapons.body matches 0..1 run scoreboard players set @s weapons.body 0
execute if score @s weapons.body matches 0 run item modify entity @s weapon.mainhand weapons:move/body/8_0
execute if score @s weapons.body matches 1 run item modify entity @s weapon.mainhand weapons:move/body/8_1
tag @s add weapons.vfx_mount
execute unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/31
tag @s remove weapons.vfx_mount
playsound minecraft:entity.player.attack.sweep player @a ~ ~ ~ 0.8 1.4
