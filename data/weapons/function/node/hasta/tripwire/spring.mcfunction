tag @s remove weapons.tripping
execute if entity @s[tag=weapons.tripped] run return 0
playsound minecraft:block.tripwire.click_off player @a ~ ~ ~ 0.8 1.2
function weapons:ability/hasta/wildfire_trap/fire
