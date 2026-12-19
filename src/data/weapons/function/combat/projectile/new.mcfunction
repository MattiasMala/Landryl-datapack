# As the new projectile (a marker, or an item display for one that is seen: weapons:abilities
# shot; rotation = the direction it leaves in): stores what the hit carries, its number
# (weapons.p.serial) and that it has not flown yet (weapons.p.steps).
from landryl.combat import PROJECTILE_PARAMS

tp @s ~ ~ ~ ~ ~
tag @s add weapons.projectile
for param in PROJECTILE_PARAMS:
    scoreboard players operation @s f"weapons.p.{param}" = f"#p.{param}" weapons.calc
scoreboard players add #serial weapons.calc 1
scoreboard players operation @s weapons.p.serial = #serial weapons.calc
scoreboard players set @s weapons.p.steps 0
