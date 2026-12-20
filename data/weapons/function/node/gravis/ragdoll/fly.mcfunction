scoreboard players set #moved weapons.calc 0
execute if function weapons:terrain/crawl/750 run function weapons:node/gravis/ragdoll/step
execute if score #moved weapons.calc matches 0 run function weapons:node/gravis/ragdoll/stop
