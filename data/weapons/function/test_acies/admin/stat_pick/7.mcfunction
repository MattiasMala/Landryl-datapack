tellraw @s {text: "Substat for slot 7 (rolled in its range, then [set] for an exact value):", color: "gold"}
tellraw @s [{text: " "}, {text: "[Air Damage]", color: "aqua", click_event: {action: "run_command", command: '/function weapons:stat/set {slot:7,stat:"air_damage"}'}}, {text: " 5..30%", color: "dark_gray"}]
tellraw @s [{text: " "}, {text: "[Air Damage]", color: "aqua", click_event: {action: "run_command", command: '/function weapons:stat/set {slot:7,stat:"air_damage_raw"}'}}, {text: " 27..40", color: "dark_gray"}]
tellraw @s [{text: " "}, {text: "[Critical Rate]", color: "aqua", click_event: {action: "run_command", command: '/function weapons:stat/set {slot:7,stat:"critical_rate"}'}}, {text: " 2..5%", color: "dark_gray"}]
tellraw @s [{text: "[back to the panel]", color: "gray", click_event: {action: "run_command", command: "/function weapons:admin"}}]
