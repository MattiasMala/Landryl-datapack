scoreboard players operation #owner weapons.calc = @s weapons.pid
execute as @e[tag=weapons.thing, tag=weapons.gravis_totem] if score @s weapons.t.owner = #owner weapons.calc run tag @s add weapons.linked
execute at @e[tag=weapons.linked] run function weapons:node/gravis/totemic_link/erupt
tag @e[tag=weapons.linked] remove weapons.linked
