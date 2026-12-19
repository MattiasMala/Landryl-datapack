$item replace entity @s weapon.offhand from entity @s $(slot)
$item replace entity @s $(slot) from entity @e[type=minecraft:item_display, tag=weapons.swap, limit=1, sort=nearest] contents
$execute if data storage weapons:tmp key{slot: "hotbar.$(selected)"} run function weapons:ability/slot/3
