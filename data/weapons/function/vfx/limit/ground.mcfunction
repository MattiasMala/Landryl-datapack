$execute store result score #damage_look.gone weapons.calc run kill @e[type=minecraft:item_display, tag=weapons.heave, scores={weapons.heave=$(heave)..}, sort=random, limit=$(cut)]
scoreboard players operation #damage_look.cut weapons.calc -= #damage_look.gone weapons.calc
