data merge entity @s {item: {id: "minecraft:stick", count: 1, components: {"minecraft:item_model": "weapons:vfx/orb_arcane_board", "minecraft:custom_model_data": {floats: [0.0f]}}}, billboard: "center", transformation: {translation: [-0.225f, 2.3f, 0.0f], left_rotation: [0.0f, 0.0f, 0.0f, 1.0f], scale: [0.35f, 0.35f, 1.0f], right_rotation: [0.0f, 0.0f, 0.0f, 1.0f]}, brightness: {sky: 15, block: 15}, teleport_duration: 1}
tag @s add weapons.vfx
tag @s add weapons.barrage
scoreboard players set @s weapons.vfx 61
scoreboard players set @s weapons.vfx.age 0
scoreboard players operation @s weapons.vfx.owner = #vfx.owner weapons.calc
