tellraw @s {text: "Substat for slot 7 (rolled in its range, then [set] for an exact value):", color: "gold"}
tellraw @s [{text: " "}, {text: "[Darkness Damage]", color: "aqua", click_event: {action: "run_command", command: '/function weapons:stat/set {slot:7,stat:"darkness_damage"}'}}, {text: " 10..45%", color: "dark_gray"}]
tellraw @s [{text: " "}, {text: "[Darkness Damage]", color: "aqua", click_event: {action: "run_command", command: '/function weapons:stat/set {slot:7,stat:"darkness_damage_raw"}'}}, {text: " 27..40", color: "dark_gray"}]
tellraw @s [{text: " "}, {text: "[Critical Damage Bonus]", color: "aqua", click_event: {action: "run_command", command: '/function weapons:stat/set {slot:7,stat:"critical_damage_bonus"}'}}, {text: " 5..15%", color: "dark_gray"}]
tellraw @s [{text: " "}, {text: "[Spell Cooldown]", color: "aqua", click_event: {action: "run_command", command: '/function weapons:stat/set {slot:7,stat:"spell_cooldown"}'}}, {text: " -10..-3%", color: "dark_gray"}]
tellraw @s [{text: "[back to the panel]", color: "gray", click_event: {action: "run_command", command: "/function weapons:admin"}}]
