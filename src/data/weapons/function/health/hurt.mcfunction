# Hits blocked by Resistance this tick (weapons.hurt, tenths of a vanilla HP), with the flags
# set by the advancements weapons:hurt/* (category and element of the hit):
#   damage × HEALTH_SCALE / 10
#   × (1 - reductions, at most 80%: protection enchantments 4% per point, Defence, element Defence)
#   × (1 + element wheel of the worn pieces) × (1 + 4% per Darkness piece)
# (landryl/combat.py damage_taken), then × 40% when the guard of a Gladius weapon is up and the
# hit comes from the front (Guard Stance, weapons:move/gladius/attack).
from landryl.combat import DARKNESS_TAKEN, EPF_THOUSANDTHS, HEALTH_SCALE, HIT_ELEMENTS, PROTECTIONS, REDUCTION_CAP
from landryl.identifications import BASE_ELEMENTS

scoreboard players operation #damage weapons.calc = @s weapons.hurt
scoreboard players set @s weapons.hurt 0
scoreboard players set #t weapons.calc HEALTH_SCALE
scoreboard players operation #damage weapons.calc *= #t weapons.calc
scoreboard players operation #damage weapons.calc /= #ten weapons.calc

# reductions: Defence, protection enchantments (vanilla points), element Defence
scoreboard players operation #reduction weapons.calc = @s weapons.reduction
scoreboard players set #epf weapons.calc 0
for protection_id, protection in PROTECTIONS.items():
    PER_LEVEL = protection[0]
    scoreboard players set #t weapons.calc PER_LEVEL
    scoreboard players operation #t weapons.calc *= @s f"weapons.protection.{protection_id}"
    if protection[1] is None:
        scoreboard players operation #epf weapons.calc += #t weapons.calc
    else:
        execute if score @s f"weapons.hit.{protection[1]}" matches 1.. run scoreboard players operation #epf weapons.calc += #t weapons.calc
scoreboard players set #t weapons.calc EPF_THOUSANDTHS
scoreboard players operation #epf weapons.calc *= #t weapons.calc
scoreboard players operation #reduction weapons.calc += #epf weapons.calc
scoreboard players set #wheel weapons.calc 0
for element_index, hit_element in enumerate(HIT_ELEMENTS):
    ELEMENT_NUMBER = element_index + 1
    execute if score @s weapons.hit_element matches (ELEMENT_NUMBER):
        scoreboard players operation #t weapons.calc = @s f"weapons.id.{hit_element}Defence"
        scoreboard players operation #t weapons.calc *= #ten weapons.calc
        scoreboard players operation #reduction weapons.calc += #t weapons.calc
        if hit_element in BASE_ELEMENTS:
            scoreboard players operation #wheel weapons.calc = @s f"weapons.wheel.{hit_element}"
execute if score #reduction weapons.calc matches ..-1 run scoreboard players set #reduction weapons.calc 0
execute if score #reduction weapons.calc matches (REDUCTION_CAP + 1).. run scoreboard players set #reduction weapons.calc REDUCTION_CAP

scoreboard players set #t weapons.calc 1000
scoreboard players operation #t weapons.calc -= #reduction weapons.calc
scoreboard players operation #damage weapons.calc *= #t weapons.calc
scoreboard players operation #damage weapons.calc /= #thousand weapons.calc
scoreboard players add #wheel weapons.calc 1000
scoreboard players operation #damage weapons.calc *= #wheel weapons.calc
scoreboard players operation #damage weapons.calc /= #thousand weapons.calc
scoreboard players set #t weapons.calc DARKNESS_TAKEN
scoreboard players operation #t weapons.calc *= @s weapons.pieces.darkness
scoreboard players add #t weapons.calc 1000
scoreboard players operation #damage weapons.calc *= #t weapons.calc
scoreboard players operation #damage weapons.calc /= #thousand weapons.calc
execute if score @s weapons.guarding matches 1.. run function weapons:move/gladius/block
# what the abilities of the player do to the hit: a parry, a block, less damage (weapons:ability/hurt)
function weapons:ability/hurt
scoreboard players operation @s weapons.hp -= #damage weapons.calc
