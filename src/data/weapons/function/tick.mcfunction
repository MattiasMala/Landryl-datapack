# Every tick, for every player:
# 1. writes into custom_data.weapon.slot the slot each weapon is in (only when it changed);
# 2. the keys of the abilities (weapons:ability/key: a weapon dropped with Q or swapped into
#    the off hand with F goes back where it was and casts) and the clicks of the loadout (G);
# 3. when the held weapon or the worn armour changed, recomputes the player's weapons.*
#    scoreboards, then updates the virtual health (weapons:health/player);
# 4. the HUD (module weapons:hud): the line of the held weapon's category, or the line of no
#    weapon with anything else in the hand.
from beet import ItemModifier

append function_tag minecraft:tick {"values": [__name__]}

WEAPON_SLOTS = []
for number in range(9):
    WEAPON_SLOTS.append(f"hotbar.{number}")
for number in range(27):
    WEAPON_SLOTS.append(f"inventory.{number}")
for armour_slot in ["head", "chest", "legs", "feet"]:
    WEAPON_SLOTS.append(f"armor.{armour_slot}")

as @a at @s:
    for slot_name in WEAPON_SLOTS:
        slot_id = slot_name.replace(".", "_")
        ctx.data[f"weapons:slot/{slot_id}"] = ItemModifier({"function": "minecraft:set_custom_data", "tag": f'{{weapon:{{slot:"{slot_name}"}}}}'})
        SLOT_FILTER = {"weapon": {"slot": slot_name}}
        execute if items entity @s slot_name *[minecraft:custom_data~{weapon: {}}] unless items entity @s slot_name *[minecraft:custom_data~SLOT_FILTER] run item modify entity @s slot_name f"weapons:slot/{slot_id}"
    function weapons:ability/key
    scoreboard players enable @s weapons.loadout
    execute if score @s weapons.loadout matches 1.. run function weapons:loadout/trigger
    function weapons:player/check
    function weapons:health/player
    function weapons:hud/player
