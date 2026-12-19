tag @e[tag=weapons.jumped] add weapons.jolted
tag @e[tag=weapons.jumped] remove weapons.jumped
execute as @e[tag=weapons.jolted] at @s run function weapons:ability/gravis/thunderclap/jump
tag @e[tag=weapons.jumped] add weapons.target
execute if entity @e[tag=weapons.jumped] run function weapons:node/gravis/conductive/strike
tag @e[tag=weapons.jolted] remove weapons.jolted
