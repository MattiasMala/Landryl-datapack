# The held weapon (weapons:tmp instance and model, from weapons:instance/from_hand): its
# substats, base damage, attack speed, enchantment levels, and its damage types
# as one piece (weapons:player/piece); then what the passives bought in the skill tree of its
# category add to the sub effects (weapons:tree/<category>/bonuses). A copy made before the
# static components of the weapon changed gets them again (weapons:player/style).
from weapons:forge import VANILLA
from weapons:tree import load_trees
from landryl.combat import ATTACKS
from landryl.identifications import DAMAGE_TYPES
from landryl.weapon import ENCHANT_SLOTS

TREE_CATEGORIES = load_trees()

function weapons:player/style with storage weapons:tmp instance
execute unless function weapons:player/apex run return 0
function weapons:instance/compute with storage weapons:tmp instance
function weapons:instance/identifications with storage weapons:tmp instance

# base damage and attack speed of this copy (the admin panel can change them)
for element in DAMAGE_TYPES:
    execute store result score @s f"weapons.damage.{element}.min" run data get storage weapons:tmp f"instance.damage.{element}.min"
    execute store result score @s f"weapons.damage.{element}.max" run data get storage weapons:tmp f"instance.damage.{element}.max"
execute store result score @s weapons.speed_tier run data get storage weapons:tmp instance.speed_tier
for category_name, attack_kind in ATTACKS.items():
    CATEGORY_FILTER = f'model{{category:"{category_name}"}}'
    execute if data storage weapons:tmp CATEGORY_FILTER run scoreboard players set @s weapons.attack attack_kind
    if category_name in TREE_CATEGORIES:
        execute if data storage weapons:tmp CATEGORY_FILTER run function f"weapons:tree/{category_name}/bonuses"

# enchantment levels: weapons.enchantment.<id>
for index in range(ENCHANT_SLOTS):
    data remove storage weapons:tmp current
    data modify storage weapons:tmp current set from storage weapons:tmp f"instance.enchantments[{index}]"
    for enchantment in VANILLA.enchantments:
        ENCHANT_FILTER = f'current{{id:"{enchantment}"}}'
        execute if data storage weapons:tmp ENCHANT_FILTER store result score @s f"weapons.enchantment.{enchantment}" run data get storage weapons:tmp current.level

data modify storage weapons:tmp piece set from storage weapons:tmp instance.damage
function weapons:player/piece
