# Player state from the held weapon and the worn armour (weapons:tmp self, from
# weapons:player/check): resets every weapons.* scoreboard of the player state, then adds what
# each piece gives (docs/armour). Only the first Apex piece counts (weapon first, then head to
# feet). The combat system (weapons:combat/*) and the health (weapons:health/*) read these scores.
from weapons:forge import player_objectives
from landryl.weapon import ARMOUR_SLOTS

scoreboard players operation @s weapons.held_uid = #uid weapons.calc
for objective in player_objectives():
    scoreboard players set @s objective 0
scoreboard players set #apex weapons.calc 0

execute if function weapons:instance/from_hand if data storage weapons:tmp model{kind: "weapon"} run function weapons:player/wear_weapon
for armour_slot in ARMOUR_SLOTS.values():
    EQUIP = armour_slot["equip"]
    scoreboard players operation @s f"weapons.uid.{EQUIP}" = f"#uid.{EQUIP}" weapons.calc
    data remove storage weapons:tmp instance
    data modify storage weapons:tmp instance set from storage weapons:tmp f'self.equipment.{EQUIP}.components."minecraft:custom_data".weapon'
    execute if data storage weapons:tmp instance.id run function weapons:player/wear_armour

function weapons:player/passives
