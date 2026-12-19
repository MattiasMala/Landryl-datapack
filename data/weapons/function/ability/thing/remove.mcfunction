execute if entity @s[type=minecraft:mannequin] run function weapons:move/image/gone
execute unless entity @s[type=#weapons:projectile] run data remove entity @s Owner
execute unless entity @s[type=#weapons:projectile] run tp @s ~ -2000 ~
kill @s
