$execute if items entity @s $(slot) * run return run function weapons:ability/key/at_feet
$item replace entity @s $(slot) from entity @e[type=minecraft:item, tag=weapons.returning, limit=1] contents
kill @e[type=minecraft:item, tag=weapons.returning]
$execute if data storage weapons:tmp key{slot: "hotbar.$(selected)"} run function weapons:ability/slot/2
