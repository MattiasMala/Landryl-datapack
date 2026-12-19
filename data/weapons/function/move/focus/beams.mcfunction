execute unless score @s weapons.node.focus.wand_beam matches 1.. run return 0
execute if score @s weapons.ultimate.focus matches 1 if score @s weapons.node.focus.charged_bolt matches 1.. run return 0
execute if score @s weapons.ultimate.focus matches 1 if score @s weapons.node.focus.flame_fan matches 1.. run return 0
execute if score @s weapons.ultimate.focus matches 3 if score @s weapons.node.focus.halo matches 1.. run return 0
execute if score @s weapons.ultimate.focus matches 3 if score @s weapons.node.focus.mending_bolt matches 1.. run return 0
return 1
