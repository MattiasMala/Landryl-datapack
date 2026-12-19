execute unless score @s weapons.node.acies.finishing_flourish matches 1.. unless score @s weapons.node.acies.vanishing_strike matches 1.. run return 0
scoreboard players set @s weapons.streak 0
execute if score @s weapons.node.acies.vanishing_strike matches 1.. run function weapons:move/acies/vanish
execute if score @s weapons.node.acies.finishing_flourish matches 1.. run return run function weapons:move/start/acies_flourish
return run function weapons:move/start/acies_stab
