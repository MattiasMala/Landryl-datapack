scoreboard players set #slam.claimed weapons.calc 0
execute if entity @s[type=player] run function weapons:node/gravis/tectonic_shift/claim
execute unless entity @s[type=player] as @a[tag=weapons.master, limit=1] run function weapons:node/gravis/tectonic_shift/claim
return run scoreboard players get #slam.claimed weapons.calc
