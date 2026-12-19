# Vanilla health lost without a blocked hit (starvation bypasses Resistance): the same share of
# the max health (#delta is negative).
scoreboard players operation #loss weapons.calc = #delta weapons.calc
scoreboard players operation #loss weapons.calc *= @s weapons.max_hp
scoreboard players set #t weapons.calc 2000
scoreboard players operation #loss weapons.calc /= #t weapons.calc
scoreboard players operation @s weapons.hp += #loss weapons.calc
