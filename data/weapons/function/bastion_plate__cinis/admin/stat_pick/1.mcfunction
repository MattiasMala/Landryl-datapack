tellraw @s {text: "Substat for slot 1 (rolled in its range, then [set] for an exact value):", color: "gold"}
tellraw @s [{text: " "}, {text: "[Earth Defence]", color: "aqua", click_event: {action: "run_command", command: '/function weapons:stat/set {slot:1,stat:"earth_defence"}'}}, {text: " 5..20%", color: "dark_gray"}]
tellraw @s [{text: " "}, {text: "[Thunder Defence]", color: "aqua", click_event: {action: "run_command", command: '/function weapons:stat/set {slot:1,stat:"thunder_defence"}'}}, {text: " 5..20%", color: "dark_gray"}]
tellraw @s [{text: " "}, {text: "[Water Damage]", color: "aqua", click_event: {action: "run_command", command: '/function weapons:stat/set {slot:1,stat:"water_damage"}'}}, {text: " 5..30%", color: "dark_gray"}]
tellraw @s [{text: " "}, {text: "[Earth Damage]", color: "aqua", click_event: {action: "run_command", command: '/function weapons:stat/set {slot:1,stat:"earth_damage_raw"}'}}, {text: " 27..40", color: "dark_gray"}]
tellraw @s [{text: " "}, {text: "[Health Regen]", color: "aqua", click_event: {action: "run_command", command: '/function weapons:stat/set {slot:1,stat:"health_regen"}'}}, {text: " 5..20%", color: "dark_gray"}]
tellraw @s [{text: " "}, {text: "[Health]", color: "aqua", click_event: {action: "run_command", command: '/function weapons:stat/set {slot:1,stat:"health"}'}}, {text: " 150..350", color: "dark_gray"}]
tellraw @s [{text: "[back to the panel]", color: "gray", click_event: {action: "run_command", command: "/function weapons:admin"}}]
