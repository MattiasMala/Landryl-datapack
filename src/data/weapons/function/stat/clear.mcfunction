# /function weapons:stat/clear {slot: 1}: empties a substat slot of the held weapon.
execute unless function weapons:instance/from_hand run return run tellraw @s {text: "Hold a weapon or armour piece of this pack.", color: "red"}
execute if data storage weapons:tmp model{fixed: 1b} run return run tellraw @s {text: "Apex substats are fixed.", color: "red"}
$data modify storage weapons:tmp args set value {slot: $(slot)}
execute store result score #count weapons.calc run data get storage weapons:tmp instance.stats
execute unless function weapons:slot/index run return 0
function weapons:stat/write_empty with storage weapons:tmp args
function weapons:instance/to_hand
$tellraw @s {text: "Substat slot $(slot) emptied.", color: "green"}
