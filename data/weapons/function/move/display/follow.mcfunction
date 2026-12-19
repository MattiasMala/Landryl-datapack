function weapons:move/display/eyes
scoreboard players operation #dx weapons.calc = #x weapons.calc
scoreboard players operation #dx weapons.calc -= @s weapons.px
scoreboard players operation @s weapons.px = #x weapons.calc
execute unless score #dx weapons.calc matches -4000..4000 run scoreboard players set #dx weapons.calc 0
execute if score @s weapons.jumped matches 1.. run scoreboard players set #dx weapons.calc 0
execute store result storage weapons:tmp lead.x double 0.002 run scoreboard players get #dx weapons.calc
scoreboard players operation #dy weapons.calc = #y weapons.calc
scoreboard players operation #dy weapons.calc -= @s weapons.py
scoreboard players operation @s weapons.py = #y weapons.calc
execute unless score #dy weapons.calc matches -4000..4000 run scoreboard players set #dy weapons.calc 0
execute if score @s weapons.jumped matches 1.. run scoreboard players set #dy weapons.calc 0
execute store result storage weapons:tmp lead.y double 0.002 run scoreboard players get #dy weapons.calc
scoreboard players operation #dz weapons.calc = #z weapons.calc
scoreboard players operation #dz weapons.calc -= @s weapons.pz
scoreboard players operation @s weapons.pz = #z weapons.calc
execute unless score #dz weapons.calc matches -4000..4000 run scoreboard players set #dz weapons.calc 0
execute if score @s weapons.jumped matches 1.. run scoreboard players set #dz weapons.calc 0
execute store result storage weapons:tmp lead.z double 0.002 run scoreboard players get #dz weapons.calc
scoreboard players set @s weapons.jumped 0
function weapons:move/display/place with storage weapons:tmp lead
