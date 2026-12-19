data modify storage weapons:tmp self set from entity @s
scoreboard players set #changed weapons.calc 0
execute store result score #uid weapons.calc run data get storage weapons:tmp self.SelectedItem.components."minecraft:custom_data".weapon.uid
execute if data storage weapons:tmp self.SelectedItem.components."minecraft:custom_data".weapon unless score #uid weapons.calc matches 1000001.. run function weapons:instance/renumber/weapon.mainhand
execute store result score #uid.head weapons.calc run data get storage weapons:tmp self.equipment.head.components."minecraft:custom_data".weapon.uid
execute if data storage weapons:tmp self.equipment.head.components."minecraft:custom_data".weapon unless score #uid.head weapons.calc matches 1000001.. run function weapons:instance/renumber/armor.head
execute store result score #uid.chest weapons.calc run data get storage weapons:tmp self.equipment.chest.components."minecraft:custom_data".weapon.uid
execute if data storage weapons:tmp self.equipment.chest.components."minecraft:custom_data".weapon unless score #uid.chest weapons.calc matches 1000001.. run function weapons:instance/renumber/armor.chest
execute store result score #uid.legs weapons.calc run data get storage weapons:tmp self.equipment.legs.components."minecraft:custom_data".weapon.uid
execute if data storage weapons:tmp self.equipment.legs.components."minecraft:custom_data".weapon unless score #uid.legs weapons.calc matches 1000001.. run function weapons:instance/renumber/armor.legs
execute store result score #uid.feet weapons.calc run data get storage weapons:tmp self.equipment.feet.components."minecraft:custom_data".weapon.uid
execute if data storage weapons:tmp self.equipment.feet.components."minecraft:custom_data".weapon unless score #uid.feet weapons.calc matches 1000001.. run function weapons:instance/renumber/armor.feet
execute unless score @s weapons.held_uid = #uid weapons.calc run scoreboard players set #changed weapons.calc 1
execute unless score @s weapons.held_uid = #uid weapons.calc run function weapons:move/cancel
execute unless score @s weapons.uid.head = #uid.head weapons.calc run scoreboard players set #changed weapons.calc 1
execute unless score @s weapons.uid.chest = #uid.chest weapons.calc run scoreboard players set #changed weapons.calc 1
execute unless score @s weapons.uid.legs = #uid.legs weapons.calc run scoreboard players set #changed weapons.calc 1
execute unless score @s weapons.uid.feet = #uid.feet weapons.calc run scoreboard players set #changed weapons.calc 1
execute if score #changed weapons.calc matches 1 run function weapons:player/recompute
execute if score #changed weapons.calc matches 1 run function weapons:loadout/weapon
