execute if score @s weapons.node.gladius.dash_strike matches 1.. unless score @s weapons.cd.gladius.dash_strike matches 1.. unless score @s weapons.mana_short.1 matches 1.. run data modify storage weapons:hud line append value {text: "\uf00c\ue133\uf00d\uf00b\uf005\uf003", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
execute if score @s weapons.node.gladius.dash_strike matches 1.. unless score @s weapons.cd.gladius.dash_strike matches 1.. unless score @s weapons.mana_short.1 matches 1.. run return run data modify storage weapons:hud line append value {text: "\uf00c\uf004\ue138\uf00d\uf00b\uf003", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
execute if score @s weapons.node.gladius.dash_strike matches 1.. unless score @s weapons.cd.gladius.dash_strike matches 1.. run data modify storage weapons:hud line append value {text: "\uf00c\ue136\uf00d\uf00b\uf005\uf003", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
scoreboard players set #hud_fill weapons.calc 0
execute if score @s weapons.cd.gladius.dash_strike matches 1.. run scoreboard players operation #hud_fill weapons.calc = @s weapons.cd.gladius.dash_strike
scoreboard players set #t weapons.calc 9
scoreboard players operation #hud_fill weapons.calc *= #t weapons.calc
scoreboard players add #hud_fill weapons.calc 239
scoreboard players set #t weapons.calc 240
scoreboard players operation #hud_fill weapons.calc /= #t weapons.calc
execute unless score @s weapons.node.gladius.dash_strike matches 1.. run scoreboard players set #hud_fill weapons.calc 9
execute if score #hud_fill weapons.calc matches 9 run data modify storage weapons:hud line append value {text: "\uf00c\ue137\uf00d\uf00b\uf005\uf003", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
execute if score #hud_fill weapons.calc matches 8 run data modify storage weapons:hud line append value {text: "\uf00c\ue13a\uf00d\uf00b\uf005\uf003", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
execute if score #hud_fill weapons.calc matches 7 run data modify storage weapons:hud line append value {text: "\uf00c\ue13b\uf00d\uf00b\uf005\uf003", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
execute if score #hud_fill weapons.calc matches 6 run data modify storage weapons:hud line append value {text: "\uf00c\ue13c\uf00d\uf00b\uf005\uf003", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
execute if score #hud_fill weapons.calc matches 5 run data modify storage weapons:hud line append value {text: "\uf00c\ue13d\uf00d\uf00b\uf005\uf003", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
execute if score #hud_fill weapons.calc matches 4 run data modify storage weapons:hud line append value {text: "\uf00c\ue13e\uf00d\uf00b\uf005\uf003", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
execute if score #hud_fill weapons.calc matches 3 run data modify storage weapons:hud line append value {text: "\uf00c\ue13f\uf00d\uf00b\uf005\uf003", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
execute if score #hud_fill weapons.calc matches 2 run data modify storage weapons:hud line append value {text: "\uf00c\ue140\uf00d\uf00b\uf005\uf003", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
execute if score #hud_fill weapons.calc matches 1 run data modify storage weapons:hud line append value {text: "\uf00c\ue141\uf00d\uf00b\uf005\uf003", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
execute if score @s weapons.node.gladius.dash_strike matches 1.. if score @s weapons.mana_short.1 matches 1.. run data modify storage weapons:hud line append value {text: "\uf00c\ue03c\uf00d\uf00b\uf005\uf003", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
data modify storage weapons:hud line append value {text: "\uf00c\uf004\ue139\uf00d\uf00b\uf003", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
