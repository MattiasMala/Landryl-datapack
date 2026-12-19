execute unless score #p.arrow weapons.calc matches 1 run return 0
execute unless score #p.pet weapons.calc matches 0 run return 0
execute as @a[tag=weapons.owner, limit=1] if score @s weapons.node.telum.pack_leader matches 1.. if score @s weapons.attack matches 2 run function weapons:node/telum/pack_leader/less
