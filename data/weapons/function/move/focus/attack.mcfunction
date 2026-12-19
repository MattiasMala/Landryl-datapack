execute if predicate weapons:sneaking if score @s weapons.node.focus.arcane_barrage matches 1.. if score @s weapons.barrage matches 1.. run return run function weapons:move/start/focus_barrage
execute if function weapons:move/focus/beams run return run function weapons:move/focus/beam_start
execute if score @s weapons.node.focus.charged_bolt matches 1.. if score @s weapons.held_for matches 2.. run return run function weapons:move/focus/gather
function weapons:move/focus/pick
