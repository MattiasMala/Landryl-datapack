execute if predicate weapons:sprinting if score @s weapons.node.gravis.shoulder_check matches 1.. run return run function weapons:move/start/gravis_shoulder
execute if predicate weapons:sneaking if score @s weapons.node.gravis.planted_feet matches 1.. run return run function weapons:move/gravis/planted
scoreboard players add @s weapons.combo 1
scoreboard players operation #n weapons.calc = @s weapons.combo
scoreboard players set #t weapons.calc 3
scoreboard players operation #n weapons.calc %= #t weapons.calc
execute if score #n weapons.calc matches 0 if score @s weapons.node.gravis.overhead_smash matches 1.. if score @s weapons.node.gravis.backswing matches 1.. run return run function weapons:move/start/gravis_smash_back
execute if score #n weapons.calc matches 0 if score @s weapons.node.gravis.overhead_smash matches 1.. run return run function weapons:move/start/gravis_smash
execute if score @s weapons.node.gravis.ground_pound matches 1.. if score @s weapons.node.gravis.backswing matches 1.. run return run function weapons:move/start/gravis_pound_back
execute if score @s weapons.node.gravis.ground_pound matches 1.. run return run function weapons:move/start/gravis_pound
execute if score @s weapons.node.gravis.backswing matches 1.. run return run function weapons:move/start/gravis_swing_back
return run function weapons:move/start/gravis_swing
