tellraw @s {text: "Substat for slot 3 (rolled in its range, then [set] for an exact value):", color: "gold"}
tellraw @s [{text: " "}, {text: "[Fire Damage]", color: "aqua", click_event: {action: "run_command", command: '/function weapons:stat/set {slot:3,stat:"fire_damage"}'}}, {text: " 5..30%", color: "dark_gray"}]
tellraw @s [{text: " "}, {text: "[Fire Damage]", color: "aqua", click_event: {action: "run_command", command: '/function weapons:stat/set {slot:3,stat:"fire_damage_raw"}'}}, {text: " 27..40", color: "dark_gray"}]
tellraw @s [{text: " "}, {text: "[Fire Defence]", color: "aqua", click_event: {action: "run_command", command: '/function weapons:stat/set {slot:3,stat:"fire_defence"}'}}, {text: " 5..20%", color: "dark_gray"}]
tellraw @s [{text: " "}, {text: "[Water Defence]", color: "aqua", click_event: {action: "run_command", command: '/function weapons:stat/set {slot:3,stat:"water_defence"}'}}, {text: " 5..20%", color: "dark_gray"}]
tellraw @s [{text: " "}, {text: "[Critical Rate]", color: "aqua", click_event: {action: "run_command", command: '/function weapons:stat/set {slot:3,stat:"critical_rate"}'}}, {text: " 2..5%", color: "dark_gray"}]
tellraw @s [{text: " "}, {text: "[Healing Efficiency]", color: "aqua", click_event: {action: "run_command", command: '/function weapons:stat/set {slot:3,stat:"healing_efficiency"}'}}, {text: " 5..20%", color: "dark_gray"}]
tellraw @s [{text: "[back to the panel]", color: "gray", click_event: {action: "run_command", command: "/function weapons:admin"}}]
