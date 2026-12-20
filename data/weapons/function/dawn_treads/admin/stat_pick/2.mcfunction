tellraw @s {text: "Substat for slot 2 (rolled in its range, then [set] for an exact value):", color: "gold"}
execute if data storage weapons:tmp instance.element.light run tellraw @s [{text: " "}, {text: "[Light Damage]", color: "aqua", click_event: {action: "run_command", command: '/function weapons:stat/set {slot:2,stat:"light_damage"}'}}, {text: " 40..40%", color: "dark_gray"}]
tellraw @s [{text: " "}, {text: "[Light Defence]", color: "aqua", click_event: {action: "run_command", command: '/function weapons:stat/set {slot:2,stat:"light_defence"}'}}, {text: " 20..20%", color: "dark_gray"}]
tellraw @s [{text: " "}, {text: "[Healing Efficiency]", color: "aqua", click_event: {action: "run_command", command: '/function weapons:stat/set {slot:2,stat:"healing_efficiency"}'}}, {text: " 20..20%", color: "dark_gray"}]
tellraw @s [{text: "[back to the panel]", color: "gray", click_event: {action: "run_command", command: "/function weapons:admin"}}]
