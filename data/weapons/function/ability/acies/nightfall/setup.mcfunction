tag @s add weapons.night
data merge entity @s {Silent: 1b, NoGravity: 1b, immovable: 1b, hide_description: 1b}
effect give @s minecraft:invisibility infinite 0 true
attribute @s minecraft:scale base set 0.1
attribute @s minecraft:max_health base set 1024
data modify entity @s Health set value 1024.0f
