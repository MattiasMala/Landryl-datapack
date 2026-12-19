kill @e[type=minecraft:item_display, tag=weapons.mine]
execute if items entity @s weapon.mainhand *[minecraft:custom_model_data, minecraft:custom_data~{weapon: {}}] run item modify entity @s weapon.mainhand weapons:move/show
