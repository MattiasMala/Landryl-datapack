scoreboard players operation #flung.by weapons.calc = @s weapons.a.collateral.flung.by
execute as @a if score @s weapons.pid = #flung.by weapons.calc run tag @s add weapons.thrower
execute unless entity @a[tag=weapons.thrower, limit=1] run return run scoreboard players set @s weapons.a.collateral.flung 1
function weapons:node/gravis/collateral/crash
tag @a[tag=weapons.thrower] remove weapons.thrower
