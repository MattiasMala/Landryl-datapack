scoreboard players add @s weapons.node.acies.death_sentence 0
scoreboard players operation #level weapons.calc = @s weapons.node.acies.death_sentence
scoreboard players set #state weapons.calc 1
execute if score #state weapons.calc matches 1 unless score #points weapons.calc matches 5.. run scoreboard players set #state weapons.calc 2
execute if score #level weapons.calc matches 1.. run scoreboard players set #state weapons.calc 3
