data modify storage weapons:hud line set value []
scoreboard players set #hud weapons.calc 0
execute if score @s weapons.super matches 1.. run scoreboard players operation #hud weapons.calc = @s weapons.super
scoreboard players set #t weapons.calc 147
scoreboard players operation #hud weapons.calc *= #t weapons.calc
scoreboard players set #t weapons.calc 100000
scoreboard players operation #hud weapons.calc /= #t weapons.calc
data modify storage weapons:hud line append value {text: "\uf00a\uf008\uf006\ue000\uf011\uf00d\uf00b", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
execute if score @s weapons.ultimate.hasta matches 1 run function weapons:hud/super/hasta/1
execute if score @s weapons.ultimate.hasta matches 2 run function weapons:hud/super/hasta/2
execute if score @s weapons.ultimate.hasta matches 3 run function weapons:hud/super/hasta/3
execute unless score @s weapons.ultimate.hasta matches 1..3 run function weapons:hud/super/none
function weapons:hud/bars
execute unless score @s weapons.slot.hasta.1 matches 1.. run data modify storage weapons:hud line append value {text: "\uf00c\ue01e\uf00d\uf00b\uf005\uf003", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
execute if score @s weapons.slot.hasta.1 matches 1 run function weapons:hud/slot/hasta/1/1
execute if score @s weapons.slot.hasta.1 matches 2 run function weapons:hud/slot/hasta/1/2
execute if score @s weapons.slot.hasta.1 matches 3 run function weapons:hud/slot/hasta/1/3
execute if score @s weapons.slot.hasta.1 matches 4 run function weapons:hud/slot/hasta/1/4
execute if score @s weapons.slot.hasta.1 matches 5 run function weapons:hud/slot/hasta/1/5
execute if score @s weapons.slot.hasta.1 matches 6 run function weapons:hud/slot/hasta/1/6
execute if score @s weapons.slot.hasta.1 matches 7 run function weapons:hud/slot/hasta/1/7
execute if score @s weapons.slot.hasta.1 matches 8 run function weapons:hud/slot/hasta/1/8
execute if score @s weapons.slot.hasta.1 matches 9 run function weapons:hud/slot/hasta/1/9
execute unless score @s weapons.slot.hasta.2 matches 1.. run data modify storage weapons:hud line append value {text: "\uf00c\uf00a\uf006\uf002\ue01e\uf00f\uf009", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
execute if score @s weapons.slot.hasta.2 matches 1 run function weapons:hud/slot/hasta/2/1
execute if score @s weapons.slot.hasta.2 matches 2 run function weapons:hud/slot/hasta/2/2
execute if score @s weapons.slot.hasta.2 matches 3 run function weapons:hud/slot/hasta/2/3
execute if score @s weapons.slot.hasta.2 matches 4 run function weapons:hud/slot/hasta/2/4
execute if score @s weapons.slot.hasta.2 matches 5 run function weapons:hud/slot/hasta/2/5
execute if score @s weapons.slot.hasta.2 matches 6 run function weapons:hud/slot/hasta/2/6
execute if score @s weapons.slot.hasta.2 matches 7 run function weapons:hud/slot/hasta/2/7
execute if score @s weapons.slot.hasta.2 matches 8 run function weapons:hud/slot/hasta/2/8
execute if score @s weapons.slot.hasta.2 matches 9 run function weapons:hud/slot/hasta/2/9
execute unless score @s weapons.slot.hasta.3 matches 1.. run data modify storage weapons:hud line append value {text: "\uf00e\uf008\uf004\ue01e\uf00f\uf00b\uf009\uf007\uf003", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
execute if score @s weapons.slot.hasta.3 matches 1 run function weapons:hud/slot/hasta/3/1
execute if score @s weapons.slot.hasta.3 matches 2 run function weapons:hud/slot/hasta/3/2
execute if score @s weapons.slot.hasta.3 matches 3 run function weapons:hud/slot/hasta/3/3
execute if score @s weapons.slot.hasta.3 matches 4 run function weapons:hud/slot/hasta/3/4
execute if score @s weapons.slot.hasta.3 matches 5 run function weapons:hud/slot/hasta/3/5
execute if score @s weapons.slot.hasta.3 matches 6 run function weapons:hud/slot/hasta/3/6
execute if score @s weapons.slot.hasta.3 matches 7 run function weapons:hud/slot/hasta/3/7
execute if score @s weapons.slot.hasta.3 matches 8 run function weapons:hud/slot/hasta/3/8
execute if score @s weapons.slot.hasta.3 matches 9 run function weapons:hud/slot/hasta/3/9
data modify storage weapons:hud line append value {text: "\uf010\uf00c\uf008\uf006\uf004\uf002", font: "weapons:hud", color: "#FFFFFE", shadow_color: 0}
function weapons:hud/show with storage weapons:hud
