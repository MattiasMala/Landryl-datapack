data modify storage weapons:hud line append value {text: "\uf00e\uf00a\uf008\uf006\uf004\uf002\ue00a\uf011\uf00d\uf00b", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
scoreboard players set #hud weapons.calc 0
execute if score @s weapons.hp matches 1.. if score @s weapons.max_hp matches 1.. run function weapons:hud/bars/nested_execute_0
execute if score #hud weapons.calc matches 72.. run scoreboard players set #hud weapons.calc 71
data modify storage weapons:hud line append value {text: "\uf00e\uf00c\uf006\uf004\uf002", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
scoreboard players operation #hud_bits weapons.calc = #hud weapons.calc
execute if score #hud_bits weapons.calc matches 64.. run data modify storage weapons:hud line append value {text: "\ue010\uf003", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
execute if score #hud_bits weapons.calc matches 64.. run scoreboard players remove #hud_bits weapons.calc 64
execute if score #hud_bits weapons.calc matches 32.. run data modify storage weapons:hud line append value {text: "\ue012\uf003", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
execute if score #hud_bits weapons.calc matches 32.. run scoreboard players remove #hud_bits weapons.calc 32
execute if score #hud_bits weapons.calc matches 16.. run data modify storage weapons:hud line append value {text: "\ue014\uf003", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
execute if score #hud_bits weapons.calc matches 16.. run scoreboard players remove #hud_bits weapons.calc 16
execute if score #hud_bits weapons.calc matches 8.. run data modify storage weapons:hud line append value {text: "\ue016\uf003", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
execute if score #hud_bits weapons.calc matches 8.. run scoreboard players remove #hud_bits weapons.calc 8
execute if score #hud_bits weapons.calc matches 4.. run data modify storage weapons:hud line append value {text: "\ue018\uf003", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
execute if score #hud_bits weapons.calc matches 4.. run scoreboard players remove #hud_bits weapons.calc 4
execute if score #hud_bits weapons.calc matches 2.. run data modify storage weapons:hud line append value {text: "\ue01a\uf003", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
execute if score #hud_bits weapons.calc matches 2.. run scoreboard players remove #hud_bits weapons.calc 2
execute if score #hud_bits weapons.calc matches 1.. run data modify storage weapons:hud line append value {text: "\ue01c\uf003", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
execute if score #hud_bits weapons.calc matches 1.. run scoreboard players remove #hud_bits weapons.calc 1
execute if score #hud weapons.calc matches 1..70 run data modify storage weapons:hud line append value {text: "\uf003\ue00e\uf003", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
scoreboard players operation #hud_bits weapons.calc = #hud weapons.calc
execute if score #hud_bits weapons.calc matches 64.. run data modify storage weapons:hud line append value {text: "\uf00f", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
execute if score #hud_bits weapons.calc matches 64.. run scoreboard players remove #hud_bits weapons.calc 64
execute if score #hud_bits weapons.calc matches 32.. run data modify storage weapons:hud line append value {text: "\uf00d", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
execute if score #hud_bits weapons.calc matches 32.. run scoreboard players remove #hud_bits weapons.calc 32
execute if score #hud_bits weapons.calc matches 16.. run data modify storage weapons:hud line append value {text: "\uf00b", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
execute if score #hud_bits weapons.calc matches 16.. run scoreboard players remove #hud_bits weapons.calc 16
execute if score #hud_bits weapons.calc matches 8.. run data modify storage weapons:hud line append value {text: "\uf009", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
execute if score #hud_bits weapons.calc matches 8.. run scoreboard players remove #hud_bits weapons.calc 8
execute if score #hud_bits weapons.calc matches 4.. run data modify storage weapons:hud line append value {text: "\uf007", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
execute if score #hud_bits weapons.calc matches 4.. run scoreboard players remove #hud_bits weapons.calc 4
execute if score #hud_bits weapons.calc matches 2.. run data modify storage weapons:hud line append value {text: "\uf005", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
execute if score #hud_bits weapons.calc matches 2.. run scoreboard players remove #hud_bits weapons.calc 2
execute if score #hud_bits weapons.calc matches 1.. run data modify storage weapons:hud line append value {text: "\uf003", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
execute if score #hud_bits weapons.calc matches 1.. run scoreboard players remove #hud_bits weapons.calc 1
data modify storage weapons:hud line append value {text: "\uf00f\uf00d\uf007\uf005\uf003", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
data modify storage weapons:hud line append value {text: "\uf00e\uf00c\uf006\uf004\uf002\ue00c\uf011\uf00d\uf009\uf007\uf005\uf003", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
data modify storage weapons:hud line append value {text: "\uf00e\uf00a\uf008\uf006\uf004\uf002\ue00b\uf011\uf00d\uf00b", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
scoreboard players set #hud weapons.calc 0
execute if score @s weapons.mana matches 1.. if score @s weapons.mana_max matches 1.. run function weapons:hud/bars/nested_execute_1
execute if score #hud weapons.calc matches 72.. run scoreboard players set #hud weapons.calc 71
data modify storage weapons:hud line append value {text: "\uf00e\uf00c\uf006\uf004\uf002", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
scoreboard players operation #hud_bits weapons.calc = #hud weapons.calc
execute if score #hud_bits weapons.calc matches 64.. run data modify storage weapons:hud line append value {text: "\ue011\uf003", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
execute if score #hud_bits weapons.calc matches 64.. run scoreboard players remove #hud_bits weapons.calc 64
execute if score #hud_bits weapons.calc matches 32.. run data modify storage weapons:hud line append value {text: "\ue013\uf003", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
execute if score #hud_bits weapons.calc matches 32.. run scoreboard players remove #hud_bits weapons.calc 32
execute if score #hud_bits weapons.calc matches 16.. run data modify storage weapons:hud line append value {text: "\ue015\uf003", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
execute if score #hud_bits weapons.calc matches 16.. run scoreboard players remove #hud_bits weapons.calc 16
execute if score #hud_bits weapons.calc matches 8.. run data modify storage weapons:hud line append value {text: "\ue017\uf003", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
execute if score #hud_bits weapons.calc matches 8.. run scoreboard players remove #hud_bits weapons.calc 8
execute if score #hud_bits weapons.calc matches 4.. run data modify storage weapons:hud line append value {text: "\ue019\uf003", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
execute if score #hud_bits weapons.calc matches 4.. run scoreboard players remove #hud_bits weapons.calc 4
execute if score #hud_bits weapons.calc matches 2.. run data modify storage weapons:hud line append value {text: "\ue01b\uf003", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
execute if score #hud_bits weapons.calc matches 2.. run scoreboard players remove #hud_bits weapons.calc 2
execute if score #hud_bits weapons.calc matches 1.. run data modify storage weapons:hud line append value {text: "\ue01d\uf003", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
execute if score #hud_bits weapons.calc matches 1.. run scoreboard players remove #hud_bits weapons.calc 1
execute if score #hud weapons.calc matches 1..70 run data modify storage weapons:hud line append value {text: "\uf003\ue00f\uf003", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
scoreboard players operation #hud_bits weapons.calc = #hud weapons.calc
execute if score #hud_bits weapons.calc matches 64.. run data modify storage weapons:hud line append value {text: "\uf00f", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
execute if score #hud_bits weapons.calc matches 64.. run scoreboard players remove #hud_bits weapons.calc 64
execute if score #hud_bits weapons.calc matches 32.. run data modify storage weapons:hud line append value {text: "\uf00d", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
execute if score #hud_bits weapons.calc matches 32.. run scoreboard players remove #hud_bits weapons.calc 32
execute if score #hud_bits weapons.calc matches 16.. run data modify storage weapons:hud line append value {text: "\uf00b", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
execute if score #hud_bits weapons.calc matches 16.. run scoreboard players remove #hud_bits weapons.calc 16
execute if score #hud_bits weapons.calc matches 8.. run data modify storage weapons:hud line append value {text: "\uf009", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
execute if score #hud_bits weapons.calc matches 8.. run scoreboard players remove #hud_bits weapons.calc 8
execute if score #hud_bits weapons.calc matches 4.. run data modify storage weapons:hud line append value {text: "\uf007", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
execute if score #hud_bits weapons.calc matches 4.. run scoreboard players remove #hud_bits weapons.calc 4
execute if score #hud_bits weapons.calc matches 2.. run data modify storage weapons:hud line append value {text: "\uf005", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
execute if score #hud_bits weapons.calc matches 2.. run scoreboard players remove #hud_bits weapons.calc 2
execute if score #hud_bits weapons.calc matches 1.. run data modify storage weapons:hud line append value {text: "\uf003", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
execute if score #hud_bits weapons.calc matches 1.. run scoreboard players remove #hud_bits weapons.calc 1
data modify storage weapons:hud line append value {text: "\uf00f\uf00d\uf007\uf005\uf003", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
data modify storage weapons:hud line append value {text: "\uf00e\uf00c\uf006\uf004\uf002\ue00d\uf011\uf00d\uf009\uf007\uf005\uf003", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
