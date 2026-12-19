# As a projectile: one move forward, then the checks at the new position.
# Returns 1 when the projectile hit something (and is gone).
from landryl.combat import PROJECTILE_STEP

tp @s ^ ^ ^PROJECTILE_STEP
execute at @s run return run function weapons:combat/projectile/check
