# Virtual health at 0: the player dies (weapons:health bypasses Resistance). After the respawn
# the full vanilla health counts as a full heal.
scoreboard players set @s weapons.hp 0
scoreboard players set @s weapons.health_seen 0
damage @s 1000000 weapons:health
