# As a thing an ability left in the world: gone. An image of a player (a mannequin) takes its
# weapon display with it at once (weapons:move/image/gone). One that is alive (the image of a
# player, a pet) first forgets its owner, who would be told that it died, and goes far below
# the world, so nobody sees it die.
execute if entity @s[type=minecraft:mannequin] run function weapons:move/image/gone
execute unless entity @s[type=#weapons:projectile] run data remove entity @s Owner
execute unless entity @s[type=#weapons:projectile] run tp @s ~ -2000 ~
kill @s
