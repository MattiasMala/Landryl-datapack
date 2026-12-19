execute unless entity @e[type=armor_stand, tag=weapons.dummy, distance=..32] run return run tellraw @s {text: "No training dummy within 32 blocks.", color: "red"}
execute as @e[type=armor_stand, tag=weapons.dummy, distance=..32, sort=nearest, limit=1] run function weapons:combat/dummy/setup
tellraw @s {text: "Training dummy reset.", color: "green"}
