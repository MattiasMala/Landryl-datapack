execute unless function weapons:instance/from_hand run return 0
execute if data storage weapons:tmp model{kind: "armour", slot: "helmet"} run return run function weapons:admin/pick/enchantment/4/helmet
execute if data storage weapons:tmp model{kind: "armour", slot: "chestplate"} run return run function weapons:admin/pick/enchantment/4/chestplate
execute if data storage weapons:tmp model{kind: "armour", slot: "leggings"} run return run function weapons:admin/pick/enchantment/4/leggings
execute if data storage weapons:tmp model{kind: "armour", slot: "boots"} run return run function weapons:admin/pick/enchantment/4/boots
function weapons:admin/pick/enchantment/4/weapon
