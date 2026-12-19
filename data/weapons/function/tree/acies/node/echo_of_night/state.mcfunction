scoreboard players add @s weapons.node.acies.echo_of_night 0
scoreboard players operation #level weapons.calc = @s weapons.node.acies.echo_of_night
scoreboard players set #near weapons.calc 0
execute if score @s weapons.node.acies.shadow_double matches 1.. run scoreboard players add #near weapons.calc 1
execute if score @s weapons.node.acies.slip_away matches 1.. run scoreboard players add #near weapons.calc 1
scoreboard players set #state weapons.calc 0
execute if score #near weapons.calc matches 1.. run scoreboard players set #state weapons.calc 1
execute if score #level weapons.calc matches 1.. run scoreboard players set #state weapons.calc 1
execute if score #state weapons.calc matches 1 unless score #points weapons.calc matches 4.. run scoreboard players set #state weapons.calc 2
execute if score #level weapons.calc matches 1.. run scoreboard players set #state weapons.calc 3
