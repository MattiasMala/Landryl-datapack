function weapons:move/display/mine
function weapons:ability/cancel
kill @e[type=minecraft:item_display, tag=weapons.mine]
scoreboard players set @s weapons.move 0
scoreboard players set @s weapons.linger 0
scoreboard players set @s weapons.busy 0
scoreboard players set @s weapons.charge 0
scoreboard players set @s weapons.combo 0
scoreboard players set @s weapons.streak 0
scoreboard players set @s weapons.guarding 0
scoreboard players set @s weapons.guard 0
scoreboard players set @s weapons.barrage 0
attribute @s minecraft:knockback_resistance modifier remove weapons:planted
execute if items entity @s weapon.mainhand *[minecraft:custom_model_data, minecraft:custom_data~{weapon: {}}] run item modify entity @s weapon.mainhand weapons:move/show
execute if items entity @s weapon.offhand *[minecraft:custom_model_data, minecraft:custom_data~{weapon: {}}] run item modify entity @s weapon.offhand weapons:move/show
execute if items entity @s hotbar.0 *[minecraft:custom_model_data, minecraft:custom_data~{weapon: {}}] run item modify entity @s hotbar.0 weapons:move/show
execute if items entity @s hotbar.1 *[minecraft:custom_model_data, minecraft:custom_data~{weapon: {}}] run item modify entity @s hotbar.1 weapons:move/show
execute if items entity @s hotbar.2 *[minecraft:custom_model_data, minecraft:custom_data~{weapon: {}}] run item modify entity @s hotbar.2 weapons:move/show
execute if items entity @s hotbar.3 *[minecraft:custom_model_data, minecraft:custom_data~{weapon: {}}] run item modify entity @s hotbar.3 weapons:move/show
execute if items entity @s hotbar.4 *[minecraft:custom_model_data, minecraft:custom_data~{weapon: {}}] run item modify entity @s hotbar.4 weapons:move/show
execute if items entity @s hotbar.5 *[minecraft:custom_model_data, minecraft:custom_data~{weapon: {}}] run item modify entity @s hotbar.5 weapons:move/show
execute if items entity @s hotbar.6 *[minecraft:custom_model_data, minecraft:custom_data~{weapon: {}}] run item modify entity @s hotbar.6 weapons:move/show
execute if items entity @s hotbar.7 *[minecraft:custom_model_data, minecraft:custom_data~{weapon: {}}] run item modify entity @s hotbar.7 weapons:move/show
execute if items entity @s hotbar.8 *[minecraft:custom_model_data, minecraft:custom_data~{weapon: {}}] run item modify entity @s hotbar.8 weapons:move/show
execute if items entity @s inventory.0 *[minecraft:custom_model_data, minecraft:custom_data~{weapon: {}}] run item modify entity @s inventory.0 weapons:move/show
execute if items entity @s inventory.1 *[minecraft:custom_model_data, minecraft:custom_data~{weapon: {}}] run item modify entity @s inventory.1 weapons:move/show
execute if items entity @s inventory.2 *[minecraft:custom_model_data, minecraft:custom_data~{weapon: {}}] run item modify entity @s inventory.2 weapons:move/show
execute if items entity @s inventory.3 *[minecraft:custom_model_data, minecraft:custom_data~{weapon: {}}] run item modify entity @s inventory.3 weapons:move/show
execute if items entity @s inventory.4 *[minecraft:custom_model_data, minecraft:custom_data~{weapon: {}}] run item modify entity @s inventory.4 weapons:move/show
execute if items entity @s inventory.5 *[minecraft:custom_model_data, minecraft:custom_data~{weapon: {}}] run item modify entity @s inventory.5 weapons:move/show
execute if items entity @s inventory.6 *[minecraft:custom_model_data, minecraft:custom_data~{weapon: {}}] run item modify entity @s inventory.6 weapons:move/show
execute if items entity @s inventory.7 *[minecraft:custom_model_data, minecraft:custom_data~{weapon: {}}] run item modify entity @s inventory.7 weapons:move/show
execute if items entity @s inventory.8 *[minecraft:custom_model_data, minecraft:custom_data~{weapon: {}}] run item modify entity @s inventory.8 weapons:move/show
execute if items entity @s inventory.9 *[minecraft:custom_model_data, minecraft:custom_data~{weapon: {}}] run item modify entity @s inventory.9 weapons:move/show
execute if items entity @s inventory.10 *[minecraft:custom_model_data, minecraft:custom_data~{weapon: {}}] run item modify entity @s inventory.10 weapons:move/show
execute if items entity @s inventory.11 *[minecraft:custom_model_data, minecraft:custom_data~{weapon: {}}] run item modify entity @s inventory.11 weapons:move/show
execute if items entity @s inventory.12 *[minecraft:custom_model_data, minecraft:custom_data~{weapon: {}}] run item modify entity @s inventory.12 weapons:move/show
execute if items entity @s inventory.13 *[minecraft:custom_model_data, minecraft:custom_data~{weapon: {}}] run item modify entity @s inventory.13 weapons:move/show
execute if items entity @s inventory.14 *[minecraft:custom_model_data, minecraft:custom_data~{weapon: {}}] run item modify entity @s inventory.14 weapons:move/show
execute if items entity @s inventory.15 *[minecraft:custom_model_data, minecraft:custom_data~{weapon: {}}] run item modify entity @s inventory.15 weapons:move/show
execute if items entity @s inventory.16 *[minecraft:custom_model_data, minecraft:custom_data~{weapon: {}}] run item modify entity @s inventory.16 weapons:move/show
execute if items entity @s inventory.17 *[minecraft:custom_model_data, minecraft:custom_data~{weapon: {}}] run item modify entity @s inventory.17 weapons:move/show
execute if items entity @s inventory.18 *[minecraft:custom_model_data, minecraft:custom_data~{weapon: {}}] run item modify entity @s inventory.18 weapons:move/show
execute if items entity @s inventory.19 *[minecraft:custom_model_data, minecraft:custom_data~{weapon: {}}] run item modify entity @s inventory.19 weapons:move/show
execute if items entity @s inventory.20 *[minecraft:custom_model_data, minecraft:custom_data~{weapon: {}}] run item modify entity @s inventory.20 weapons:move/show
execute if items entity @s inventory.21 *[minecraft:custom_model_data, minecraft:custom_data~{weapon: {}}] run item modify entity @s inventory.21 weapons:move/show
execute if items entity @s inventory.22 *[minecraft:custom_model_data, minecraft:custom_data~{weapon: {}}] run item modify entity @s inventory.22 weapons:move/show
execute if items entity @s inventory.23 *[minecraft:custom_model_data, minecraft:custom_data~{weapon: {}}] run item modify entity @s inventory.23 weapons:move/show
execute if items entity @s inventory.24 *[minecraft:custom_model_data, minecraft:custom_data~{weapon: {}}] run item modify entity @s inventory.24 weapons:move/show
execute if items entity @s inventory.25 *[minecraft:custom_model_data, minecraft:custom_data~{weapon: {}}] run item modify entity @s inventory.25 weapons:move/show
execute if items entity @s inventory.26 *[minecraft:custom_model_data, minecraft:custom_data~{weapon: {}}] run item modify entity @s inventory.26 weapons:move/show
