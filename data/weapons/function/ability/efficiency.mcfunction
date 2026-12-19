scoreboard players set #efficiency weapons.calc 100
scoreboard players operation #efficiency weapons.calc += @s weapons.id.spellEfficiency
execute if score #efficiency weapons.calc matches ..49 run scoreboard players set #efficiency weapons.calc 50
execute if score #efficiency weapons.calc matches 201.. run scoreboard players set #efficiency weapons.calc 200
