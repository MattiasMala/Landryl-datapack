execute on passengers run kill @s[tag=weapons.d_parry]
scoreboard players set @s weapons.a.double_riposte 30
scoreboard players set @s weapons.move 12
scoreboard players set @s weapons.move_t 0
scoreboard players set @s weapons.body_t 35
scoreboard players add @s weapons.body 1
execute unless score @s weapons.body matches 0..1 run scoreboard players set @s weapons.body 0
execute if score @s weapons.body matches 0 run item modify entity @s weapon.mainhand weapons:move/body/11_0
execute if score @s weapons.body matches 1 run item modify entity @s weapon.mainhand weapons:move/body/11_1
tag @s add weapons.vfx_mount
execute unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/36
tag @s remove weapons.vfx_mount
playsound minecraft:item.armor.equip_iron player @a ~ ~ ~ 0.8 1.4
