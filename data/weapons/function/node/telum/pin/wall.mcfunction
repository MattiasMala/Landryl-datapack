scoreboard players set @s weapons.t.a 1
execute positioned ^ ^ ^-0.5 run function weapons:node/telum/pin/wall/nested_execute_0
scoreboard players operation @s weapons.t.age = @s weapons.t.life
