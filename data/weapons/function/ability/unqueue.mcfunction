scoreboard players operation #ability weapons.calc = @s weapons.cast
scoreboard players operation #cast_real weapons.calc = @s weapons.cast_real
scoreboard players operation #cast.key weapons.calc = @s weapons.cast_key
scoreboard players set @s weapons.cast 0
return run function weapons:ability/start
