# One piece of the build (weapons:tmp piece: its damage types as keys): pieces per damage type
# (type multipliers and wheel attack) and wheel defence (+2% damage taken from the element that
# beats it, -2% from the element it beats; the piece counts once).
from landryl.combat import WHEEL_BONUS
from landryl.identifications import BASE_ELEMENTS, DAMAGE_TYPES, WHEEL

for damage_type in DAMAGE_TYPES:
    execute if data storage weapons:tmp f"piece.{damage_type}" run scoreboard players add @s f"weapons.pieces.{damage_type}" 1
for incoming in BASE_ELEMENTS:
    WEAK_TO = WHEEL[incoming]
    for strong in BASE_ELEMENTS:
        if WHEEL[strong] == incoming:
            STRONG_AGAINST = strong
    scoreboard players set #wheel weapons.calc 0
    execute if data storage weapons:tmp f"piece.{WEAK_TO}" run scoreboard players add #wheel weapons.calc WHEEL_BONUS
    execute if data storage weapons:tmp f"piece.{STRONG_AGAINST}" run scoreboard players remove #wheel weapons.calc WHEEL_BONUS
    scoreboard players operation @s f"weapons.wheel.{incoming}" += #wheel weapons.calc
