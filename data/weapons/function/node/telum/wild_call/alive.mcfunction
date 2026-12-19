execute store result score #wild.left weapons.calc run data get entity @s Health 1000
execute if score #wild.left weapons.calc matches 1.. run return run tag @s add weapons.wild_prey
function weapons:node/telum/wild_call/unmark
