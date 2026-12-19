data modify storage weapons:tmp args set value {sign: "+", unit: ""}
data modify storage weapons:tmp args.value set from storage weapons:tmp skill_points
function weapons:text/number with storage weapons:tmp args
scoreboard players set #free weapons.calc 108
data modify storage weapons:tmp color set value "#83F7C6"
function weapons:text/align_right
data modify storage weapons:tmp line.extra insert 0 value {text: "Intelligence", font: "minecraft:language/landryl", color: "white"}
