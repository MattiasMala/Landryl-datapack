execute at @e[tag=weapons.aim, limit=1] facing entity @s feet rotated ~ 0 positioned ^ ^ ^-1.5 run summon minecraft:marker ~ ~ ~ {Tags: ["weapons.way.goal"]}
function weapons:move/way
execute if score #way weapons.calc matches 1 at @e[type=minecraft:marker, tag=weapons.way.end, limit=1] anchored eyes run tp @s ~ ~ ~ facing entity @e[tag=weapons.aim, limit=1] eyes
function weapons:move/way/done
function weapons:move/display/moved
