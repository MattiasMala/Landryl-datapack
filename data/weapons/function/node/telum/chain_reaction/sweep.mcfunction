scoreboard players operation #chain.owner weapons.calc = @s weapons.pid
function weapons:node/telum/chain_reaction/reach with storage weapons:tmp saboteur
execute as @e[tag=weapons.node.fused, tag=weapons.bomb] if score @s weapons.t.owner = #chain.owner weapons.calc if score @s weapons.t.age < @s weapons.t.life run scoreboard players operation @s weapons.t.age = @s weapons.t.life
execute as @e[tag=weapons.node.fused, tag=weapons.blast_mine] if score @s weapons.t.owner = #chain.owner weapons.calc at @s run function weapons:node/telum/chain_reaction/mine
tag @e[tag=weapons.node.fused] remove weapons.node.fused
function weapons:node/telum/chain_reaction/blocks
