execute if score #range weapons.calc matches 100 run return 0
scoreboard players operation #vfx.times weapons.calc = #range weapons.calc
scoreboard players operation #vfx.times weapons.calc *= #ten weapons.calc
function weapons:vfx/times
