function weapons:move/acies/reach
scoreboard players set #s.factor weapons.calc 1000
scoreboard players set #s.push weapons.calc 0
function weapons:move/strike
function weapons:move/acies/streak
execute if score @s weapons.move matches 3 run function weapons:move/acies/fangs
playsound minecraft:entity.player.attack.strong player @a ~ ~ ~ 0.8 1.3
function weapons:ability/stab
