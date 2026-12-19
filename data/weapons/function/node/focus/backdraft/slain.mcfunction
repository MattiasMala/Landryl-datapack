execute unless score @s weapons.a.burning matches 1.. run return 0
scoreboard players operation #bd.by weapons.calc = @s weapons.a.burning.by
execute as @a if score @s weapons.pid = #bd.by weapons.calc if score @s weapons.node.focus.backdraft matches 1.. if score @s weapons.attack matches 1 run tag @s add weapons.burner
execute unless entity @a[tag=weapons.burner] run return 0
execute as @a[tag=weapons.burner, limit=1] run function weapons:node/focus/backdraft/slain/nested_execute_0
tag @a[tag=weapons.burner] remove weapons.burner
