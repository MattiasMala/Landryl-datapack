execute rotated ~ 0 positioned ^ ^0.5 ^1.5 if block ~ ~ ~ #weapons:passable run tp @s ~ ~ ~
execute at @s run tp @s ~ ~ ~ ~ 0
scoreboard players set #drop weapons.calc 12
execute at @s run function weapons:ability/look/drop
data merge entity @s {item: {id: "minecraft:stick", count: 1, components: {"minecraft:item_model": "weapons:thing/totem"}}, billboard: "fixed", transformation: {translation: [0.0f, 0.5f, 0.0f], left_rotation: [0.0f, 0.0f, 0.0f, 1.0f], scale: [1.0f, 1.0f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, teleport_duration: 1}
tag @s add weapons.gravis_totem
