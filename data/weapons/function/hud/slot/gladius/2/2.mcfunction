execute if score @s weapons.node.gladius.sweeping_edge matches 1.. unless score @s weapons.cd.gladius.sweeping_edge matches 1.. unless score @s weapons.mana_short.2 matches 1.. run data modify storage weapons:hud line append value {text: "\uf00c\uf00a\uf006\uf002\ue24a\uf00f\uf009", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
execute if score @s weapons.node.gladius.sweeping_edge matches 1.. unless score @s weapons.cd.gladius.sweeping_edge matches 1.. unless score @s weapons.mana_short.2 matches 1.. run return run data modify storage weapons:hud line append value {text: "\uf00c\uf00a\uf006\uf004\uf002\ue257\uf00f\uf007\uf005", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
execute if score @s weapons.node.gladius.sweeping_edge matches 1.. unless score @s weapons.cd.gladius.sweeping_edge matches 1.. run data modify storage weapons:hud line append value {text: "\uf00c\uf00a\uf006\uf002\ue24d\uf00f\uf009", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
scoreboard players set #hud_fill weapons.calc 0
execute if score @s weapons.cd.gladius.sweeping_edge matches 1.. run scoreboard players operation #hud_fill weapons.calc = @s weapons.cd.gladius.sweeping_edge
scoreboard players set #t weapons.calc 9
scoreboard players operation #hud_fill weapons.calc *= #t weapons.calc
scoreboard players add #hud_fill weapons.calc 239
scoreboard players set #t weapons.calc 240
scoreboard players operation #hud_fill weapons.calc /= #t weapons.calc
execute unless score @s weapons.node.gladius.sweeping_edge matches 1.. run scoreboard players set #hud_fill weapons.calc 9
execute if score #hud_fill weapons.calc matches 9 run data modify storage weapons:hud line append value {text: "\uf00c\uf00a\uf006\uf002\ue24e\uf00f\uf009", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
execute if score #hud_fill weapons.calc matches 8 run data modify storage weapons:hud line append value {text: "\uf00c\uf00a\uf006\uf002\ue24f\uf00f\uf009", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
execute if score #hud_fill weapons.calc matches 7 run data modify storage weapons:hud line append value {text: "\uf00c\uf00a\uf006\uf002\ue250\uf00f\uf009", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
execute if score #hud_fill weapons.calc matches 6 run data modify storage weapons:hud line append value {text: "\uf00c\uf00a\uf006\uf002\ue251\uf00f\uf009", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
execute if score #hud_fill weapons.calc matches 5 run data modify storage weapons:hud line append value {text: "\uf00c\uf00a\uf006\uf002\ue252\uf00f\uf009", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
execute if score #hud_fill weapons.calc matches 4 run data modify storage weapons:hud line append value {text: "\uf00c\uf00a\uf006\uf002\ue253\uf00f\uf009", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
execute if score #hud_fill weapons.calc matches 3 run data modify storage weapons:hud line append value {text: "\uf00c\uf00a\uf006\uf002\ue254\uf00f\uf009", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
execute if score #hud_fill weapons.calc matches 2 run data modify storage weapons:hud line append value {text: "\uf00c\uf00a\uf006\uf002\ue255\uf00f\uf009", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
execute if score #hud_fill weapons.calc matches 1 run data modify storage weapons:hud line append value {text: "\uf00c\uf00a\uf006\uf002\ue256\uf00f\uf009", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
execute if score @s weapons.node.gladius.sweeping_edge matches 1.. if score @s weapons.mana_short.2 matches 1.. run data modify storage weapons:hud line append value {text: "\uf00c\uf00a\uf006\uf002\ue099\uf00f\uf009", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
data modify storage weapons:hud line append value {text: "\uf00c\uf00a\uf006\uf004\uf002\ue258\uf00f\uf007\uf005", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
