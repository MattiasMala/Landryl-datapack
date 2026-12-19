execute unless entity @s[type=minecraft:player] run return run function weapons:health/heal/companion
scoreboard players operation #heal weapons.calc = #delta weapons.calc
scoreboard players operation #heal weapons.calc *= @s weapons.max_hp
scoreboard players set #t weapons.calc 2000
scoreboard players operation #heal weapons.calc /= #t weapons.calc
function weapons:health/mend
