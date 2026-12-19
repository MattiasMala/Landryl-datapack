scoreboard players set #base_count weapons.calc 0
execute if data storage weapons:tmp instance.element.earth run scoreboard players add #base_count weapons.calc 1
execute if data storage weapons:tmp instance.element.thunder run scoreboard players add #base_count weapons.calc 1
execute if data storage weapons:tmp instance.element.water run scoreboard players add #base_count weapons.calc 1
execute if data storage weapons:tmp instance.element.fire run scoreboard players add #base_count weapons.calc 1
execute if data storage weapons:tmp instance.element.air run scoreboard players add #base_count weapons.calc 1
scoreboard players set #sole_count weapons.calc 0
execute if data storage weapons:tmp instance.element.light run scoreboard players add #sole_count weapons.calc 1
execute if data storage weapons:tmp instance.element.darkness run scoreboard players add #sole_count weapons.calc 1
execute if data storage weapons:tmp instance.element.elemental run scoreboard players add #sole_count weapons.calc 1
scoreboard players set #valid weapons.calc 1
execute if score #sole_count weapons.calc matches 2.. run scoreboard players set #valid weapons.calc 0
execute if score #sole_count weapons.calc matches 1 if score #base_count weapons.calc matches 1.. run scoreboard players set #valid weapons.calc 0
execute if score #valid weapons.calc matches 0 run tellraw @s {text: "Light, Darkness and Elemental can't be together or with other elements.", color: "red"}
execute if score #valid weapons.calc matches 0 run return fail
execute if score #base_count weapons.calc matches 5 run data modify storage weapons:tmp instance.element set value {elemental: 1b}
execute if score #base_count weapons.calc matches 5 run tellraw @s {text: "Earth, Thunder, Water, Fire and Air together: Elemental.", color: "light_purple"}
function weapons:instance/to_hand
return 1
