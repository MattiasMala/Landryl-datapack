data merge entity @s {item: {id: "minecraft:stick", count: 1, components: {"minecraft:item_model": "weapons:thing/meteor"}}, billboard: "fixed", transformation: {translation: [0.0f, 0.75f, 0.0f], left_rotation: [0.0f, 0.0f, 0.0f, 1.0f], scale: [1.5f, 1.5f, 1.5f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, teleport_duration: 1, brightness: {sky: 15, block: 15}}
execute positioned ~ ~18 ~ if predicate weapons:free run return run function weapons:ability/focus/meteor/sky
scoreboard players set #rise weapons.calc 0
scoreboard players set #rise.most weapons.calc 36
execute at @s run function weapons:terrain/rise
scoreboard players operation @s weapons.t.life = #rise weapons.calc
scoreboard players set #n weapons.calc 30
scoreboard players operation @s weapons.t.life *= #n weapons.calc
scoreboard players add @s weapons.t.life 35
scoreboard players set #n weapons.calc 36
scoreboard players operation @s weapons.t.life /= #n weapons.calc
execute if score @s weapons.t.life matches ..0 run scoreboard players set @s weapons.t.life 1
