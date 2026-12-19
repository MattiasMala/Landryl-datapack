data remove storage weapons:tmp instance
execute unless items entity @s weapon.mainhand *[minecraft:custom_data~{weapon: {}}] run return fail
data modify storage weapons:tmp instance set from entity @s SelectedItem.components."minecraft:custom_data".weapon
function weapons:instance/load_model with storage weapons:tmp instance
function weapons:instance/defaults
return 1
