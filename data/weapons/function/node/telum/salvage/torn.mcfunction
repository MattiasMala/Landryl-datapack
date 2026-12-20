scoreboard players operation #salvage.owner weapons.calc = @s weapons.t.owner
execute as @a if score @s weapons.pid = #salvage.owner weapons.calc if score @s weapons.node.telum.salvage matches 1.. if score @s weapons.attack matches 2 run function weapons:node/telum/salvage/drop
