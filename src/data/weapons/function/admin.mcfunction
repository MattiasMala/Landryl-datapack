# /function weapons:admin: chat panel to edit the held weapon or armour piece (attack speed
# and base damage or element and skill points, tier, enchantments, substats). Every button runs the normal command
# (weapons:speed/*, damage/*, tier/set, element/*, skill/secondary, enchantment/set, stat/set, stat/value);
# after each change the panel is printed again, until [close] (tag weapons.admin, see
# weapons:instance/to_hand).
# Also defines the pickers weapons:admin/pick/<enchantment|stat>/<slot>,
# weapons:admin/pick/speed, weapons:admin/pick/element/<element> and .../new_element.
from weapons:forge import VANILLA
from landryl.combat import SPEED_TIERS, acting_enchantments, hits_label
from landryl.identifications import DAMAGE_TYPES
from landryl.weapon import ENCHANT_SLOTS, TIERS

LAST_TIER = len(SPEED_TIERS) - 1
execute unless function weapons:instance/from_hand run return run tellraw @s {text: "Hold a weapon or armour piece of this pack.", color: "red"}
tag @s add weapons.admin
# effective substats and the info lines (weapons:tmp info.dps)
function weapons:instance/prepare with storage weapons:tmp instance

tellraw @s ""
tellraw @s [{text: "━━ ", color: "dark_gray"}, {nbt: "model.name", storage: "weapons:tmp", interpret: true, color: "gold", bold: true}, {text: " ━━  ", color: "dark_gray"}, {text: "[close]", color: "gray", click_event: {action: "run_command", command: "/function weapons:admin/close"}, hover_event: {action: "show_text", value: "Stop printing the panel after each change"}}]

# tier: the same definition at another tier (weapons:tier/set); Apex keeps its tier
TIER_BUTTONS = [{"text": "Tier ", "color": "gold"}, {"nbt": "model.tier", "storage": "weapons:tmp", "interpret": True, "color": "white"}, "  "]
for tier_name, tier_data in TIERS.items():
    if tier_data["slots"] is not None:
        TIER_BUTTONS.append({"text": f"[{tier_name.capitalize()}]", "color": tier_data["main"], "click_event": {"action": "run_command", "command": f'/function weapons:tier/set {{tier:"{tier_name}"}}'}, "hover_event": {"action": "show_text", "value": f"Make it {tier_name.capitalize()} ({tier_data['slots']} substat slots)"}})
        TIER_BUTTONS.append(" ")
execute if data storage weapons:tmp model{fixed: 0b} run tellraw @s TIER_BUTTONS
execute if data storage weapons:tmp model{fixed: 1b} run tellraw @s [{text: "Tier ", color: "gold"}, {text: "Apex (fixed)", color: "gray"}]
execute if data storage weapons:tmp model{kind: "weapon"} run function weapons:admin/weapon
execute if data storage weapons:tmp model{kind: "armour"} run function weapons:admin/armour

tellraw @s {text: "Enchantments", color: "gold"}
for slot_index in range(ENCHANT_SLOTS):
    SLOT_NUMBER = slot_index + 1
    SLOT_PATH = f"instance.enchantments[{slot_index}]"
    data modify storage weapons:tmp panel set value {slot: SLOT_NUMBER, kind: "enchantment"}
    execute unless data storage weapons:tmp f"{SLOT_PATH}.id" run function weapons:admin/line/empty with storage weapons:tmp panel
    execute if data storage weapons:tmp f"{SLOT_PATH}.id":
        data modify storage weapons:tmp panel.id set from storage weapons:tmp f"{SLOT_PATH}.id"
        execute store result score #level weapons.calc run data get storage weapons:tmp f"{SLOT_PATH}.level"
        function weapons:admin/levels
        function weapons:admin/line/enchantment with storage weapons:tmp panel

execute unless data storage weapons:tmp model{fixed: 1b} run tellraw @s {text: "Substats", color: "gold"}
execute if data storage weapons:tmp model{fixed: 1b} run tellraw @s [{text: "Substats ", color: "gold"}, {text: "(Apex: fixed)", color: "gray"}]
for slot_index in range(12):
    SLOT_NUMBER = slot_index + 1
    SLOT_PATH = f"instance.stats[{slot_index}]"
    execute if data storage weapons:tmp SLOT_PATH:
        data modify storage weapons:tmp panel set value {slot: SLOT_NUMBER, kind: "stat"}
        execute unless data storage weapons:tmp f"{SLOT_PATH}.key" run function weapons:admin/line/empty with storage weapons:tmp panel
        execute if data storage weapons:tmp f"{SLOT_PATH}.key":
            data modify storage weapons:tmp panel.key set from storage weapons:tmp f"{SLOT_PATH}.key"
            data modify storage weapons:tmp panel.roll set from storage weapons:tmp f"{SLOT_PATH}.roll"
            function weapons:admin/line/stat with storage weapons:tmp panel

# --- pickers: clickable names, four per line
def picker_rows(entries, template, slot_number, action="run_command"):
    rows = []
    for start in range(0, len(entries), 4):
        row_parts = [{"text": " "}]
        for item_id, label in entries[start:start + 4]:
            click = {"action": action, "command": template.format(slot=slot_number, item=item_id)}
            row_parts.append({"text": f"[{label}]", "color": "aqua", "click_event": click, "hover_event": {"action": "show_text", "value": item_id}})
            row_parts.append({"text": " "})
        rows.append(row_parts)
    return rows

