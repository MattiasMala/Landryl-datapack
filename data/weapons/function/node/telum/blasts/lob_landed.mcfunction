execute if score #landed weapons.calc matches 3 run return 0
tag @e[tag=weapons.target] add weapons.node.blasted
tag @e[tag=weapons.target] add weapons.node.kept
tag @e[tag=weapons.target] remove weapons.target
scoreboard players set #blast.own weapons.calc 1
execute as @a[tag=weapons.owner, limit=1] run function weapons:node/telum/blasts/lob
tag @e[tag=weapons.node.kept] add weapons.target
tag @e[tag=weapons.node.kept] remove weapons.node.kept
