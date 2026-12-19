execute positioned ~ ~1 ~ rotated ~ 0 run function weapons:move/area/circle_3
scoreboard players set #s.factor weapons.calc 1000
scoreboard players set #s.push weapons.calc 0
function weapons:move/strike
playsound minecraft:entity.player.attack.sweep player @a ~ ~ ~ 0.9 0.6
