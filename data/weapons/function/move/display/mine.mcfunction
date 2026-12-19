scoreboard players operation #me weapons.calc = @s weapons.pid
execute as @e[type=minecraft:item_display, tag=weapons.display] if score @s weapons.pid = #me weapons.calc run tag @s add weapons.mine
scoreboard players set @e[type=minecraft:item_display, tag=weapons.mine] weapons.life 3
