tellraw @s {text: "Substat for slot 2 (rolled in its range, then [set] for an exact value):", color: "gold"}
tellraw @s [{text: " "}, {text: "[Thunder Damage]", color: "aqua", click_event: {action: "run_command", command: '/function weapons:stat/set {slot:2,stat:"thunder_damage"}'}}, {text: " 5..30%", color: "dark_gray"}]
tellraw @s [{text: " "}, {text: "[Critical Rate]", color: "aqua", click_event: {action: "run_command", command: '/function weapons:stat/set {slot:2,stat:"critical_rate"}'}}, {text: " 2..5%", color: "dark_gray"}]
tellraw @s [{text: " "}, {text: "[Critical Damage Bonus]", color: "aqua", click_event: {action: "run_command", command: '/function weapons:stat/set {slot:2,stat:"critical_damage_bonus"}'}}, {text: " 5..15%", color: "dark_gray"}]
tellraw @s [{text: "[back to the panel]", color: "gray", click_event: {action: "run_command", command: "/function weapons:admin"}}]
