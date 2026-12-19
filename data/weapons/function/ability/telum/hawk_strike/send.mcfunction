scoreboard players set #look weapons.calc 60
function weapons:ability/range/aim
scoreboard players set #look.through weapons.calc 0
function weapons:ability/look
execute unless entity @e[tag=weapons.aim] run return run function weapons:ability/telum/hawk_strike/none
scoreboard players operation #owner weapons.calc = @s weapons.pid
execute as @e[tag=weapons.thing, tag=weapons.hawk] if score @s weapons.t.owner = #owner weapons.calc run tag @s add weapons.own
execute as @e[tag=weapons.own] run function weapons:ability/thing/remove
execute as @e[tag=weapons.aim, limit=1] run function weapons:ability/telum/hawk_strike/prey
execute positioned ~ ~4 ~ run function weapons:ability/telum/hawk_strike/send/nested_execute_0
function weapons:ability/look/done
playsound minecraft:entity.phantom.swoop player @a ~ ~ ~ 0.9 1.5
