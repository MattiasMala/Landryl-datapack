# As a player whose move just started another one: the first tick of the new move.
scoreboard players set #began weapons.calc 0
data modify storage weapons:tmp lead.yaw set value 0.0f
data modify storage weapons:tmp lead.pitch set value 0.0f
function weapons:move/dispatch
