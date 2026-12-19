data modify storage weapons:tmp panel.id set from storage weapons:tmp instance.enchantments[4].id
execute store result score #level weapons.calc run data get storage weapons:tmp instance.enchantments[4].level
function weapons:admin/levels
function weapons:admin/line/enchantment with storage weapons:tmp panel
