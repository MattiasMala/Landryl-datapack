scoreboard players set #range weapons.calc 100
scoreboard players operation #range weapons.calc += @s weapons.id.spellRange
scoreboard players operation #range weapons.calc += @s weapons.range_more
execute if score #range weapons.calc matches ..49 run scoreboard players set #range weapons.calc 50
execute if score #range weapons.calc matches 201.. run scoreboard players set #range weapons.calc 200
