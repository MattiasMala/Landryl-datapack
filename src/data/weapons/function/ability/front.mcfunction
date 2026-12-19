# As a player who was just hit: 1 when the hit came from the front half (not a fall).
execute if score @s weapons.hit.fall matches 1.. run return 0
execute rotated ~ 0 positioned ^ ^ ^1000 on attacker if entity @s[distance=..1000] run return 1
return 0
