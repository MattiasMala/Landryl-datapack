execute unless score @s weapons.node.focus.displacement matches 1.. run return 0
execute unless score @s weapons.attack matches 1 run return 0
scoreboard players set #look weapons.calc 20
function weapons:ability/range/aim
scoreboard players set #look.through weapons.calc 0
function weapons:ability/look
execute if entity @e[tag=weapons.aim] run return run function weapons:node/focus/displacement/reach
function weapons:ability/look/done
return 0
