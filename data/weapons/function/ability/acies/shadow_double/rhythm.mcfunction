scoreboard players operation #tier weapons.calc = @s weapons.speed_tier
scoreboard players operation #tier weapons.calc += @s weapons.id.rawAttackSpeed
execute if score #tier weapons.calc matches ..-1 run scoreboard players set #tier weapons.calc 0
execute if score #tier weapons.calc matches 6.. run scoreboard players set #tier weapons.calc 6
execute if score #tier weapons.calc matches 0 run scoreboard players set @e[tag=weapons.copying] weapons.a.image_wait 39
execute if score #tier weapons.calc matches 1 run scoreboard players set @e[tag=weapons.copying] weapons.a.image_wait 24
execute if score #tier weapons.calc matches 2 run scoreboard players set @e[tag=weapons.copying] weapons.a.image_wait 13
execute if score #tier weapons.calc matches 3 run scoreboard players set @e[tag=weapons.copying] weapons.a.image_wait 10
execute if score #tier weapons.calc matches 4 run scoreboard players set @e[tag=weapons.copying] weapons.a.image_wait 8
execute if score #tier weapons.calc matches 5 run scoreboard players set @e[tag=weapons.copying] weapons.a.image_wait 6
execute if score #tier weapons.calc matches 6 run scoreboard players set @e[tag=weapons.copying] weapons.a.image_wait 5
