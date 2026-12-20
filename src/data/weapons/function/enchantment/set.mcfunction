# /function weapons:enchantment/set {slot: 1, enchantment: "sharpness", level: 3}
# Puts an enchantment into one of the 5 diamond slots of the held weapon.
from landryl.weapon import MAX_LEVEL

execute unless function weapons:instance/from_hand run return run tellraw @s {text: "Hold a weapon or armour piece of this pack.", color: "red"}
$data modify storage weapons:tmp args set value {slot: $(slot), level: $(level), enchantment: "$(enchantment)"}
execute store result score #count weapons.calc run data get storage weapons:tmp instance.enchantments
execute unless function weapons:slot/index run return 0
$execute unless data storage weapons:db enchantments.$(enchantment) run return run tellraw @s {text: "Unknown enchantment: $(enchantment)", color: "red"}
data modify storage weapons:tmp args.kind set value "weapon"
execute if data storage weapons:tmp model{kind: "armour"} run data modify storage weapons:tmp args.kind set from storage weapons:tmp model.slot
function weapons:enchantment/acts with storage weapons:tmp args
$execute unless score #acts weapons.calc matches 1 run return run tellraw @s {text: "$(enchantment) does nothing on this item: a weapon takes the enchantments the pack reads, an armour piece the protections and what the game makes act where it is worn.", color: "red"}
execute store result score #level weapons.calc run data get storage weapons:tmp args.level
execute unless score #level weapons.calc matches (1)..(MAX_LEVEL) run return run tellraw @s {text: "The level must be between 1 and 10.", color: "red"}
function weapons:enchantment/write_empty with storage weapons:tmp args
$execute if data storage weapons:tmp instance.enchantments[{id: "$(enchantment)"}] run return run tellraw @s {text: "$(enchantment) is already in another slot.", color: "red"}
function weapons:enchantment/write with storage weapons:tmp args
function weapons:instance/to_hand
$tellraw @s {text: "Slot $(slot): $(enchantment) $(level)", color: "green"}

# #acts: 1 when the enchantment of the arguments does something on an item of their kind
# ("weapon", or the slot of an armour piece: storage weapons:db acting)
function weapons:enchantment/acts:
    scoreboard players set #acts weapons.calc 0
    $execute if data storage weapons:db acting.$(kind).$(enchantment) run scoreboard players set #acts weapons.calc 1
