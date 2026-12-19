# As what flies or reaches to an enemy (a projectile that seeks it, a length of a chain), at
# the point it aims from, the enemy tagged weapons.sought: it is put at that point, turned to
# the chest of the enemy.
# - An enemy no taller than a block: its eyes (they are in its body).
# - A taller one: the point CHEST_DROP blocks under its eyes. The game turns something to the
#   feet or to the eyes of an entity only; so the turn is taken at that point, as the enemy,
#   looking at what aims, and reversed.
from landryl.combat import CHEST_DROP

CHEST_DOWN = -CHEST_DROP
tp @s ~ ~ ~ facing entity @e[tag=weapons.sought, limit=1] eyes
tag @s add weapons.aiming
execute as @e[tag=weapons.sought, limit=1] at @s positioned ~-0.5 ~1 ~-0.5 if entity @s[dx=0, dy=0, dz=0] at @s anchored eyes positioned ^ ^ ^ positioned ~ ~CHEST_DOWN ~ facing entity @e[tag=weapons.aiming, limit=1] feet facing ^ ^ ^-1 positioned as @e[tag=weapons.aiming, limit=1] run tp @e[tag=weapons.aiming, limit=1] ~ ~ ~ ~ ~
tag @s remove weapons.aiming
