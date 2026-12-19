$tag @e[distance=..$(far), tag=weapons.bomb] add weapons.node.fused
$tag @e[distance=..$(far), tag=weapons.blast_mine] add weapons.node.fused
$execute as @e[type=minecraft:tnt, distance=..$(far)] run function weapons:node/telum/chain_reaction/shorten
