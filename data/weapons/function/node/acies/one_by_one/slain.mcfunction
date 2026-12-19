execute if score #p.image weapons.calc matches 1 run return 0
execute as @a[tag=weapons.owner, limit=1] at @s run function weapons:node/acies/one_by_one/kill
