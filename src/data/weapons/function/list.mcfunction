# Clickable weapon list, with the test buttons of the training dummy, of the skill trees and of the abilities: /function weapons:list
from weapons:forge import load_weapons
from landryl.tree import MASTERY_MAX_LEVEL, TRIGGER

tellraw @s {text: "Weapons and armour (click to get one):", color: "gold"}
for weapon_id, entry in load_weapons().items():
    ENTRY = {"text": f" • {entry['name']}", "color": entry["color"], "click_event": {"action": "run_command", "command": f"/function weapons:give/{weapon_id}"}, "hover_event": {"action": "show_text", "value": f"weapons:give/{weapon_id}"}}
    tellraw @s ENTRY
tellraw @s [{text: " • Training Dummy", color: "gray", click_event: {action: "run_command", command: "/function weapons:dummy/give"}, hover_event: {action: "show_text", value: "weapons:dummy/give"}}, "  ", {text: "[reset]", color: "yellow", click_event: {action: "run_command", command: "/function weapons:dummy/reset"}, hover_event: {action: "show_text", value: "weapons:dummy/reset: nearest dummy back to zero"}}, " ", {text: "[remove]", color: "red", click_event: {action: "run_command", command: "/function weapons:dummy/remove"}, hover_event: {action: "show_text", value: "weapons:dummy/remove: removes the nearest dummy"}}]
ELEMENT_BUTTONS = [{"text": "   Element: ", "color": "gray"}]
for element_name, element_color in [("earth", "dark_green"), ("thunder", "yellow"), ("water", "aqua"), ("fire", "red"), ("air", "white"), ("none", "gray")]:
    ELEMENT_BUTTONS.append({"text": f"[{element_name.capitalize()}]", "color": element_color, "click_event": {"action": "run_command", "command": f'/function weapons:dummy/element {{element:"{element_name}"}}'}, "hover_event": {"action": "show_text", "value": "Nearest dummy: enemy of this element (element wheel)"}})
    ELEMENT_BUTTONS.append(" ")
tellraw @s ELEMENT_BUTTONS
tellraw @s [{text: " • Skill trees", color: "gray"}, "  ", {text: "[open]", color: "yellow", click_event: {action: "run_command", command: f"/trigger {TRIGGER}"}, hover_event: {action: "show_text", value: f"/trigger {TRIGGER}; also the Skill Trees button of the pause menu"}}]
tellraw @s [{text: " • Abilities", color: "gray"}, "  ", {text: "[test panel]", color: "yellow", click_event: {action: "run_command", command: "/function weapons:ability/list"}, hover_event: {action: "show_text", value: "weapons:ability/list: the abilities of the weapon in your hand, each cast by a click, also without its node. No key casts them yet"}}]
MASTERY_BUTTONS = [{"text": "   Mastery of every weapon: ", "color": "gray"}]
for mastery_level in [0, 5, 25, 50, MASTERY_MAX_LEVEL]:
    MASTERY_BUTTONS.append({"text": f"[{mastery_level}]", "color": "aqua", "click_event": {"action": "run_command", "command": f'/function weapons:mastery/set {{category:"all",level:{mastery_level}}}'}, "hover_event": {"action": "show_text", "value": "weapons:mastery/set: one skill point per level, for each skill tree"}})
    MASTERY_BUTTONS.append(" ")
tellraw @s MASTERY_BUTTONS
