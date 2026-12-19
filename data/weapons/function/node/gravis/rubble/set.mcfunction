execute at @s run tp @s ~ ~ ~ ~ 0
scoreboard players set #drop weapons.calc 12
execute at @s run function weapons:ability/look/drop
data merge entity @s {item: {id: "minecraft:stick", count: 1, components: {"minecraft:item_model": "weapons:thing/meteor"}}, billboard: "fixed", transformation: {translation: [0.0f, 0.2f, 0.0f], left_rotation: [0.0f, 0.0f, 0.0f, 1.0f], scale: [0.4f, 0.4f, 0.4f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, teleport_duration: 1}
tag @s add weapons.rubble_rock
execute positioned ~ ~0.5 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/233
