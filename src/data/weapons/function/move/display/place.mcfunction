# As a player, at their position: the display at the eyes, moved by x y z blocks, turned by yaw
# and pitch from the player's view.
$execute anchored eyes positioned ^ ^ ^ positioned ~$(x) ~$(y) ~$(z) rotated ~$(yaw) ~$(pitch) run tp @e[type=minecraft:item_display, tag=weapons.mine, limit=1] ~ ~ ~ ~ ~
