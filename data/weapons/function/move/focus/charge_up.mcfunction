execute if score @s weapons.node.focus.arcane_barrage matches 1.. unless score @s weapons.barrage matches 4.. run scoreboard players add @s weapons.barrage 1
execute if score @s weapons.node.focus.arcane_barrage matches 1.. run function weapons:move/focus/charges
