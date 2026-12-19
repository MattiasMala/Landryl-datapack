scoreboard players add @s weapons.regen_t 1
execute unless score @s weapons.regen_t matches 100.. run return 0
scoreboard players set @s weapons.regen_t 0
scoreboard players set #heal weapons.calc 100
scoreboard players operation #heal weapons.calc += @s weapons.id.healthRegen
execute if score #heal weapons.calc matches ..0 run return 0
scoreboard players operation #heal weapons.calc *= @s weapons.id.healthRegenRaw
scoreboard players operation #heal weapons.calc /= #hundred weapons.calc
execute if score #heal weapons.calc matches 1.. run function weapons:health/mend
