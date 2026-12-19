execute if score @s weapons.node.telum.explosive_arrow matches 1.. unless score @s weapons.cd.telum.explosive_arrow matches 1.. unless score @s weapons.mana_short.2 matches 1.. run data modify storage weapons:hud line append value {text: "\uf00c\uf00a\uf006\uf002\ue14c\uf00f\uf009", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
execute if score @s weapons.node.telum.explosive_arrow matches 1.. unless score @s weapons.cd.telum.explosive_arrow matches 1.. unless score @s weapons.mana_short.2 matches 1.. run return run data modify storage weapons:hud line append value {text: "\uf00c\uf00a\uf006\uf004\uf002\ue14d\uf00f\uf007\uf005", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
execute if score @s weapons.node.telum.explosive_arrow matches 1.. unless score @s weapons.cd.telum.explosive_arrow matches 1.. run data modify storage weapons:hud line append value {text: "\uf00c\uf00a\uf006\uf002\ue14f\uf00f\uf009", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
scoreboard players set #hud_fill weapons.calc 0
execute if score @s weapons.cd.telum.explosive_arrow matches 1.. run scoreboard players operation #hud_fill weapons.calc = @s weapons.cd.telum.explosive_arrow
scoreboard players set #t weapons.calc 9
scoreboard players operation #hud_fill weapons.calc *= #t weapons.calc
scoreboard players add #hud_fill weapons.calc 159
scoreboard players set #t weapons.calc 160
scoreboard players operation #hud_fill weapons.calc /= #t weapons.calc
execute unless score @s weapons.node.telum.explosive_arrow matches 1.. run scoreboard players set #hud_fill weapons.calc 9
execute if score #hud_fill weapons.calc matches 9 run data modify storage weapons:hud line append value {text: "\uf00c\uf00a\uf006\uf002\ue150\uf00f\uf009", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
execute if score #hud_fill weapons.calc matches 8 run data modify storage weapons:hud line append value {text: "\uf00c\uf00a\uf006\uf002\ue151\uf00f\uf009", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
execute if score #hud_fill weapons.calc matches 7 run data modify storage weapons:hud line append value {text: "\uf00c\uf00a\uf006\uf002\ue152\uf00f\uf009", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
execute if score #hud_fill weapons.calc matches 6 run data modify storage weapons:hud line append value {text: "\uf00c\uf00a\uf006\uf002\ue153\uf00f\uf009", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
execute if score #hud_fill weapons.calc matches 5 run data modify storage weapons:hud line append value {text: "\uf00c\uf00a\uf006\uf002\ue154\uf00f\uf009", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
execute if score #hud_fill weapons.calc matches 4 run data modify storage weapons:hud line append value {text: "\uf00c\uf00a\uf006\uf002\ue155\uf00f\uf009", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
execute if score #hud_fill weapons.calc matches 3 run data modify storage weapons:hud line append value {text: "\uf00c\uf00a\uf006\uf002\ue156\uf00f\uf009", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
execute if score #hud_fill weapons.calc matches 2 run data modify storage weapons:hud line append value {text: "\uf00c\uf00a\uf006\uf002\ue157\uf00f\uf009", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
execute if score #hud_fill weapons.calc matches 1 run data modify storage weapons:hud line append value {text: "\uf00c\uf00a\uf006\uf002\ue158\uf00f\uf009", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
execute if score @s weapons.node.telum.explosive_arrow matches 1.. if score @s weapons.mana_short.2 matches 1.. run data modify storage weapons:hud line append value {text: "\uf00c\uf00a\uf006\uf002\ue099\uf00f\uf009", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
data modify storage weapons:hud line append value {text: "\uf00c\uf00a\uf006\uf004\uf002\ue14e\uf00f\uf007\uf005", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
