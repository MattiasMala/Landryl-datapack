scoreboard players set #look weapons.calc 60
function weapons:ability/range/aim
scoreboard players set #look.through weapons.calc 0
function weapons:ability/look
execute at @e[tag=weapons.point, limit=1] run function weapons:ability/telum/blast_rain/mark/nested_execute_0
function weapons:ability/look/done
function weapons:impact/hit/40
