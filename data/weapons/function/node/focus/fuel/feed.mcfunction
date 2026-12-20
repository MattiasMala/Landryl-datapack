execute unless score @s weapons.a.fuel_wider matches 0.. run scoreboard players set @s weapons.a.fuel_wider 0
scoreboard players set #fuel weapons.calc 0
execute if score @s weapons.a.fuel_wider matches 0.. if entity @s[distance=..4] run scoreboard players set #fuel weapons.calc 1
execute if score @s weapons.a.fuel_wider matches 1.. if entity @s[distance=..5] run scoreboard players set #fuel weapons.calc 1
execute if score @s weapons.a.fuel_wider matches 2.. if entity @s[distance=..6] run scoreboard players set #fuel weapons.calc 1
execute if score @s weapons.a.fuel_wider matches 3.. if entity @s[distance=..7] run scoreboard players set #fuel weapons.calc 1
execute if score @s weapons.a.fuel_wider matches 4.. if entity @s[distance=..8] run scoreboard players set #fuel weapons.calc 1
execute unless score #fuel weapons.calc matches 1 run return 0
scoreboard players operation #fuel.owner weapons.calc = @s weapons.t.owner
scoreboard players set #fuel weapons.calc 0
execute as @a if score @s weapons.pid = #fuel.owner weapons.calc if score @s weapons.node.focus.fuel matches 1.. if score @s weapons.attack matches 1 run scoreboard players set #fuel weapons.calc 1
execute unless score #fuel weapons.calc matches 1 run return 0
execute if score @s weapons.a.fuel_wider matches ..3 run scoreboard players add @s weapons.a.fuel_wider 1
scoreboard players add @s weapons.t.life 40
execute at @s positioned ~ ~0.3 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/111
playsound minecraft:block.fire.ambient player @a ~ ~ ~ 1 0.7
