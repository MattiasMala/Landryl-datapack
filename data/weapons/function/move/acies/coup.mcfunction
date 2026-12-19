function weapons:move/acies/reach
execute as @e[tag=weapons.target, limit=1] run function weapons:move/acies/weak
scoreboard players set #s.factor weapons.calc 2500
scoreboard players set #s.push weapons.calc 0
function weapons:move/strike
function weapons:move/acies/streak
playsound minecraft:entity.player.attack.crit player @a ~ ~ ~ 0.9 0.8
function weapons:ability/stab
