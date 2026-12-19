scoreboard players set @s weapons.move 0
function weapons:move/image/mine
kill @e[type=minecraft:item_display, tag=weapons.image.mine]
item modify entity @s weapon.mainhand weapons:move/show
