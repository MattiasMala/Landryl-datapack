execute store result score #length weapons.calc run data get storage weapons:tmp rest
execute if score #length weapons.calc matches ..0 run return 0
data modify storage weapons:tmp char set string storage weapons:tmp rest 0 1
function weapons:text/width/char
data modify storage weapons:tmp rest set string storage weapons:tmp rest 1
function weapons:text/width/step
