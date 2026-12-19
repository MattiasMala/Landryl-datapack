# /function weapons:enchantment/clear {slot: 1}: empties an enchantment slot of the held weapon.
execute unless function weapons:instance/from_hand run return run tellraw @s {text: "Hold a weapon or armour piece of this pack.", color: "red"}
$data modify storage weapons:tmp args set value {slot: $(slot)}
execute store result score #count weapons.calc run data get storage weapons:tmp instance.enchantments
execute unless function weapons:slot/index run return 0
function weapons:enchantment/write_empty with storage weapons:tmp args
function weapons:instance/to_hand
$tellraw @s {text: "Enchantment slot $(slot) emptied.", color: "green"}
