tag @s add weapons.wild_claim
execute as @e[tag=weapons.wild_quarry, tag=!weapons.wild_claim] if score @s weapons.a.wild_quarry = #wild.owner weapons.calc at @s run function weapons:node/telum/wild_call/unmark
tag @s remove weapons.wild_claim
scoreboard players operation #p.owner weapons.calc = #wild.owner weapons.calc
function weapons:node/telum/wild_call/quarry
