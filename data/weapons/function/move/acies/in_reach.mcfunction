function weapons:move/acies/reach
execute store result score #n weapons.calc if entity @e[tag=weapons.target]
tag @e[tag=weapons.target] remove weapons.target
execute if score #n weapons.calc matches 1.. run return 1
return 0
