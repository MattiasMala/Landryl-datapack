scoreboard players operation #me weapons.calc = @s weapons.t.a
execute as @e[type=minecraft:item_display, tag=weapons.image.display] if score @s weapons.image = #me weapons.calc run tag @s add weapons.image.mine
scoreboard players set @e[type=minecraft:item_display, tag=weapons.image.mine] weapons.life 3
