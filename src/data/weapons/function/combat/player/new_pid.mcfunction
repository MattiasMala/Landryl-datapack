# As a player without an id: gives the next one (weapons.pid), used to link projectiles,
# click boxes and displays to their owner. Nothing else writes #pid: it counts the ids given.
scoreboard players add #pid weapons.calc 1
scoreboard players operation @s weapons.pid = #pid weapons.calc
