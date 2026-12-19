execute if predicate weapons:sneaking if score @s weapons.node.acies.coup_de_grace matches 1.. run return run function weapons:move/acies/heavy
execute if predicate weapons:sprinting if score @s weapons.node.acies.slide_cut matches 1.. if function weapons:move/acies/in_reach run return run function weapons:move/start/acies_slide
scoreboard players add @s weapons.combo 1
execute if score @s weapons.streak matches 3.. if function weapons:move/acies/fourth run return 1
scoreboard players operation #n weapons.calc = @s weapons.combo
scoreboard players set #t weapons.calc 3
scoreboard players operation #n weapons.calc %= #t weapons.calc
execute if score #n weapons.calc matches 0 if score @s weapons.node.acies.twin_fangs matches 1.. run return run function weapons:move/start/acies_twin
scoreboard players operation #n weapons.calc = @s weapons.combo
scoreboard players set #t weapons.calc 2
scoreboard players operation #n weapons.calc %= #t weapons.calc
execute if score #n weapons.calc matches 0 run return run function weapons:move/start/acies_stab_left
function weapons:move/start/acies_stab
