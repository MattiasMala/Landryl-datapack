data modify storage weapons:tmp enchantment_group set from storage weapons:db empty_enchantment
data modify storage weapons:tmp level_group set from storage weapons:db enchant_levels[0]
execute if data storage weapons:tmp current.id run function weapons:enchantment/lookup with storage weapons:tmp current
