tag @s add weapons.wolf
tag @s add weapons.pet
tag @s add weapons.companion
execute as @a if score @s weapons.pid = #t.owner weapons.calc run tag @s add weapons.tamer
data modify entity @s Owner set from entity @a[tag=weapons.tamer, limit=1] UUID
tag @a[tag=weapons.tamer] remove weapons.tamer
data merge entity @s {PersistenceRequired: 1b, CollarColor: 13b}
attribute @s minecraft:attack_damage base set 0
attribute @s minecraft:movement_speed base set 0.4
effect give @s minecraft:resistance infinite 255 true
function weapons:node/telum/thick_fur/pet
