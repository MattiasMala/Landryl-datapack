scoreboard players operation #tier weapons.calc = @s weapons.speed_tier
scoreboard players operation #tier weapons.calc += @s weapons.id.rawAttackSpeed
execute if score #tier weapons.calc matches ..-1 run scoreboard players set #tier weapons.calc 0
execute if score #tier weapons.calc matches 6.. run scoreboard players set #tier weapons.calc 6
execute if score #tier weapons.calc matches 0 run scoreboard players set @s weapons.cooldown 39
execute if score #tier weapons.calc matches 1 run scoreboard players set @s weapons.cooldown 24
execute if score #tier weapons.calc matches 2 run scoreboard players set @s weapons.cooldown 13
execute if score #tier weapons.calc matches 3 run scoreboard players set @s weapons.cooldown 10
execute if score #tier weapons.calc matches 4 run scoreboard players set @s weapons.cooldown 8
execute if score #tier weapons.calc matches 5 run scoreboard players set @s weapons.cooldown 6
execute if score #tier weapons.calc matches 6 run scoreboard players set @s weapons.cooldown 5
scoreboard players operation @s weapons.cooldown *= #cool weapons.calc
scoreboard players operation @s weapons.cooldown /= #thousand weapons.calc
execute if score @s weapons.cooldown matches ..0 run scoreboard players set @s weapons.cooldown 1
scoreboard players operation @s weapons.m.interval = @s weapons.cooldown
