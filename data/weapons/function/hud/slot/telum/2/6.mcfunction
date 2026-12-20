execute if score @s weapons.node.telum.kill_command matches 1.. unless score @s weapons.cd.telum.kill_command matches 1.. unless score @s weapons.mana_short.2 matches 1.. run data modify storage weapons:hud line append value {text: "\uf00c\uf00a\uf006\uf002\ue090\uf00f\uf009", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
execute if score @s weapons.node.telum.kill_command matches 1.. unless score @s weapons.cd.telum.kill_command matches 1.. unless score @s weapons.mana_short.2 matches 1.. run return run data modify storage weapons:hud line append value {text: "\uf00c\uf00a\uf006\uf004\uf002\ue09f\uf00f\uf007\uf005", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
execute if score @s weapons.node.telum.kill_command matches 1.. unless score @s weapons.cd.telum.kill_command matches 1.. run data modify storage weapons:hud line append value {text: "\uf00c\uf00a\uf006\uf002\ue093\uf00f\uf009", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
scoreboard players set #hud_fill weapons.calc 0
execute if score @s weapons.cd.telum.kill_command matches 1.. run scoreboard players operation #hud_fill weapons.calc = @s weapons.cd.telum.kill_command
scoreboard players set #t weapons.calc 9
scoreboard players operation #hud_fill weapons.calc *= #t weapons.calc
scoreboard players add #hud_fill weapons.calc 319
scoreboard players set #t weapons.calc 320
scoreboard players operation #hud_fill weapons.calc /= #t weapons.calc
execute unless score @s weapons.node.telum.kill_command matches 1.. run scoreboard players set #hud_fill weapons.calc 9
execute if score #hud_fill weapons.calc matches 9 run data modify storage weapons:hud line append value {text: "\uf00c\uf00a\uf006\uf002\ue094\uf00f\uf009", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
execute if score #hud_fill weapons.calc matches 8 run data modify storage weapons:hud line append value {text: "\uf00c\uf00a\uf006\uf002\ue095\uf00f\uf009", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
execute if score #hud_fill weapons.calc matches 7 run data modify storage weapons:hud line append value {text: "\uf00c\uf00a\uf006\uf002\ue096\uf00f\uf009", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
execute if score #hud_fill weapons.calc matches 6 run data modify storage weapons:hud line append value {text: "\uf00c\uf00a\uf006\uf002\ue097\uf00f\uf009", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
execute if score #hud_fill weapons.calc matches 5 run data modify storage weapons:hud line append value {text: "\uf00c\uf00a\uf006\uf002\ue098\uf00f\uf009", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
execute if score #hud_fill weapons.calc matches 4 run data modify storage weapons:hud line append value {text: "\uf00c\uf00a\uf006\uf002\ue099\uf00f\uf009", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
execute if score #hud_fill weapons.calc matches 3 run data modify storage weapons:hud line append value {text: "\uf00c\uf00a\uf006\uf002\ue09a\uf00f\uf009", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
execute if score #hud_fill weapons.calc matches 2 run data modify storage weapons:hud line append value {text: "\uf00c\uf00a\uf006\uf002\ue09b\uf00f\uf009", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
execute if score #hud_fill weapons.calc matches 1 run data modify storage weapons:hud line append value {text: "\uf00c\uf00a\uf006\uf002\ue09c\uf00f\uf009", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
execute if score @s weapons.node.telum.kill_command matches 1.. if score @s weapons.mana_short.2 matches 1.. run data modify storage weapons:hud line append value {text: "\uf00c\uf00a\uf006\uf002\ue042\uf00f\uf009", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
data modify storage weapons:hud line append value {text: "\uf00c\uf00a\uf006\uf004\uf002\ue0a0\uf00f\uf007\uf005", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
