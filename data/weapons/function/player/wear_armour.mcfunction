function weapons:instance/load_model with storage weapons:tmp instance
execute unless data storage weapons:tmp model{kind: "armour"} run return 0
execute unless function weapons:player/apex run return 0
function weapons:instance/compute with storage weapons:tmp instance
function weapons:instance/identifications with storage weapons:tmp instance
execute store result score #value weapons.calc run data get storage weapons:tmp model.health
scoreboard players operation @s weapons.armour_health += #value weapons.calc
execute if data storage weapons:tmp model{fixed: 1b} run function weapons:player/wear_armour/nested_execute_0
execute if data storage weapons:tmp model{fixed: 0b} run function weapons:player/wear_armour/nested_execute_1
execute store result score #value weapons.calc run data get storage weapons:tmp instance.enchantments[{id: "protection"}].level
scoreboard players operation @s weapons.protection.protection += #value weapons.calc
execute store result score #value weapons.calc run data get storage weapons:tmp instance.enchantments[{id: "fire_protection"}].level
scoreboard players operation @s weapons.protection.fire_protection += #value weapons.calc
execute store result score #value weapons.calc run data get storage weapons:tmp instance.enchantments[{id: "blast_protection"}].level
scoreboard players operation @s weapons.protection.blast_protection += #value weapons.calc
execute store result score #value weapons.calc run data get storage weapons:tmp instance.enchantments[{id: "projectile_protection"}].level
scoreboard players operation @s weapons.protection.projectile_protection += #value weapons.calc
execute store result score #value weapons.calc run data get storage weapons:tmp instance.enchantments[{id: "feather_falling"}].level
scoreboard players operation @s weapons.protection.feather_falling += #value weapons.calc
function weapons:instance/defaults
data modify storage weapons:tmp piece set from storage weapons:tmp instance.element
function weapons:player/piece
