# Hits blocked by Resistance this tick (weapons.hurt, tenths of a vanilla HP), with the flags
# set by the advancements weapons:hurt/* (category and element of the hit):
#   damage × HEALTH_SCALE / 10
#   × (1 - the Defence skill points: 0.2% each)
#   × (1 - the protection enchantments: 4% a point, at most PROTECTION_CAP)
#   × (1 - the element Defence against the element of the hit, from ELEMENT_DEFENCE_LEAST to
#     ELEMENT_DEFENCE_CAP: a negative one adds damage)
#   (the three together leave 1 - REDUCTION_CAP of the hit at least)
#   × (1 + element wheel of the worn pieces) × (1 + 4% per Darkness piece)
# (landryl/combat.py damage_taken), then × 40% when the guard of a Gladius weapon is up and the
# hit comes from the front (Guard Stance, weapons:move/gladius/attack).
from landryl.combat import DARKNESS_TAKEN, ELEMENT_DEFENCE_CAP, ELEMENT_DEFENCE_LEAST, EPF_THOUSANDTHS, HEALTH_SCALE, HIT_ELEMENTS, PROTECTION_CAP, PROTECTIONS, REDUCTION_CAP
from landryl.identifications import BASE_ELEMENTS

scoreboard players operation #damage weapons.calc = @s weapons.hurt
scoreboard players set @s weapons.hurt 0
scoreboard players set #t weapons.calc HEALTH_SCALE
scoreboard players operation #damage weapons.calc *= #t weapons.calc
scoreboard players operation #damage weapons.calc /= #ten weapons.calc

# #taken: the thousandths of the hit left after each reduction in turn
scoreboard players set #taken weapons.calc 1000
# the Defence skill points (weapons:player/passives)
scoreboard players operation #reduction weapons.calc = @s weapons.reduction
execute if score #reduction weapons.calc matches ..-1 run scoreboard players set #reduction weapons.calc 0
execute if score #reduction weapons.calc matches 1001.. run scoreboard players set #reduction weapons.calc 1000
function weapons:health/hurt/less
# the protection enchantments (vanilla points)
scoreboard players set #epf weapons.calc 0
for protection_id, protection in PROTECTIONS.items():
    PER_LEVEL = protection[0]
    scoreboard players set #t weapons.calc PER_LEVEL
    scoreboard players operation #t weapons.calc *= @s f"weapons.protection.{protection_id}"
    if protection[1] is None:
        scoreboard players operation #epf weapons.calc += #t weapons.calc
    else:
        execute if score @s f"weapons.hit.{protection[1]}" matches 1.. run scoreboard players operation #epf weapons.calc += #t weapons.calc
scoreboard players set #reduction weapons.calc EPF_THOUSANDTHS
scoreboard players operation #reduction weapons.calc *= #epf weapons.calc
execute if score #reduction weapons.calc matches (PROTECTION_CAP + 1).. run scoreboard players set #reduction weapons.calc PROTECTION_CAP
function weapons:health/hurt/less
# the element Defence against the element of the hit, and the wheel of the pieces
scoreboard players set #reduction weapons.calc 0
scoreboard players set #wheel weapons.calc 0
for element_index, hit_element in enumerate(HIT_ELEMENTS):
    ELEMENT_NUMBER = element_index + 1
    execute if score @s weapons.hit_element matches (ELEMENT_NUMBER):
        scoreboard players operation #reduction weapons.calc = @s f"weapons.id.{hit_element}Defence"
        scoreboard players operation #reduction weapons.calc *= #ten weapons.calc
        if hit_element in BASE_ELEMENTS:
            scoreboard players operation #wheel weapons.calc = @s f"weapons.wheel.{hit_element}"
execute if score #reduction weapons.calc matches ..(ELEMENT_DEFENCE_LEAST - 1) run scoreboard players set #reduction weapons.calc ELEMENT_DEFENCE_LEAST
execute if score #reduction weapons.calc matches (ELEMENT_DEFENCE_CAP + 1).. run scoreboard players set #reduction weapons.calc ELEMENT_DEFENCE_CAP
function weapons:health/hurt/less
execute if score #taken weapons.calc matches ..(1000 - REDUCTION_CAP - 1) run scoreboard players set #taken weapons.calc (1000 - REDUCTION_CAP)

scoreboard players operation #damage weapons.calc *= #taken weapons.calc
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

# #taken × (1 - #reduction), both in thousandths
function weapons:health/hurt/less:
    scoreboard players set #t weapons.calc 1000
    scoreboard players operation #t weapons.calc -= #reduction weapons.calc
    scoreboard players operation #taken weapons.calc *= #t weapons.calc
    scoreboard players operation #taken weapons.calc /= #thousand weapons.calc
