execute as @e[distance=..12, type=!player, type=!#weapons:not_target, type=!minecraft:armor_stand, tag=!weapons.thing, tag=!weapons.companion] run function weapons:node/telum/wild_call/foe
tag @e[tag=weapons.wild_foe, sort=nearest, limit=1] add weapons.wild_prey
tag @e[tag=weapons.wild_foe] remove weapons.wild_foe
