execute as @a if score @s weapons.node.focus.pyre matches 1.. if score @s weapons.attack matches 1 at @s run function weapons:node/focus/pyre/smoulder
execute as @a if score @s weapons.node.focus.pyre matches 1.. unless score @s weapons.attack matches 1 run scoreboard players set @s weapons.a.pyre_t 0
