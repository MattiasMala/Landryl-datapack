# Damage of one main attack, the formula of landryl/combat.py (Python mirror: expected_hit).
# In (scores of weapons.calc):
#   #in.<sub effect>   the sub effects of DAMAGE_INPUTS     #in.min.<type> #in.max.<type> base damage
#   #in.sharp          Sharpness + Power levels             #mode  0 = an attack, 1 = expected value
#   #in.pieces.<type>  pieces of that damage type worn (Elemental, Light, Darkness multipliers)
# Out: #hit.<damage type> (each part, for the element wheel at the hit), #total, #crit (mode 0).
# Mode 0 rolls the base damage and the critical hit; mode 1 uses the average base and the
# critical hit weighted by its chance (DPS in the tooltip). Mode 1 works on doubled numbers
# (min + max instead of the average): its #total is twice the expected hit, halved only after
# the multiplication by the hits per second.
from landryl.combat import CRIT_BASE, CRIT_RATE_CAP, SHARPNESS_PER_LEVEL, TYPE_BONUS, type_elements
from landryl.identifications import DAMAGE_TYPES

scoreboard players set #scale weapons.calc 1
execute if score #mode weapons.calc matches 1 run scoreboard players set #scale weapons.calc 2

# critical hit: ×1.5 + Critical Damage Bonus, chance = Critical Rate (capped)
scoreboard players operation #rate weapons.calc = #in.criticalRate weapons.calc
execute if score #rate weapons.calc matches ..-1 run scoreboard players set #rate weapons.calc 0
execute if score #rate weapons.calc matches (CRIT_RATE_CAP + 1).. run scoreboard players set #rate weapons.calc CRIT_RATE_CAP
scoreboard players operation #crit_factor weapons.calc = #in.criticalDamageBonus weapons.calc
scoreboard players operation #crit_factor weapons.calc *= #ten weapons.calc
scoreboard players add #crit_factor weapons.calc CRIT_BASE
# the critical hit of this player, for a hit that an ability makes critical later (#p.critx)
scoreboard players operation #crit_x weapons.calc = #crit_factor weapons.calc
scoreboard players set #crit weapons.calc 0
execute if score #mode weapons.calc matches 0 store result score #roll weapons.calc run random value 0..99
execute if score #mode weapons.calc matches 0 if score #roll weapons.calc < #rate weapons.calc run scoreboard players set #crit weapons.calc 1
# a move can make its hit a critical hit (#force_crit, weapons:combat/payload)
execute if score #mode weapons.calc matches 0 if score #force_crit weapons.calc matches 1 run scoreboard players set #crit weapons.calc 1
execute if score #mode weapons.calc matches 0 if score #crit weapons.calc matches 0 run scoreboard players set #crit_factor weapons.calc 1000
# expected value: 1000 + (factor - 1000) × rate / 100
execute if score #mode weapons.calc matches 1 run scoreboard players remove #crit_factor weapons.calc 1000
execute if score #mode weapons.calc matches 1 run scoreboard players operation #crit_factor weapons.calc *= #rate weapons.calc
execute if score #mode weapons.calc matches 1 run scoreboard players operation #crit_factor weapons.calc /= #hundred weapons.calc
execute if score #mode weapons.calc matches 1 run scoreboard players add #crit_factor weapons.calc 1000

# Sharpness / Power: a % boost of every damage type
scoreboard players operation #sharp weapons.calc = #in.sharp weapons.calc
scoreboard players set #per_level weapons.calc SHARPNESS_PER_LEVEL
scoreboard players operation #sharp weapons.calc *= #per_level weapons.calc

# each damage type: (base + raw) × (1 + %) × critical hit × type multiplier (Elemental: the
# raw and % of the five base elements together)
scoreboard players set #total weapons.calc 0
for dtype in DAMAGE_TYPES:
    HIT = f"#hit.{dtype}"
    scoreboard players set HIT weapons.calc 0
    scoreboard players operation #min weapons.calc = f"#in.min.{dtype}" weapons.calc
    scoreboard players operation #max weapons.calc = f"#in.max.{dtype}" weapons.calc
    execute if score #max weapons.calc matches 1..:
        execute if score #mode weapons.calc matches 0 run function weapons:combat/roll
        execute if score #mode weapons.calc matches 1 run scoreboard players operation #base weapons.calc = #min weapons.calc
        execute if score #mode weapons.calc matches 1 run scoreboard players operation #base weapons.calc += #max weapons.calc
        scoreboard players operation #boost weapons.calc = #sharp weapons.calc
        scoreboard players set #raw weapons.calc 0
        for elem in type_elements(dtype):
            scoreboard players operation #t weapons.calc = f"#in.{elem}Damage" weapons.calc
            scoreboard players operation #t weapons.calc *= #ten weapons.calc
            scoreboard players operation #boost weapons.calc += #t weapons.calc
            scoreboard players operation #raw weapons.calc += f"#in.raw{elem.capitalize()}Damage" weapons.calc
        scoreboard players add #boost weapons.calc 1000
        execute if score #boost weapons.calc matches ..-1 run scoreboard players set #boost weapons.calc 0
        scoreboard players operation #raw weapons.calc *= #scale weapons.calc
        scoreboard players operation HIT weapons.calc = #base weapons.calc
        scoreboard players operation HIT weapons.calc += #raw weapons.calc
        scoreboard players operation HIT weapons.calc *= #boost weapons.calc
        scoreboard players operation HIT weapons.calc /= #thousand weapons.calc
        scoreboard players operation HIT weapons.calc *= #crit_factor weapons.calc
        scoreboard players operation HIT weapons.calc /= #thousand weapons.calc
        if dtype in TYPE_BONUS:
            PER_PIECE = TYPE_BONUS[dtype]
            scoreboard players set #type_factor weapons.calc PER_PIECE
            scoreboard players operation #type_factor weapons.calc *= f"#in.pieces.{dtype}" weapons.calc
            scoreboard players add #type_factor weapons.calc 1000
            scoreboard players operation HIT weapons.calc *= #type_factor weapons.calc
            scoreboard players operation HIT weapons.calc /= #thousand weapons.calc
        execute if score HIT weapons.calc matches ..-1 run scoreboard players set HIT weapons.calc 0
        scoreboard players operation #total weapons.calc += HIT weapons.calc
