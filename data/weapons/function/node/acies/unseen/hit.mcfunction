scoreboard players set #unseen.on weapons.calc 0
execute as @a[tag=weapons.owner, limit=1] if score @s weapons.node.acies.unseen matches 1.. if score @s weapons.attack matches 3 run scoreboard players set #unseen.on weapons.calc 1
execute unless score #unseen.on weapons.calc matches 1 run return 0
scoreboard players set #unseen.watched weapons.calc 0
execute on target if entity @s[tag=weapons.owner] run scoreboard players set #unseen.watched weapons.calc 1
execute if score #unseen.watched weapons.calc matches 1 run return run function weapons:node/acies/unseen/less
function weapons:node/acies/unseen/more
