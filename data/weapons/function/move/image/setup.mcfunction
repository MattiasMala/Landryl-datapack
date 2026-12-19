tag @s add weapons.display
tag @s add weapons.image.display
tag @s add weapons.image.mine
scoreboard players operation @s weapons.image = #me weapons.calc
scoreboard players set @s weapons.life 3
data merge entity @s {item_display: "head", teleport_duration: 1}
