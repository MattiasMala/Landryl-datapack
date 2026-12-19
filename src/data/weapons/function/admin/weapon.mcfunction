# Weapon part of the admin panel (weapons:admin): DPS, attack speed, base damage.
from landryl.combat import SPEED_TIERS
from landryl.identifications import DAMAGE_TYPES

LAST_TIER = len(SPEED_TIERS) - 1
# DPS (computed from speed and base damage), attack speed, base damage
tellraw @s [{text: "DPS ", color: "gold"}, {nbt: "info.dps", storage: "weapons:tmp", color: "white"}, {text: "  (average base damage × hits per second)", color: "dark_gray"}]
data modify storage weapons:tmp panel set value {}
execute store result score #tier weapons.calc run data get storage weapons:tmp instance.speed_tier
execute store result storage weapons:tmp panel.tier int 1 run scoreboard players get #tier weapons.calc
scoreboard players operation #slower weapons.calc = #tier weapons.calc
scoreboard players remove #slower weapons.calc 1
execute if score #slower weapons.calc matches ..-1 run scoreboard players set #slower weapons.calc 0
execute store result storage weapons:tmp panel.slower int 1 run scoreboard players get #slower weapons.calc
scoreboard players operation #faster weapons.calc = #tier weapons.calc
scoreboard players add #faster weapons.calc 1
execute if score #faster weapons.calc matches (LAST_TIER + 1).. run scoreboard players set #faster weapons.calc LAST_TIER
execute store result storage weapons:tmp panel.faster int 1 run scoreboard players get #faster weapons.calc
function weapons:admin/line/speed with storage weapons:tmp panel
tellraw @s [{text: "Base damage per hit  ", color: "gold"}, {text: "[add element]", color: "aqua", click_event: {action: "run_command", command: "/function weapons:admin/pick/new_element"}}]
for damage_element in DAMAGE_TYPES:
    DAMAGE_PATH = f"instance.damage.{damage_element}"
    DAMAGE_ROW = {"element": damage_element, "name": damage_element.capitalize()}
    execute if data storage weapons:tmp DAMAGE_PATH:
        data modify storage weapons:tmp panel set value DAMAGE_ROW
        data modify storage weapons:tmp panel.min set from storage weapons:tmp f"{DAMAGE_PATH}.min"
        data modify storage weapons:tmp panel.max set from storage weapons:tmp f"{DAMAGE_PATH}.max"
        function weapons:admin/line/damage with storage weapons:tmp panel
