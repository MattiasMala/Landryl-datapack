# As a player, at their position: the entities tagged weapons.target (by weapons:move/area/*)
# take one hit of an attack of the weapon (weapons:combat/strike).
# In: #s.factor  the damage of this hit (thousandths), × the factor of the move (weapons.m.factor)
#     #s.push    levels of Knockback added to the weapon's
#     #force_crit 1: the hit is a critical hit
# What the abilities of the player give to their next attacks comes first (weapons:ability/empower),
# what they do after a melee hit last (weapons:ability/swing). #attack_hit 1 while it lands: each
# enemy hit shows the grey hit effect of the plain attacks (weapons:combat/hit).
# Out: #s.count, how many it hit; they keep the tag weapons.struck until the next strike.
scoreboard players operation #s.factor weapons.calc *= @s weapons.m.factor
scoreboard players operation #s.factor weapons.calc /= #thousand weapons.calc
function weapons:ability/empower
scoreboard players set #attack_hit weapons.calc 1
scoreboard players set #main weapons.calc 1
function weapons:combat/strike
scoreboard players set #attack_hit weapons.calc 0
function weapons:ability/swing
