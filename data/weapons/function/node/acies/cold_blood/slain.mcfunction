execute as @a[tag=weapons.owner, limit=1] if score @s weapons.node.acies.cold_blood matches 1.. if score @s weapons.attack matches 3 run scoreboard players set @s weapons.a.cold_blood_armed 1
