# Armour part of the admin panel (weapons:admin): Health, archetype, element (weapons:element/*),
# skill points (the secondary can be changed any time: weapons:skill/secondary).
from landryl.identifications import DAMAGE_TYPES, SKILLS

tellraw @s [{text: "Health ", color: "gold"}, {nbt: "model.health", storage: "weapons:tmp", color: "white"}, {text: "   Archetype ", color: "gold"}, {nbt: "model.archetype", storage: "weapons:tmp", interpret: true, color: "white"}]
# element: one line per element with [x], and [add element]
tellraw @s [{text: "Element  ", color: "gold"}, {text: "[add element]", color: "aqua", click_event: {action: "run_command", command: "/function weapons:admin/pick/armour_element"}}]
for element_name in DAMAGE_TYPES:
    ELEMENT_LINE = [{"text": f" {element_name.capitalize()} ", "color": "white"}, {"text": "[x]", "color": "dark_red", "click_event": {"action": "run_command", "command": f'/function weapons:element/remove {{element:"{element_name}"}}'}, "hover_event": {"action": "show_text", "value": f"Remove {element_name}"}}]
    execute if data storage weapons:tmp f"instance.element.{element_name}" run tellraw @s ELEMENT_LINE
execute if data storage weapons:tmp model{fixed: 1b} run tellraw @s [{text: "Skill points ", color: "gold"}, {text: "(Apex: fixed) ", color: "gray"}, {nbt: "model.skills.fixed", storage: "weapons:tmp", color: "white"}]
SECONDARY_BUTTONS = [{"text": " Secondary: ", "color": "gray"}]
for skill_name in SKILLS:
    SECONDARY_BUTTONS.append({"text": f"[{skill_name.capitalize()}]", "color": "aqua", "click_event": {"action": "run_command", "command": f'/function weapons:skill/secondary {{stat:"{skill_name}"}}'}, "hover_event": {"action": "show_text", "value": "Secondary skill point stat (not the primary, not the tertiary)"}})
    SECONDARY_BUTTONS.append(" ")
execute if data storage weapons:tmp model{fixed: 0b}:
    tellraw @s [{text: "Skill points", color: "gold"}, {text: "  primary ", color: "gray"}, {nbt: "model.skills.primary", storage: "weapons:tmp", interpret: true, color: "white"}, " ", {nbt: "model.skills.primary_points", storage: "weapons:tmp", color: "green"}, {text: "  secondary ", color: "gray"}, {nbt: "instance.skills.secondary", storage: "weapons:tmp", interpret: true, color: "white"}, {text: "  tertiary ", color: "gray"}, {nbt: "instance.skills.tertiary", storage: "weapons:tmp", interpret: true, color: "white"}, " ", {nbt: "instance.skills.tertiary_points", storage: "weapons:tmp", color: "green"}]
    tellraw @s SECONDARY_BUTTONS
