execute if score @s weapons.node.telum.lob matches 1.. if score @s weapons.node.telum.whistling_arrow matches 1.. if score @s weapons.ultimate.telum matches 3 run return run function weapons:move/telum/lob_start
execute if score @s weapons.node.telum.whistling_arrow matches 1.. run return run function weapons:move/start/telum_whistle
execute if score @s weapons.node.telum.lob matches 1.. run return run function weapons:move/telum/lob_start
return 0
