execute unless score @s weapons.attack matches 5 run return 0
scoreboard players operation #slam.f weapons.calc = #s.factor weapons.calc
scoreboard players operation #slam.eff weapons.calc = #slam.r weapons.calc
execute if score @s weapons.node.gravis.tectonic_shift matches 1.. run function weapons:node/gravis/slam/grown
execute if score @s weapons.node.gravis.aftershock matches 1.. run function weapons:node/gravis/aftershock/leave
execute if score @s weapons.node.gravis.rubble matches 1.. run function weapons:node/gravis/rubble/throw
execute if score @s weapons.node.gravis.totemic_link matches 1.. unless score #slam.n weapons.calc matches 3 run function weapons:node/gravis/totemic_link/echo
execute if score @s weapons.node.gravis.conductive matches 1.. if score #slam.n weapons.calc matches 5 run function weapons:node/gravis/conductive/run
