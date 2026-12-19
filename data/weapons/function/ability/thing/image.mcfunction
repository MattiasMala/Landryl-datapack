data merge entity @s {hide_description: 1b, Silent: 1b}
tag @s add weapons.companion
attribute @s minecraft:max_health base set 1024
data modify entity @s Health set value 1024.0f
execute as @a if score @s weapons.pid = #t.owner weapons.calc run tag @s add weapons.imaged
data modify entity @s profile.id set from entity @a[tag=weapons.imaged, limit=1] UUID
item replace entity @s weapon.mainhand from entity @a[tag=weapons.imaged, limit=1] weapon.mainhand weapons:move/bare
tag @a[tag=weapons.imaged] remove weapons.imaged
scoreboard players add #double weapons.calc 1
scoreboard players operation @s weapons.t.a = #double weapons.calc
