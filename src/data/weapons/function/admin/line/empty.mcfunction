# Macro {slot, kind}: panel line of an empty slot, [add] opens the picker of that kind.
$tellraw @s [{text: " $(slot) ", color: "dark_gray"}, {text: "empty  ", color: "gray", italic: true}, {text: "[add]", color: "aqua", click_event: {action: "run_command", command: "/function weapons:admin/pick/$(kind)/$(slot)"}, hover_event: {action: "show_text", value: "Choose what goes into slot $(slot)"}}]
