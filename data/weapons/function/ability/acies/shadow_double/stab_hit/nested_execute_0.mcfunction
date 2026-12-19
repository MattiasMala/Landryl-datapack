scoreboard players set @s weapons.move 1
scoreboard players set @s weapons.move_t 0
scoreboard players set @s weapons.body_t 9
scoreboard players add @s weapons.body 1
execute unless score @s weapons.body matches 0..1 run scoreboard players set @s weapons.body 0
execute if score @s weapons.body matches 0 run item modify entity @s weapon.mainhand weapons:move/body/1_0
execute if score @s weapons.body matches 1 run item modify entity @s weapon.mainhand weapons:move/body/1_1
