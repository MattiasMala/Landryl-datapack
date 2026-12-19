scoreboard players set #look weapons.calc 40
function weapons:ability/range/aim
scoreboard players set #look.through weapons.calc 0
function weapons:ability/look
execute unless entity @e[tag=weapons.aim] run return run function weapons:ability/focus/smite/none
tag @e[tag=weapons.aim] add weapons.target
scoreboard players set #s.factor weapons.calc 1600
scoreboard players set #s.push weapons.calc 0
function weapons:combat/strike
execute at @e[tag=weapons.aim, limit=1] run function weapons:ability/focus/smite/light
function weapons:ability/look/done
