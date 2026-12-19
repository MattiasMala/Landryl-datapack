# Macro {element, name}, as a training dummy: its element tag and its name.
tag @s remove weapons.element.earth
tag @s remove weapons.element.thunder
tag @s remove weapons.element.water
tag @s remove weapons.element.fire
tag @s remove weapons.element.air
$tag @s add weapons.element.$(element)
tag @s remove weapons.element.none
$data modify entity @s CustomName set value {text: "Training Dummy$(name)", color: "gold"}
