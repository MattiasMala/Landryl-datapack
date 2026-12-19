# As an entity without an id: gives the next one (weapons.eid), by which a player remembers
# the enemy of the last stabs.
scoreboard players add #eid weapons.calc 1
scoreboard players operation @s weapons.eid = #eid weapons.calc
