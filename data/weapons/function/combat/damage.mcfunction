scoreboard players set #scale weapons.calc 1
execute if score #mode weapons.calc matches 1 run scoreboard players set #scale weapons.calc 2
scoreboard players operation #rate weapons.calc = #in.criticalRate weapons.calc
execute if score #rate weapons.calc matches ..-1 run scoreboard players set #rate weapons.calc 0
execute if score #rate weapons.calc matches 86.. run scoreboard players set #rate weapons.calc 85
scoreboard players operation #crit_factor weapons.calc = #in.criticalDamageBonus weapons.calc
scoreboard players operation #crit_factor weapons.calc *= #ten weapons.calc
scoreboard players add #crit_factor weapons.calc 1500
scoreboard players operation #crit_x weapons.calc = #crit_factor weapons.calc
scoreboard players set #crit weapons.calc 0
execute if score #mode weapons.calc matches 0 store result score #roll weapons.calc run random value 0..99
execute if score #mode weapons.calc matches 0 if score #roll weapons.calc < #rate weapons.calc run scoreboard players set #crit weapons.calc 1
execute if score #mode weapons.calc matches 0 if score #force_crit weapons.calc matches 1 run scoreboard players set #crit weapons.calc 1
execute if score #mode weapons.calc matches 0 if score #crit weapons.calc matches 0 run scoreboard players set #crit_factor weapons.calc 1000
execute if score #mode weapons.calc matches 1 run scoreboard players remove #crit_factor weapons.calc 1000
execute if score #mode weapons.calc matches 1 run scoreboard players operation #crit_factor weapons.calc *= #rate weapons.calc
execute if score #mode weapons.calc matches 1 run scoreboard players operation #crit_factor weapons.calc /= #hundred weapons.calc
execute if score #mode weapons.calc matches 1 run scoreboard players add #crit_factor weapons.calc 1000
scoreboard players operation #sharp weapons.calc = #in.sharp weapons.calc
scoreboard players set #per_level weapons.calc 50
scoreboard players operation #sharp weapons.calc *= #per_level weapons.calc
scoreboard players set #total weapons.calc 0
scoreboard players set #hit.earth weapons.calc 0
scoreboard players operation #min weapons.calc = #in.min.earth weapons.calc
scoreboard players operation #max weapons.calc = #in.max.earth weapons.calc
execute if score #max weapons.calc matches 1.. run function weapons:combat/damage/nested_execute_0
scoreboard players set #hit.thunder weapons.calc 0
scoreboard players operation #min weapons.calc = #in.min.thunder weapons.calc
scoreboard players operation #max weapons.calc = #in.max.thunder weapons.calc
execute if score #max weapons.calc matches 1.. run function weapons:combat/damage/nested_execute_1
scoreboard players set #hit.water weapons.calc 0
scoreboard players operation #min weapons.calc = #in.min.water weapons.calc
scoreboard players operation #max weapons.calc = #in.max.water weapons.calc
execute if score #max weapons.calc matches 1.. run function weapons:combat/damage/nested_execute_2
scoreboard players set #hit.fire weapons.calc 0
scoreboard players operation #min weapons.calc = #in.min.fire weapons.calc
scoreboard players operation #max weapons.calc = #in.max.fire weapons.calc
execute if score #max weapons.calc matches 1.. run function weapons:combat/damage/nested_execute_3
scoreboard players set #hit.air weapons.calc 0
scoreboard players operation #min weapons.calc = #in.min.air weapons.calc
scoreboard players operation #max weapons.calc = #in.max.air weapons.calc
execute if score #max weapons.calc matches 1.. run function weapons:combat/damage/nested_execute_4
scoreboard players set #hit.light weapons.calc 0
scoreboard players operation #min weapons.calc = #in.min.light weapons.calc
scoreboard players operation #max weapons.calc = #in.max.light weapons.calc
execute if score #max weapons.calc matches 1.. run function weapons:combat/damage/nested_execute_5
scoreboard players set #hit.darkness weapons.calc 0
scoreboard players operation #min weapons.calc = #in.min.darkness weapons.calc
scoreboard players operation #max weapons.calc = #in.max.darkness weapons.calc
execute if score #max weapons.calc matches 1.. run function weapons:combat/damage/nested_execute_6
scoreboard players set #hit.elemental weapons.calc 0
scoreboard players operation #min weapons.calc = #in.min.elemental weapons.calc
scoreboard players operation #max weapons.calc = #in.max.elemental weapons.calc
execute if score #max weapons.calc matches 1.. run function weapons:combat/damage/nested_execute_7
