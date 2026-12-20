$execute store result score #shown.gone weapons.calc run kill @e[type=minecraft:item_display, tag=weapons.shown, scores={weapons.vfx.age=$(age)..}, sort=random, limit=$(cut)]
scoreboard players operation #shown.cut weapons.calc -= #shown.gone weapons.calc
