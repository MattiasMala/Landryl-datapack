data modify storage weapons:tmp real_enchantments set value {}
execute if data storage weapons:tmp instance.enchantments[0].id run function weapons:instance/real_enchantment with storage weapons:tmp instance.enchantments[0]
execute if data storage weapons:tmp instance.enchantments[1].id run function weapons:instance/real_enchantment with storage weapons:tmp instance.enchantments[1]
execute if data storage weapons:tmp instance.enchantments[2].id run function weapons:instance/real_enchantment with storage weapons:tmp instance.enchantments[2]
execute if data storage weapons:tmp instance.enchantments[3].id run function weapons:instance/real_enchantment with storage weapons:tmp instance.enchantments[3]
execute if data storage weapons:tmp instance.enchantments[4].id run function weapons:instance/real_enchantment with storage weapons:tmp instance.enchantments[4]
item modify entity @s weapon.mainhand weapons:instance/enchantments
