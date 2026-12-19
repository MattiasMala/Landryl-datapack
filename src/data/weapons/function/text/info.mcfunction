# Part of weapons:<id>/texts (after compute): the info lines of the copy in weapons:tmp
# instance: text.elements (pill under the name: the elements of the base damage),
# text.speed, text.damage (base damage) and the number of text.dps (also in weapons:tmp info.dps).
# DPS = expected damage of one hit, with substats, enchantments and critical hits
# (weapons:combat/damage, mode 1) × hits per second of tier + Attack Speed, rounded down.
from landryl.combat import SPEED_TIERS
from landryl.identifications import DAMAGE_TYPES
from landryl.weapon import C_GRAY, F_TEXT

LAST_TIER = len(SPEED_TIERS) - 1

execute store result storage weapons:tmp info_args.tier int 1 run data get storage weapons:tmp instance.speed_tier
function weapons:text/speed with storage weapons:tmp info_args

data modify storage weapons:tmp text.damage set value {text: "", extra: []}
VALUE_TEMPLATE = {"text": "", "color": C_GRAY, "font": F_TEXT}
for damage_element in DAMAGE_TYPES:
    DAMAGE_PATH = f"instance.damage.{damage_element}"
    execute if data storage weapons:tmp DAMAGE_PATH:
        execute if data storage weapons:tmp text.damage.extra[0] run data modify storage weapons:tmp text.damage.extra append from storage weapons:db damage_gap
        data modify storage weapons:tmp text.damage.extra append from storage weapons:db f"damage_parts.{damage_element}"
        function weapons:text/range with storage weapons:tmp DAMAGE_PATH
        data modify storage weapons:tmp text.damage.extra append value VALUE_TEMPLATE
        data modify storage weapons:tmp text.damage.extra[-1].text set from storage weapons:tmp string

# element pill: bit i of #mask = the copy deals DAMAGE_TYPES[i] damage
scoreboard players set #mask weapons.calc 0
for pill_index, pill_element in enumerate(DAMAGE_TYPES):
    BIT = 2 ** pill_index
    execute if data storage weapons:tmp f"instance.damage.{pill_element}" run scoreboard players add #mask weapons.calc BIT
execute store result storage weapons:tmp info_args.mask int 1 run scoreboard players get #mask weapons.calc
function weapons:text/pill with storage weapons:tmp info_args

function weapons:combat/inputs/item
scoreboard players set #mode weapons.calc 1
function weapons:combat/damage
scoreboard players operation #tier weapons.calc = #in.rawAttackSpeed weapons.calc
execute store result score #t weapons.calc run data get storage weapons:tmp instance.speed_tier
scoreboard players operation #tier weapons.calc += #t weapons.calc
execute if score #tier weapons.calc matches ..-1 run scoreboard players set #tier weapons.calc 0
execute if score #tier weapons.calc matches (LAST_TIER).. run scoreboard players set #tier weapons.calc LAST_TIER
execute store result storage weapons:tmp info_args.tier int 1 run scoreboard players get #tier weapons.calc
function weapons:text/ticks with storage weapons:tmp info_args
# #total is twice the expected hit: × 20 / ticks / 2 = × 10 / ticks
scoreboard players operation #total weapons.calc *= #ten weapons.calc
scoreboard players operation #total weapons.calc /= #ticks weapons.calc
execute store result storage weapons:tmp info.dps int 1 run scoreboard players get #total weapons.calc
data modify storage weapons:tmp args set value {sign: "", unit: ""}
data modify storage weapons:tmp args.value set from storage weapons:tmp info.dps
function weapons:text/number with storage weapons:tmp args
data modify storage weapons:tmp text.dps.extra[0].text set from storage weapons:tmp string
