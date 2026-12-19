execute store result score #now weapons.calc run time query gametime
scoreboard players operation #idle weapons.calc = #now weapons.calc
scoreboard players operation #idle weapons.calc -= @s weapons.dummy.last_time
execute if score #idle weapons.calc matches 100.. run scoreboard players set @s weapons.dummy.total 0
execute if score #idle weapons.calc matches 100.. run scoreboard players operation @s weapons.dummy.first = #now weapons.calc
scoreboard players operation @s weapons.dummy.total += #amount weapons.calc
scoreboard players operation @s weapons.dummy.last_time = #now weapons.calc
