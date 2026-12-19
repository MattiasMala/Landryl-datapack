# /function weapons:dummy/remove: removes the nearest training dummy (within 32 blocks). Its
# click box covers it, so it cannot be broken by hand; the box goes by itself
# (weapons:combat/dummy/box).
execute unless entity @e[type=armor_stand, tag=weapons.dummy, distance=..32] run return run tellraw @s {text: "No training dummy within 32 blocks.", color: "red"}
kill @e[type=armor_stand, tag=weapons.dummy, distance=..32, sort=nearest, limit=1]
tellraw @s {text: "Training dummy removed.", color: "green"}
