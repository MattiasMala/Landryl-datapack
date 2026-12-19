# The number of a new copy, in #last_uid. Nothing else writes #last_uid: it counts the copies
# made, starting above UID_BASE (landryl/weapon.py).
from landryl.weapon import UID_BASE

execute unless score #last_uid weapons.calc matches (UID_BASE).. run scoreboard players set #last_uid weapons.calc UID_BASE
scoreboard players add #last_uid weapons.calc 1
