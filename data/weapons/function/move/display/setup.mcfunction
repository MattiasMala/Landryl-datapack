tag @s add weapons.display
tag @s add weapons.mine
scoreboard players operation @s weapons.pid = #me weapons.calc
data merge entity @s {item_display: "head", teleport_duration: 1}
item replace entity @s contents from entity @a[tag=weapons.holder, limit=1] weapon.mainhand
item modify entity @s contents weapons:move/bare
