tellraw @s [{text: "DPS ", color: "gold"}, {nbt: "info.dps", storage: "weapons:tmp", color: "white"}, {text: "  (average base damage \u00d7 hits per second)", color: "dark_gray"}]
data modify storage weapons:tmp panel set value {}
execute store result score #tier weapons.calc run data get storage weapons:tmp instance.speed_tier
execute store result storage weapons:tmp panel.tier int 1 run scoreboard players get #tier weapons.calc
scoreboard players operation #slower weapons.calc = #tier weapons.calc
scoreboard players remove #slower weapons.calc 1
execute if score #slower weapons.calc matches ..-1 run scoreboard players set #slower weapons.calc 0
execute store result storage weapons:tmp panel.slower int 1 run scoreboard players get #slower weapons.calc
scoreboard players operation #faster weapons.calc = #tier weapons.calc
scoreboard players add #faster weapons.calc 1
execute if score #faster weapons.calc matches 7.. run scoreboard players set #faster weapons.calc 6
execute store result storage weapons:tmp panel.faster int 1 run scoreboard players get #faster weapons.calc
function weapons:admin/line/speed with storage weapons:tmp panel
tellraw @s [{text: "Base damage per hit  ", color: "gold"}, {text: "[add element]", color: "aqua", click_event: {action: "run_command", command: "/function weapons:admin/pick/new_element"}}]
execute if data storage weapons:tmp instance.damage.earth run function weapons:admin/weapon/nested_execute_0
execute if data storage weapons:tmp instance.damage.thunder run function weapons:admin/weapon/nested_execute_1
execute if data storage weapons:tmp instance.damage.water run function weapons:admin/weapon/nested_execute_2
execute if data storage weapons:tmp instance.damage.fire run function weapons:admin/weapon/nested_execute_3
execute if data storage weapons:tmp instance.damage.air run function weapons:admin/weapon/nested_execute_4
execute if data storage weapons:tmp instance.damage.light run function weapons:admin/weapon/nested_execute_5
execute if data storage weapons:tmp instance.damage.darkness run function weapons:admin/weapon/nested_execute_6
execute if data storage weapons:tmp instance.damage.elemental run function weapons:admin/weapon/nested_execute_7
