tellraw @s {text: "Substat for slot 3 (rolled in its range, then [set] for an exact value):", color: "gold"}
tellraw @s [{text: " "}, {text: "[Light Damage]", color: "aqua", click_event: {action: "run_command", command: '/function weapons:stat/set {slot:3,stat:"light_damage"}'}}, {text: " 10..45%", color: "dark_gray"}]
tellraw @s [{text: " "}, {text: "[Light Damage]", color: "aqua", click_event: {action: "run_command", command: '/function weapons:stat/set {slot:3,stat:"light_damage_raw"}'}}, {text: " 27..40", color: "dark_gray"}]
tellraw @s [{text: "[back to the panel]", color: "gray", click_event: {action: "run_command", command: "/function weapons:admin"}}]
