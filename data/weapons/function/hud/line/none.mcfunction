data modify storage weapons:hud line set value []
scoreboard players set #hud weapons.calc 0
execute if score @s weapons.super matches 1.. run scoreboard players operation #hud weapons.calc = @s weapons.super
scoreboard players set #t weapons.calc 147
scoreboard players operation #hud weapons.calc *= #t weapons.calc
scoreboard players set #t weapons.calc 100000
scoreboard players operation #hud weapons.calc /= #t weapons.calc
data modify storage weapons:hud line append value {text: "\uf00a\uf008\uf006\ue000\uf011\uf00d\uf00b", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
function weapons:hud/super/none
function weapons:hud/bars
data modify storage weapons:hud line append value {text: "\uf00c\ue020\uf00d\uf00b\uf005\uf003", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
data modify storage weapons:hud line append value {text: "\uf00c\uf00a\uf006\uf002\ue020\uf00f\uf009", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
data modify storage weapons:hud line append value {text: "\uf00e\uf008\uf004\ue020\uf00f\uf00b\uf009\uf007\uf003", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
data modify storage weapons:hud line append value {text: "\uf010\uf00c\uf008\uf006\uf004\uf002", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
function weapons:hud/show with storage weapons:hud
