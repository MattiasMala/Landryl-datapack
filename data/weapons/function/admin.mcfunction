execute unless function weapons:instance/from_hand run return run tellraw @s {text: "Hold a weapon or armour piece of this pack.", color: "red"}
tag @s add weapons.admin
function weapons:instance/prepare with storage weapons:tmp instance
tellraw @s ""
tellraw @s [{text: "\u2501\u2501 ", color: "dark_gray"}, {nbt: "model.name", storage: "weapons:tmp", interpret: true, color: "gold", bold: true}, {text: " \u2501\u2501  ", color: "dark_gray"}, {text: "[close]", color: "gray", click_event: {action: "run_command", command: "/function weapons:admin/close"}, hover_event: {action: "show_text", value: "Stop printing the panel after each change"}}]
execute if data storage weapons:tmp model{fixed: 0b} run tellraw @s [{text: "Tier ", color: "gold"}, {nbt: "model.tier", storage: "weapons:tmp", interpret: true, color: "white"}, "  ", {text: "[Cinis]", color: "#AAAAAA", click_event: {action: "run_command", command: '/function weapons:tier/set {tier:"cinis"}'}, hover_event: {action: "show_text", value: "Make it Cinis (3 substat slots)"}}, " ", {text: "[Viridis]", color: "#55FF55", click_event: {action: "run_command", command: '/function weapons:tier/set {tier:"viridis"}'}, hover_event: {action: "show_text", value: "Make it Viridis (4 substat slots)"}}, " ", {text: "[Aether]", color: "#55FFFF", click_event: {action: "run_command", command: '/function weapons:tier/set {tier:"aether"}'}, hover_event: {action: "show_text", value: "Make it Aether (5 substat slots)"}}, " ", {text: "[Arcanum]", color: "#AA00AA", click_event: {action: "run_command", command: '/function weapons:tier/set {tier:"arcanum"}'}, hover_event: {action: "show_text", value: "Make it Arcanum (6 substat slots)"}}, " ", {text: "[Solis]", color: "#FFFF55", click_event: {action: "run_command", command: '/function weapons:tier/set {tier:"solis"}'}, hover_event: {action: "show_text", value: "Make it Solis (7 substat slots)"}}, " "]
execute if data storage weapons:tmp model{fixed: 1b} run tellraw @s [{text: "Tier ", color: "gold"}, {text: "Apex (fixed)", color: "gray"}]
execute if data storage weapons:tmp model{kind: "weapon"} run function weapons:admin/weapon
execute if data storage weapons:tmp model{kind: "armour"} run function weapons:admin/armour
tellraw @s {text: "Enchantments", color: "gold"}
data modify storage weapons:tmp panel set value {slot: 1, kind: "enchantment"}
execute unless data storage weapons:tmp instance.enchantments[0].id run function weapons:admin/line/empty with storage weapons:tmp panel
execute if data storage weapons:tmp instance.enchantments[0].id run function weapons:admin/nested_execute_0
data modify storage weapons:tmp panel set value {slot: 2, kind: "enchantment"}
execute unless data storage weapons:tmp instance.enchantments[1].id run function weapons:admin/line/empty with storage weapons:tmp panel
execute if data storage weapons:tmp instance.enchantments[1].id run function weapons:admin/nested_execute_1
data modify storage weapons:tmp panel set value {slot: 3, kind: "enchantment"}
execute unless data storage weapons:tmp instance.enchantments[2].id run function weapons:admin/line/empty with storage weapons:tmp panel
execute if data storage weapons:tmp instance.enchantments[2].id run function weapons:admin/nested_execute_2
data modify storage weapons:tmp panel set value {slot: 4, kind: "enchantment"}
execute unless data storage weapons:tmp instance.enchantments[3].id run function weapons:admin/line/empty with storage weapons:tmp panel
execute if data storage weapons:tmp instance.enchantments[3].id run function weapons:admin/nested_execute_3
data modify storage weapons:tmp panel set value {slot: 5, kind: "enchantment"}
execute unless data storage weapons:tmp instance.enchantments[4].id run function weapons:admin/line/empty with storage weapons:tmp panel
execute if data storage weapons:tmp instance.enchantments[4].id run function weapons:admin/nested_execute_4
execute unless data storage weapons:tmp model{fixed: 1b} run tellraw @s {text: "Substats", color: "gold"}
execute if data storage weapons:tmp model{fixed: 1b} run tellraw @s [{text: "Substats ", color: "gold"}, {text: "(Apex: fixed)", color: "gray"}]
execute if data storage weapons:tmp instance.stats[0] run function weapons:admin/nested_execute_6
execute if data storage weapons:tmp instance.stats[1] run function weapons:admin/nested_execute_8
execute if data storage weapons:tmp instance.stats[2] run function weapons:admin/nested_execute_10
execute if data storage weapons:tmp instance.stats[3] run function weapons:admin/nested_execute_12
execute if data storage weapons:tmp instance.stats[4] run function weapons:admin/nested_execute_14
execute if data storage weapons:tmp instance.stats[5] run function weapons:admin/nested_execute_16
execute if data storage weapons:tmp instance.stats[6] run function weapons:admin/nested_execute_18
execute if data storage weapons:tmp instance.stats[7] run function weapons:admin/nested_execute_20
execute if data storage weapons:tmp instance.stats[8] run function weapons:admin/nested_execute_22
execute if data storage weapons:tmp instance.stats[9] run function weapons:admin/nested_execute_24
execute if data storage weapons:tmp instance.stats[10] run function weapons:admin/nested_execute_26
execute if data storage weapons:tmp instance.stats[11] run function weapons:admin/nested_execute_28
