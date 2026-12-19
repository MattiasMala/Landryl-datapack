execute if score @s weapons.node.gravis.intimidating_cry matches 1.. unless score @s weapons.cd.gravis.intimidating_cry matches 1.. unless score @s weapons.mana_short.3 matches 1.. run data modify storage weapons:hud line append value {text: "\uf00e\uf008\uf004\ue169\uf00f\uf00b\uf009\uf007\uf003", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
execute if score @s weapons.node.gravis.intimidating_cry matches 1.. unless score @s weapons.cd.gravis.intimidating_cry matches 1.. unless score @s weapons.mana_short.3 matches 1.. run return run data modify storage weapons:hud line append value {text: "\uf00e\uf008\uf006\ue178\uf00f\uf00b\uf009\uf005\uf003", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
execute if score @s weapons.node.gravis.intimidating_cry matches 1.. unless score @s weapons.cd.gravis.intimidating_cry matches 1.. run data modify storage weapons:hud line append value {text: "\uf00e\uf008\uf004\ue16c\uf00f\uf00b\uf009\uf007\uf003", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
scoreboard players set #hud_fill weapons.calc 0
execute if score @s weapons.cd.gravis.intimidating_cry matches 1.. run scoreboard players operation #hud_fill weapons.calc = @s weapons.cd.gravis.intimidating_cry
scoreboard players set #t weapons.calc 9
scoreboard players operation #hud_fill weapons.calc *= #t weapons.calc
scoreboard players add #hud_fill weapons.calc 319
scoreboard players set #t weapons.calc 320
scoreboard players operation #hud_fill weapons.calc /= #t weapons.calc
execute unless score @s weapons.node.gravis.intimidating_cry matches 1.. run scoreboard players set #hud_fill weapons.calc 9
execute if score #hud_fill weapons.calc matches 9 run data modify storage weapons:hud line append value {text: "\uf00e\uf008\uf004\ue16d\uf00f\uf00b\uf009\uf007\uf003", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
execute if score #hud_fill weapons.calc matches 8 run data modify storage weapons:hud line append value {text: "\uf00e\uf008\uf004\ue16e\uf00f\uf00b\uf009\uf007\uf003", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
execute if score #hud_fill weapons.calc matches 7 run data modify storage weapons:hud line append value {text: "\uf00e\uf008\uf004\ue16f\uf00f\uf00b\uf009\uf007\uf003", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
execute if score #hud_fill weapons.calc matches 6 run data modify storage weapons:hud line append value {text: "\uf00e\uf008\uf004\ue170\uf00f\uf00b\uf009\uf007\uf003", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
execute if score #hud_fill weapons.calc matches 5 run data modify storage weapons:hud line append value {text: "\uf00e\uf008\uf004\ue171\uf00f\uf00b\uf009\uf007\uf003", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
execute if score #hud_fill weapons.calc matches 4 run data modify storage weapons:hud line append value {text: "\uf00e\uf008\uf004\ue172\uf00f\uf00b\uf009\uf007\uf003", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
execute if score #hud_fill weapons.calc matches 3 run data modify storage weapons:hud line append value {text: "\uf00e\uf008\uf004\ue173\uf00f\uf00b\uf009\uf007\uf003", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
execute if score #hud_fill weapons.calc matches 2 run data modify storage weapons:hud line append value {text: "\uf00e\uf008\uf004\ue174\uf00f\uf00b\uf009\uf007\uf003", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
execute if score #hud_fill weapons.calc matches 1 run data modify storage weapons:hud line append value {text: "\uf00e\uf008\uf004\ue175\uf00f\uf00b\uf009\uf007\uf003", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
execute if score @s weapons.node.gravis.intimidating_cry matches 1.. if score @s weapons.mana_short.3 matches 1.. run data modify storage weapons:hud line append value {text: "\uf00e\uf008\uf004\ue040\uf00f\uf00b\uf009\uf007\uf003", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
data modify storage weapons:hud line append value {text: "\uf00e\uf008\uf006\ue179\uf00f\uf00b\uf009\uf005\uf003", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
