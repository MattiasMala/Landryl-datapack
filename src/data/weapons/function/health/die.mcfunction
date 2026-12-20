# Virtual health at 0: the player dies (weapons:health bypasses Resistance). After the respawn
# the health is full (weapons:health/respawn, from weapons:health/player).
scoreboard players set @s weapons.hp 0
scoreboard players set @s weapons.health_seen 0
damage @s 1000000 weapons:health
