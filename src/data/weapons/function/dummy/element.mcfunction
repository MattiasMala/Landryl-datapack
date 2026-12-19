# /function weapons:dummy/element {element: "water"}: the nearest training dummy (within 32
# blocks) becomes an enemy of that element, for the element wheel (weapons:combat/hit);
# "none" makes it neutral again. Any mob can get an element the same way: the tag
# weapons.element.<earth|thunder|water|fire|air>.
$data modify storage weapons:tmp args set value {element: "$(element)", name: "-"}
execute if data storage weapons:tmp args{element: "earth"} run data modify storage weapons:tmp args.name set value " (Earth)"
execute if data storage weapons:tmp args{element: "thunder"} run data modify storage weapons:tmp args.name set value " (Thunder)"
execute if data storage weapons:tmp args{element: "water"} run data modify storage weapons:tmp args.name set value " (Water)"
execute if data storage weapons:tmp args{element: "fire"} run data modify storage weapons:tmp args.name set value " (Fire)"
execute if data storage weapons:tmp args{element: "air"} run data modify storage weapons:tmp args.name set value " (Air)"
execute if data storage weapons:tmp args{element: "none"} run data modify storage weapons:tmp args.name set value ""
execute if data storage weapons:tmp args{name: "-"} run return run tellraw @s {text: "Element: earth, thunder, water, fire, air or none.", color: "red"}
execute unless entity @e[type=armor_stand, tag=weapons.dummy, distance=..32] run return run tellraw @s {text: "No training dummy within 32 blocks.", color: "red"}
execute as @e[type=armor_stand, tag=weapons.dummy, distance=..32, sort=nearest, limit=1] run function weapons:dummy/set_element with storage weapons:tmp args
$tellraw @s {text: "Training dummy element: $(element).", color: "green"}
