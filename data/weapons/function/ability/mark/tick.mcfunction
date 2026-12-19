scoreboard players set #marked weapons.calc 0
execute if score @s weapons.a.sentenced matches 1.. run function weapons:ability/mark/run/weapons.a.sentenced
execute if score @s weapons.a.night matches 1.. run function weapons:ability/mark/run/weapons.a.night
execute if score @s weapons.a.d_sentenced matches 1.. run function weapons:ability/mark/run/weapons.a.d_sentenced
execute if score @s weapons.a.pinned_probe matches 1.. run function weapons:ability/mark/run/weapons.a.pinned_probe
execute if score @s weapons.a.pinned_hold matches 1.. run function weapons:ability/mark/run/weapons.a.pinned_hold
execute if score @s weapons.a.pinned_crit matches 1.. run function weapons:ability/mark/run/weapons.a.pinned_crit
execute if score @s weapons.a.burning matches 1.. run function weapons:ability/mark/run/weapons.a.burning
execute if score @s weapons.a.sundered matches 1.. run function weapons:ability/mark/run/weapons.a.sundered
execute if score @s weapons.a.judged matches 1.. run function weapons:ability/mark/run/weapons.a.judged
execute if score @s weapons.a.aloft matches 1.. run function weapons:ability/mark/run/weapons.a.aloft
execute if score @s weapons.a.collision_watch matches 1.. run function weapons:ability/mark/run/weapons.a.collision_watch
execute if score @s weapons.a.challenged matches 1.. run function weapons:ability/mark/run/weapons.a.challenged
execute if score @s weapons.a.collateral.flung matches 1.. run function weapons:ability/mark/run/weapons.a.collateral.flung
execute if score @s weapons.a.rubble_crash matches 1.. run function weapons:ability/mark/run/weapons.a.rubble_crash
execute if score @s weapons.a.infield matches 1.. run function weapons:ability/mark/run/weapons.a.infield
execute if score @s weapons.a.gripped matches 1.. run function weapons:ability/mark/run/weapons.a.gripped
execute if score @s weapons.a.ledge matches 1.. run function weapons:ability/mark/run/weapons.a.ledge
execute if score @s weapons.a.soaked_arc matches 1.. run function weapons:ability/mark/run/weapons.a.soaked_arc
execute if score @s weapons.a.sniped matches 1.. run function weapons:ability/mark/run/weapons.a.sniped
execute if score @s weapons.a.harried matches 1.. run function weapons:ability/mark/run/weapons.a.harried
execute if score @s weapons.a.tracked matches 1.. run function weapons:ability/mark/run/weapons.a.tracked
execute if score @s weapons.a.wild matches 1.. run function weapons:ability/mark/run/weapons.a.wild
execute if score #marked weapons.calc matches 0 run tag @s remove weapons.marked
