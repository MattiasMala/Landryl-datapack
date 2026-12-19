function weapons:ability/acies/shadow_double/mark_image
execute if score @s weapons.node.acies.footwork matches 1.. run function weapons:node/acies/footwork/empower
execute if score @s weapons.a.back_to_the_wall_on matches 1.. run function weapons:node/acies/back_to_the_wall/empower
execute if score @s weapons.node.acies.lurker matches 1.. run function weapons:node/acies/lurker/empower
execute if score @s weapons.node.focus.pyre matches 1.. run function weapons:node/focus/pyre/payload
execute if score @s weapons.node.gladius.unstoppable_force matches 1.. run function weapons:node/gladius/unstoppable_force/payload
function weapons:node/gladius/deflecting_wind/payload
execute if score @s weapons.a.momentum matches 1.. run function weapons:node/gladius/momentum/payload
execute if score @s weapons.node.gladius.eye_of_the_storm matches 1.. run function weapons:node/gladius/eye_of_the_storm/payload
execute if score @s weapons.node.gravis.death_wish matches 1.. run function weapons:node/gravis/death_wish/rage
execute if score @s weapons.node.gravis.living_fortress matches 1.. run function weapons:node/gravis/living_fortress/restrain
function weapons:node/telum/clear_line/payload
function weapons:node/telum/pets/sort
execute if score @s weapons.node.telum.kinship matches 1.. run function weapons:node/telum/kinship/more
