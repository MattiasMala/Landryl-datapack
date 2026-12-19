# Enchantment slot in storage weapons:tmp current → enchantment_group (icon + label on the
# diamond) and level_group (level under it). Both have zero width; see Tables in landryl/weapon.py.
data modify storage weapons:tmp enchantment_group set from storage weapons:db empty_enchantment
data modify storage weapons:tmp level_group set from storage weapons:db enchant_levels[0]
execute if data storage weapons:tmp current.id run function weapons:enchantment/lookup with storage weapons:tmp current
