execute if predicate weapons:sneaking if function weapons:move/telum/sneak run return 1
execute if score @s weapons.node.telum.full_draw matches 1.. if score @s weapons.held_for matches 2.. run return run function weapons:move/telum/draw
function weapons:move/telum/pick
