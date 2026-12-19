# /function weapons:enchantment/set {slot: 1, enchantment: "sharpness", level: 3}
# Puts an enchantment into one of the 5 diamond slots of the held weapon.
from landryl.weapon import MAX_LEVEL

execute unless function weapons:instance/from_hand run return run tellraw @s {text: "Hold a weapon or armour piece of this pack.", color: "red"}
$data modify storage weapons:tmp args set value {slot: $(slot), level: $(level), enchantment: "$(enchantment)"}
execute store result score #count weapons.calc run data get storage weapons:tmp instance.enchantments
execute unless function weapons:slot/index run return 0
$execute unless data storage weapons:db enchantments.$(enchantment) run return run tellraw @s {text: "Unknown enchantment: $(enchantment)", color: "red"}
execute store result score #level weapons.calc run data get storage weapons:tmp args.level
execute unless score #level weapons.calc matches (1)..(MAX_LEVEL) run return run tellraw @s {text: "The level must be between 1 and 10.", color: "red"}
function weapons:enchantment/write_empty with storage weapons:tmp args
$execute if data storage weapons:tmp instance.enchantments[{id: "$(enchantment)"}] run return run tellraw @s {text: "$(enchantment) is already in another slot.", color: "red"}
function weapons:enchantment/write with storage weapons:tmp args
function weapons:instance/to_hand
$tellraw @s {text: "Slot $(slot): $(enchantment) $(level)", color: "green"}
