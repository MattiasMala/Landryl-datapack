execute unless score #dealt weapons.calc matches 1.. run return 0
scoreboard players set #pin weapons.calc 0
execute as @a[tag=weapons.owner, limit=1] if score @s weapons.node.acies.pinned matches 1.. if score @s weapons.attack matches 3 run scoreboard players set #pin weapons.calc 1
execute unless score #pin weapons.calc matches 1 run return 0
scoreboard players operation #mark.by weapons.calc = @a[tag=weapons.owner, limit=1] weapons.pid
scoreboard players set @s weapons.a.pinned_probe 5
scoreboard players operation @s weapons.a.pinned_probe.by = #mark.by weapons.calc
tag @s add weapons.marked
