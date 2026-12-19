scoreboard players operation #fur.owner weapons.calc = @s weapons.t.owner
scoreboard players set #fur weapons.calc 0
execute as @a if score @s weapons.pid = #fur.owner weapons.calc if score @s weapons.attack matches 2 run scoreboard players operation #fur weapons.calc = @s weapons.node.telum.thick_fur
execute if score #fur weapons.calc matches ..0 run return 0
execute if score #fur weapons.calc matches 4.. run scoreboard players set #fur weapons.calc 3
execute if score #fur weapons.calc matches 1 run attribute @s minecraft:max_health modifier add weapons:thick_fur_1 0.1 add_multiplied_base
execute if score #fur weapons.calc matches 2 run attribute @s minecraft:max_health modifier add weapons:thick_fur_2 0.2 add_multiplied_base
execute if score #fur weapons.calc matches 3 run attribute @s minecraft:max_health modifier add weapons:thick_fur_3 0.3 add_multiplied_base
execute store result entity @s Health float 1 run attribute @s minecraft:max_health get
