scoreboard players set #shown.made weapons.calc 0
execute store result score #shown.cut weapons.calc if entity @e[type=minecraft:item_display, tag=weapons.shown]
execute store result score #t weapons.calc if entity @e[type=minecraft:item_display, tag=weapons.heave]
scoreboard players operation #shown.cut weapons.calc += #t weapons.calc
scoreboard players operation #shown.cut weapons.calc -= #display_limit weapons.option
execute if score #shown.cut weapons.calc matches 1.. run function weapons:vfx/limit/oldest
