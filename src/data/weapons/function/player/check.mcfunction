# Every tick, as a player: one snapshot of the player (weapons:tmp self, also read by
# weapons:health/player); when the held item or a worn armour piece changed (different uid)
# the player state is recomputed. A change of the held item also ends whatever move the
# weapon held before was doing (weapons:move/cancel), and a weapon of another category than the
# last one starts its abilities anew (weapons:loadout/weapon).
# A copy numbered by the first counter (uid up to UID_BASE, or none) may share its number with
# other copies, and a change from one to the other would go unseen: it takes a new number
# the first time it is held or worn (weapons:instance/renumber/<slot>).
from landryl.weapon import ARMOUR_SLOTS, UID_BASE

FIRST_UID = UID_BASE + 1
# slot of the snapshot → item slot, score of its uid
CHECKED = {"SelectedItem": ("weapon.mainhand", "#uid")}
for armour_slot in ARMOUR_SLOTS.values():
    EQUIP = armour_slot["equip"]
    CHECKED[f"equipment.{EQUIP}"] = (f"armor.{EQUIP}", f"#uid.{EQUIP}")

data modify storage weapons:tmp self set from entity @s
scoreboard players set #changed weapons.calc 0
for snapshot_path, checked_entry in CHECKED.items():
    ITEM_SLOT = checked_entry[0]
    UID_SCORE = checked_entry[1]
    COPY = f'self.{snapshot_path}.components."minecraft:custom_data".weapon'
    execute store result score UID_SCORE weapons.calc run data get storage weapons:tmp f"{COPY}.uid"
    execute if data storage weapons:tmp COPY unless score UID_SCORE weapons.calc matches (FIRST_UID).. run function f"weapons:instance/renumber/{ITEM_SLOT}"

    function f"weapons:instance/renumber/{ITEM_SLOT}":
        function weapons:instance/next_uid
        scoreboard players operation UID_SCORE weapons.calc = #last_uid weapons.calc
        execute store result storage weapons:tmp uid int 1 run scoreboard players get #last_uid weapons.calc
        item modify entity @s ITEM_SLOT weapons:instance/uid

execute unless score @s weapons.held_uid = #uid weapons.calc run scoreboard players set #changed weapons.calc 1
execute unless score @s weapons.held_uid = #uid weapons.calc run function weapons:move/cancel
for armour_slot in ARMOUR_SLOTS.values():
    EQUIP = armour_slot["equip"]
    execute unless score @s f"weapons.uid.{EQUIP}" = f"#uid.{EQUIP}" weapons.calc run scoreboard players set #changed weapons.calc 1
execute if score #changed weapons.calc matches 1 run function weapons:player/recompute
execute if score #changed weapons.calc matches 1 run function weapons:loadout/weapon
