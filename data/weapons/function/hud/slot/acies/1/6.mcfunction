execute if score @s weapons.node.acies.fan_of_knives matches 1.. unless score @s weapons.cd.acies.fan_of_knives matches 1.. unless score @s weapons.mana_short.1 matches 1.. run data modify storage weapons:hud line append value {text: "\uf00c\ue0e2\uf00d\uf00b\uf005\uf003", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
execute if score @s weapons.node.acies.fan_of_knives matches 1.. unless score @s weapons.cd.acies.fan_of_knives matches 1.. unless score @s weapons.mana_short.1 matches 1.. run return run data modify storage weapons:hud line append value {text: "\uf00c\uf004\ue0f1\uf00d\uf00b\uf003", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
execute if score @s weapons.node.acies.fan_of_knives matches 1.. unless score @s weapons.cd.acies.fan_of_knives matches 1.. run data modify storage weapons:hud line append value {text: "\uf00c\ue0e5\uf00d\uf00b\uf005\uf003", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
scoreboard players set #hud_fill weapons.calc 0
execute if score @s weapons.cd.acies.fan_of_knives matches 1.. run scoreboard players operation #hud_fill weapons.calc = @s weapons.cd.acies.fan_of_knives
scoreboard players set #t weapons.calc 9
scoreboard players operation #hud_fill weapons.calc *= #t weapons.calc
scoreboard players add #hud_fill weapons.calc 319
scoreboard players set #t weapons.calc 320
scoreboard players operation #hud_fill weapons.calc /= #t weapons.calc
execute unless score @s weapons.node.acies.fan_of_knives matches 1.. run scoreboard players set #hud_fill weapons.calc 9
execute if score #hud_fill weapons.calc matches 9 run data modify storage weapons:hud line append value {text: "\uf00c\ue0e6\uf00d\uf00b\uf005\uf003", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
execute if score #hud_fill weapons.calc matches 8 run data modify storage weapons:hud line append value {text: "\uf00c\ue0e7\uf00d\uf00b\uf005\uf003", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
execute if score #hud_fill weapons.calc matches 7 run data modify storage weapons:hud line append value {text: "\uf00c\ue0e8\uf00d\uf00b\uf005\uf003", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
execute if score #hud_fill weapons.calc matches 6 run data modify storage weapons:hud line append value {text: "\uf00c\ue0e9\uf00d\uf00b\uf005\uf003", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
execute if score #hud_fill weapons.calc matches 5 run data modify storage weapons:hud line append value {text: "\uf00c\ue0ea\uf00d\uf00b\uf005\uf003", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
execute if score #hud_fill weapons.calc matches 4 run data modify storage weapons:hud line append value {text: "\uf00c\ue0eb\uf00d\uf00b\uf005\uf003", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
execute if score #hud_fill weapons.calc matches 3 run data modify storage weapons:hud line append value {text: "\uf00c\ue0ec\uf00d\uf00b\uf005\uf003", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
execute if score #hud_fill weapons.calc matches 2 run data modify storage weapons:hud line append value {text: "\uf00c\ue0ed\uf00d\uf00b\uf005\uf003", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
execute if score #hud_fill weapons.calc matches 1 run data modify storage weapons:hud line append value {text: "\uf00c\ue0ee\uf00d\uf00b\uf005\uf003", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
execute if score @s weapons.node.acies.fan_of_knives matches 1.. if score @s weapons.mana_short.1 matches 1.. run data modify storage weapons:hud line append value {text: "\uf00c\ue040\uf00d\uf00b\uf005\uf003", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
data modify storage weapons:hud line append value {text: "\uf00c\uf004\ue0f2\uf00d\uf00b\uf003", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
