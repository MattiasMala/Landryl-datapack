scoreboard players set #found weapons.calc 1
tag @e[distance=..3, type=!#weapons:not_target, type=!player] add weapons.target
execute if score #slam.wide weapons.calc matches 1 run tag @e[distance=..4.5, type=!#weapons:not_target, type=!player] add weapons.target
function weapons:node/gravis/slam/spot
playsound minecraft:entity.zombie.attack_wooden_door player @a ~ ~ ~ 0.7 0.6
function weapons:impact/hit/82
