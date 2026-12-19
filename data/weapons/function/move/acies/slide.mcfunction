function weapons:move/acies/reach
tag @e[tag=weapons.target] add weapons.aim
function weapons:move/behind
tag @e[tag=weapons.aim] remove weapons.aim
execute at @s run function weapons:move/acies/slide_stab
