scoreboard players operation #pin.by weapons.calc = @s weapons.a.pinned_probe.by
execute as @a if score @s weapons.pid = #pin.by weapons.calc run tag @s add weapons.pinner
execute unless entity @a[tag=weapons.pinner] run return 0
execute facing entity @a[tag=weapons.pinner, limit=1] feet rotated ~ 0 unless block ^ ^0.5 ^-0.9 #weapons:passable run function weapons:node/acies/pinned/pin
tag @a[tag=weapons.pinner] remove weapons.pinner
