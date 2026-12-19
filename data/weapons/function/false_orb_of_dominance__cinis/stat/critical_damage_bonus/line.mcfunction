execute store result score #value weapons.calc run data get storage weapons:tmp current.roll
data modify storage weapons:tmp args set value {sign: "+", unit: "%"}
execute if score #value weapons.calc matches ..-1 run data modify storage weapons:tmp args.sign set value ""
execute store result storage weapons:tmp args.value int 1 run scoreboard players get #value weapons.calc
function weapons:text/number with storage weapons:tmp args
scoreboard players set #free weapons.calc 67
data modify storage weapons:tmp color set value "#83F7C6"
function weapons:text/align_right
data modify storage weapons:tmp line.extra insert 0 value {text: "Critical Damage Bonus", font: "minecraft:language/landryl", color: "white"}
