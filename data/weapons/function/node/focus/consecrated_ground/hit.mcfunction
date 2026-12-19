execute if score #attack_hit weapons.calc matches 1 run return 0
execute if score #p.trail weapons.calc matches 1.. run return 0
execute as @a[tag=weapons.owner, limit=1] run function weapons:node/focus/consecrated_ground/leave
