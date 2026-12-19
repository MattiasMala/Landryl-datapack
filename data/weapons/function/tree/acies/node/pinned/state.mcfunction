scoreboard players add @s weapons.node.acies.pinned 0
scoreboard players operation #level weapons.calc = @s weapons.node.acies.pinned
scoreboard players set #near weapons.calc 0
execute if score @s weapons.node.acies.twin_fangs matches 1.. run scoreboard players add #near weapons.calc 1
execute if score @s weapons.node.acies.whirling_blades matches 1.. run scoreboard players add #near weapons.calc 1
scoreboard players set #state weapons.calc 0
execute if score #near weapons.calc matches 1.. run scoreboard players set #state weapons.calc 1
execute if score #level weapons.calc matches 1.. run scoreboard players set #state weapons.calc 1
execute if score #state weapons.calc matches 1 unless score #points weapons.calc matches 3.. run scoreboard players set #state weapons.calc 2
execute if score #level weapons.calc matches 1.. run scoreboard players set #state weapons.calc 3
