scoreboard players operation #blast.factor weapons.calc = #s.factor weapons.calc
execute if score @s weapons.node.telum.demolitionist matches 1.. run function weapons:node/telum/demolitionist/shrink
execute unless score #blast.own weapons.calc matches 1 run tag @e[tag=weapons.struck] add weapons.node.blasted
scoreboard players set #blast.own weapons.calc 0
execute if score @s weapons.node.telum.scorched_earth matches 1.. if score @s weapons.attack matches 2 run function weapons:node/telum/scorched_earth/leave
execute if score @s weapons.node.telum.blast_wave matches 1.. if score @s weapons.attack matches 2 run function weapons:node/telum/blast_wave/wave
execute if score @s weapons.node.telum.demolitionist matches 1.. if score @s weapons.attack matches 2 run function weapons:node/telum/demolitionist/backfire
execute if score @s weapons.node.telum.chain_reaction matches 1.. if score @s weapons.attack matches 2 run function weapons:node/telum/chain_reaction/sweep
tag @e[tag=weapons.node.blasted] remove weapons.node.blasted
