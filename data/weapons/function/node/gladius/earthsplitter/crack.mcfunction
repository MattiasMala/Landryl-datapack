execute rotated ~ 0 summon minecraft:marker run function weapons:node/gladius/earthsplitter/line
tag @e[type=minecraft:armor_stand, tag=weapons.target, tag=!weapons.dummy] remove weapons.target
scoreboard players set #s.factor weapons.calc 800
scoreboard players set #s.push weapons.calc 0
function weapons:combat/strike
