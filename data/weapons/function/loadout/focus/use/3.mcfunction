execute unless score @s weapons.node.focus.divine_hymn matches 1.. run return 0
execute if score @s weapons.ultimate.focus matches 3 run return 0
execute if score @s weapons.ultimate.focus matches 1.. run scoreboard players set @s weapons.super 0
scoreboard players set @s weapons.ultimate.focus 3
playsound minecraft:block.beacon.activate master @s ~ ~ ~ 1 1.4
