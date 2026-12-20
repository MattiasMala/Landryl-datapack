# /function weapons:stat/set {slot: 1, stat: "max_mana"}
# Rolls a substat and puts it into a substat slot of the held weapon: any substat of the catalog,
# in the range its definition gives it or in its starting range (landryl/weapon.py SOLIS_RANGES).
# Roll rules of a piece: one element Damage % (of any element), one raw Damage per element;
# other substats can repeat. Apex substats are fixed.
# /function weapons:info lists the stats the held weapon can have.
execute unless function weapons:instance/from_hand run return run tellraw @s {text: "Hold a weapon or armour piece of this pack.", color: "red"}
execute if data storage weapons:tmp model{fixed: 1b} run return run tellraw @s {text: "Apex substats are fixed.", color: "red"}
$data modify storage weapons:tmp args set value {slot: $(slot), stat: "$(stat)"}
execute store result score #count weapons.calc run data get storage weapons:tmp instance.stats
execute unless function weapons:slot/index run return 0
$execute unless data storage weapons:tmp model.stats.$(stat) run return run tellraw @s {text: "This weapon can't have the stat $(stat).", color: "red"}
function weapons:stat/write_empty with storage weapons:tmp args
$execute if data storage weapons:tmp model.stats.$(stat){limit: "raw"} if data storage weapons:tmp instance.stats[{key: "$(stat)"}] run return run tellraw @s [{text: "Only one raw ", color: "red"}, {nbt: "model.stats.$(stat).name", storage: "weapons:tmp", interpret: true}, " per item."]
function weapons:stat/element_count with storage weapons:tmp instance
$execute if data storage weapons:tmp model.stats.$(stat){limit: "element"} if score #element_count weapons.calc matches 1.. run return run tellraw @s {text: "Only one element Damage % per item.", color: "red"}
$data modify storage weapons:tmp range set from storage weapons:tmp model.stats.$(stat)
function weapons:stat/roll with storage weapons:tmp range
function weapons:stat/write with storage weapons:tmp args
# to_hand rewrites weapons:tmp args (tooltip texts): the rolled value is kept apart
data modify storage weapons:tmp rolled set from storage weapons:tmp args.roll
function weapons:instance/to_hand
$tellraw @s [{text: "Slot $(slot): ", color: "green"}, {nbt: "model.stats.$(stat).name", storage: "weapons:tmp", interpret: true}, " ", {nbt: "rolled", storage: "weapons:tmp"}]
