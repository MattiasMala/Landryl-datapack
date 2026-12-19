execute unless score @s weapons.node.focus.arcane_surge matches 1.. run return 0
execute if score @s weapons.ultimate.focus matches 2 run return 0
execute if score @s weapons.ultimate.focus matches 1.. run scoreboard players set @s weapons.super 0
scoreboard players set @s weapons.ultimate.focus 2
playsound minecraft:block.beacon.activate master @s ~ ~ ~ 1 1.4
