scoreboard players operation #t weapons.calc = #now weapons.calc
scoreboard players operation #t weapons.calc -= @s weapons.t.age
execute if score #t weapons.calc matches 200.. run return run function weapons:node/hasta/quench/back
scoreboard players operation #quench.owner weapons.calc = @s weapons.t.owner
execute as @a if score @s weapons.pid = #quench.owner weapons.calc run tag @s add weapons.quencher
execute unless entity @a[tag=weapons.quencher] run function weapons:node/hasta/quench/back
tag @a[tag=weapons.quencher] remove weapons.quencher
