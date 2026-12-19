function weapons:move/display/mine
execute unless entity @e[type=minecraft:item_display, tag=weapons.mine, limit=1] run function weapons:move/display/new
