execute store result score #now weapons.calc run data get entity @s Health 1000
execute if score #now weapons.calc < @s weapons.a.sunder_health run function weapons:ability/gladius/sunder/worse
function weapons:ability/gladius/sunder/seen
