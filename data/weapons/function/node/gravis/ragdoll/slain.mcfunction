execute unless score #attack_hit weapons.calc matches 1 run return 0
execute as @a[tag=weapons.owner, limit=1] if score @s weapons.node.gravis.ragdoll matches 1.. if score @s weapons.attack matches 5 run function weapons:node/gravis/ragdoll/throw
