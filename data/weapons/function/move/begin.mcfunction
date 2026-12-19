scoreboard players set @s weapons.move_t 0
scoreboard players set @s weapons.linger 0
scoreboard players set @s weapons.combo_idle 0
scoreboard players set #began weapons.calc 1
scoreboard players operation @s weapons.m.factor = #m.factor weapons.calc
scoreboard players operation @s weapons.m.level = #m.level weapons.calc
scoreboard players operation @s weapons.m.flag = #m.flag weapons.calc
execute if score #cool weapons.calc matches 1.. run function weapons:move/cooldown
execute if score #body weapons.calc matches 1.. run function weapons:move/body
execute unless score #body weapons.calc matches 1.. unless items entity @s weapon.mainhand *[minecraft:custom_model_data={flags: [true]}] run item modify entity @s weapon.mainhand weapons:move/hide
