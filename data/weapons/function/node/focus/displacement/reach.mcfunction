execute at @e[tag=weapons.aim, limit=1] run summon minecraft:marker ~ ~ ~ {Tags: ["weapons.way.goal"]}
function weapons:move/way
function weapons:move/way/done
execute if score #way weapons.calc matches 1 run return run function weapons:node/focus/displacement/trade
function weapons:ability/look/done
return 0
