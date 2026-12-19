scoreboard players set #base_count weapons.calc 0
execute if data storage weapons:tmp instance.damage.earth run scoreboard players add #base_count weapons.calc 1
execute if data storage weapons:tmp instance.damage.thunder run scoreboard players add #base_count weapons.calc 1
execute if data storage weapons:tmp instance.damage.water run scoreboard players add #base_count weapons.calc 1
execute if data storage weapons:tmp instance.damage.fire run scoreboard players add #base_count weapons.calc 1
execute if data storage weapons:tmp instance.damage.air run scoreboard players add #base_count weapons.calc 1
scoreboard players set #sole_count weapons.calc 0
execute if data storage weapons:tmp instance.damage.light run scoreboard players add #sole_count weapons.calc 1
execute if data storage weapons:tmp instance.damage.darkness run scoreboard players add #sole_count weapons.calc 1
execute if data storage weapons:tmp instance.damage.elemental run scoreboard players add #sole_count weapons.calc 1
scoreboard players set #valid weapons.calc 1
execute if score #sole_count weapons.calc matches 2.. run scoreboard players set #valid weapons.calc 0
execute if score #sole_count weapons.calc matches 1 if score #base_count weapons.calc matches 1.. run scoreboard players set #valid weapons.calc 0
execute if score #valid weapons.calc matches 0 run tellraw @s {text: "Light, Darkness and Elemental can't be together or with other elements.", color: "red"}
execute if score #valid weapons.calc matches 0 run return fail
execute if score #base_count weapons.calc matches 5 run function weapons:damage/merge
function weapons:instance/to_hand
return 1
