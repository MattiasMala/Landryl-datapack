function weapons:move/gravis/arc
scoreboard players set #s.factor weapons.calc 400
scoreboard players set #s.push weapons.calc 0
function weapons:move/strike
playsound minecraft:entity.player.attack.sweep player @a ~ ~ ~ 0.7 0.9
