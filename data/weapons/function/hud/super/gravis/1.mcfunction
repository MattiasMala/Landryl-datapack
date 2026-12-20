execute if score #hud weapons.calc matches 148.. run scoreboard players set #hud weapons.calc 147
data modify storage weapons:hud line append value {text: "\uf00a\uf008\uf006", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
scoreboard players operation #hud_bits weapons.calc = #hud weapons.calc
execute if score #hud_bits weapons.calc matches 128.. run data modify storage weapons:hud line append value {text: "\ue14d\uf003", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
execute if score #hud_bits weapons.calc matches 128.. run scoreboard players remove #hud_bits weapons.calc 128
execute if score #hud_bits weapons.calc matches 64.. run data modify storage weapons:hud line append value {text: "\ue14e\uf003", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
execute if score #hud_bits weapons.calc matches 64.. run scoreboard players remove #hud_bits weapons.calc 64
execute if score #hud_bits weapons.calc matches 32.. run data modify storage weapons:hud line append value {text: "\ue14f\uf003", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
execute if score #hud_bits weapons.calc matches 32.. run scoreboard players remove #hud_bits weapons.calc 32
execute if score #hud_bits weapons.calc matches 16.. run data modify storage weapons:hud line append value {text: "\ue150\uf003", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
execute if score #hud_bits weapons.calc matches 16.. run scoreboard players remove #hud_bits weapons.calc 16
execute if score #hud_bits weapons.calc matches 8.. run data modify storage weapons:hud line append value {text: "\ue151\uf003", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
execute if score #hud_bits weapons.calc matches 8.. run scoreboard players remove #hud_bits weapons.calc 8
execute if score #hud_bits weapons.calc matches 4.. run data modify storage weapons:hud line append value {text: "\ue152\uf003", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
execute if score #hud_bits weapons.calc matches 4.. run scoreboard players remove #hud_bits weapons.calc 4
execute if score #hud_bits weapons.calc matches 2.. run data modify storage weapons:hud line append value {text: "\ue153\uf003", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
execute if score #hud_bits weapons.calc matches 2.. run scoreboard players remove #hud_bits weapons.calc 2
execute if score #hud_bits weapons.calc matches 1.. run data modify storage weapons:hud line append value {text: "\ue154\uf003", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
execute if score #hud_bits weapons.calc matches 1.. run scoreboard players remove #hud_bits weapons.calc 1
scoreboard players operation #hud_bits weapons.calc = #hud weapons.calc
execute if score #hud_bits weapons.calc matches 128.. run data modify storage weapons:hud line append value {text: "\uf011", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
execute if score #hud_bits weapons.calc matches 128.. run scoreboard players remove #hud_bits weapons.calc 128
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
data modify storage weapons:hud line append value {text: "\uf00b\uf009\uf007", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
data modify storage weapons:hud line append value {text: "\uf00a\uf008\uf006\ue001\uf011\uf00b\uf009\uf007\uf003\uf010\uf00a\uf008\uf006\ue002\uf011\uf00d\uf00b", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
execute if score #hud weapons.calc matches 147.. run data modify storage weapons:hud line append value {text: "\ue14a\uf00b\uf009\uf007\uf005\uf003", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
execute if score #hud weapons.calc matches 147.. run return run data modify storage weapons:hud line append value {text: "\uf006\uf004\ue14b\uf00b\uf009\uf003", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
data modify storage weapons:hud line append value {text: "\ue003\uf00b\uf009\uf007\uf005\uf003", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
data modify storage weapons:hud line append value {text: "\uf006\uf004\ue14c\uf00b\uf009\uf003", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
