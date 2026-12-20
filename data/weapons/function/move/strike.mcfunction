scoreboard players operation #s.factor weapons.calc *= @s weapons.m.factor
scoreboard players operation #s.factor weapons.calc /= #thousand weapons.calc
function weapons:ability/empower
scoreboard players set #attack_hit weapons.calc 1
scoreboard players set #main weapons.calc 1
function weapons:combat/strike
scoreboard players set #attack_hit weapons.calc 0
function weapons:ability/swing
