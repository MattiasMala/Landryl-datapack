scoreboard players set #damage_look.made weapons.calc 0
execute store result score #damage_look.cut weapons.calc if entity @e[type=minecraft:item_display, tag=weapons.cracks]
execute store result score #t weapons.calc if entity @e[type=minecraft:item_display, tag=weapons.heave]
scoreboard players operation #damage_look.cut weapons.calc += #t weapons.calc
scoreboard players operation #damage_look.cut weapons.calc -= #display_limit weapons.option
execute if score #damage_look.cut weapons.calc matches 1.. run function weapons:vfx/limit/oldest
