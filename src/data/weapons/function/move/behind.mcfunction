# As a player or an image of one: to the far side of the entity tagged weapons.aim, 1.5
# blocks past it, when a body two blocks tall could go there in a straight line from here
# (weapons:move/way), turned to look at it (from the eyes: without the anchor the game aims
# from the feet, and the player would look up). The caller reads #way: 1 when the step was
# made; with no free way, or nothing tagged, nothing happens and #way is 0.
execute at @e[tag=weapons.aim, limit=1] facing entity @s feet rotated ~ 0 positioned ^ ^ ^-1.5 run summon minecraft:marker ~ ~ ~ {Tags: ["weapons.way.goal"]}
function weapons:move/way
execute if score #way weapons.calc matches 1 at @e[type=minecraft:marker, tag=weapons.way.end, limit=1] anchored eyes run tp @s ~ ~ ~ facing entity @e[tag=weapons.aim, limit=1] eyes
function weapons:move/way/done
function weapons:move/display/moved
