$execute store result score #damage_look.gone weapons.calc run kill @e[type=minecraft:item_display, tag=weapons.cracks, scores={weapons.vfx.age=$(age)..}, sort=random, limit=$(cut)]
scoreboard players operation #damage_look.cut weapons.calc -= #damage_look.gone weapons.calc