BACK = [{"text": "[back to the panel]", "color": "gray", "click_event": {"action": "run_command", "command": "/function weapons:admin"}}]
ENCHANT_TEMPLATE = '/function weapons:enchantment/set {{slot:{slot},enchantment:"{item}",level:1}}'
# the enchantments that do something on the held item: a weapon, or each armour piece
ENCHANT_ACTING = acting_enchantments(VANILLA)

for slot_number in range(1, ENCHANT_SLOTS + 1):
    PICK_TITLE = {"text": f"Enchantment for slot {slot_number} (level 1, then [+] or [set]):", "color": "gold"}
    PICK_SLOT = slot_number
    function f"weapons:admin/pick/enchantment/{slot_number}":
        execute unless function weapons:instance/from_hand run return 0
        execute if data storage weapons:tmp model{kind: "armour", slot: "helmet"} run return run function f"weapons:admin/pick/enchantment/{PICK_SLOT}/helmet"
        execute if data storage weapons:tmp model{kind: "armour", slot: "chestplate"} run return run function f"weapons:admin/pick/enchantment/{PICK_SLOT}/chestplate"
        execute if data storage weapons:tmp model{kind: "armour", slot: "leggings"} run return run function f"weapons:admin/pick/enchantment/{PICK_SLOT}/leggings"
        execute if data storage weapons:tmp model{kind: "armour", slot: "boots"} run return run function f"weapons:admin/pick/enchantment/{PICK_SLOT}/boots"
        function f"weapons:admin/pick/enchantment/{PICK_SLOT}/weapon"
    for pick_kind, pick_names in ENCHANT_ACTING.items():
        PICK_NAMES = []
        for pick_name in pick_names:
            PICK_NAMES.append((pick_name, VANILLA.enchantment_name(pick_name)))
        ROWS = picker_rows(PICK_NAMES, ENCHANT_TEMPLATE, slot_number)
        function f"weapons:admin/pick/enchantment/{slot_number}/{pick_kind}":
            tellraw @s PICK_TITLE
            for row_parts in ROWS:
                tellraw @s row_parts
            tellraw @s BACK

SPEED_ENTRIES = []
for tier_entry in SPEED_TIERS:
    SPEED_ENTRIES.append((tier_entry[0], tier_entry[0] + " " + hits_label(len(SPEED_ENTRIES)) + "/s"))
SPEED_ROWS = picker_rows(SPEED_ENTRIES, '/function weapons:speed/set {{speed:"{item}"}}', 0)
function weapons:admin/pick/speed:
    tellraw @s {text: "Attack speed (hits per second):", color: "gold"}
    for row_parts in SPEED_ROWS:
        tellraw @s row_parts
    tellraw @s BACK

ELEMENT_ENTRIES = []
for damage_element in DAMAGE_TYPES:
    ELEMENT_ENTRIES.append((damage_element, damage_element.capitalize()))
for damage_element in DAMAGE_TYPES:
    PICK_TITLE = {"text": f"Move the {damage_element} damage to:", "color": "gold"}
    OTHER_ELEMENTS = []
    for element_entry in ELEMENT_ENTRIES:
        if element_entry[0] != damage_element:
            OTHER_ELEMENTS.append(element_entry)
    ROWS = picker_rows(OTHER_ELEMENTS, '/function weapons:damage/move {{from:"{slot}",to:"{item}"}}', damage_element)
    function f"weapons:admin/pick/element/{damage_element}":
        tellraw @s PICK_TITLE
        for row_parts in ROWS:
            tellraw @s row_parts
        tellraw @s BACK
NEW_ELEMENT_ROWS = picker_rows(ELEMENT_ENTRIES, '/function weapons:damage/set {{element:"{item}",min:100,max:150}}', 0, "suggest_command")
function weapons:admin/pick/new_element:
    tellraw @s {text: "Element to add (writes the command: change min and max, then Enter):", color: "gold"}
    for row_parts in NEW_ELEMENT_ROWS:
        tellraw @s row_parts
    tellraw @s BACK

# substats depend on the weapon: weapons:<id>/admin/stat_pick/<slot> (generated by the forge)
for slot_number in range(1, 13):
    PICK_ARGS = {"slot": slot_number}
    function f"weapons:admin/pick/stat/{slot_number}":
        execute unless function weapons:instance/from_hand run return run tellraw @s {text: "Hold a weapon or armour piece of this pack.", color: "red"}
        data modify storage weapons:tmp panel set value PICK_ARGS
        data modify storage weapons:tmp panel.id set from storage weapons:tmp instance.id
        function weapons:admin/pick/stat_of with storage weapons:tmp panel

ARMOUR_ELEMENT_ROWS = picker_rows(ELEMENT_ENTRIES, '/function weapons:element/add {{element:"{item}"}}', 0)
function weapons:admin/pick/armour_element:
    tellraw @s {text: "Element to add to the armour piece:", color: "gold"}
    for row_parts in ARMOUR_ELEMENT_ROWS:
        tellraw @s row_parts
    tellraw @s BACK
