tag @s add weapons.stripping
execute if items entity @s weapon.mainhand * summon minecraft:item run item replace entity @s contents from entity @e[type=minecraft:armor_stand, tag=weapons.stripping, limit=1] weapon.mainhand
item replace entity @s weapon.mainhand with minecraft:air
execute if items entity @s weapon.offhand * summon minecraft:item run item replace entity @s contents from entity @e[type=minecraft:armor_stand, tag=weapons.stripping, limit=1] weapon.offhand
item replace entity @s weapon.offhand with minecraft:air
execute if items entity @s armor.head * summon minecraft:item run item replace entity @s contents from entity @e[type=minecraft:armor_stand, tag=weapons.stripping, limit=1] armor.head
item replace entity @s armor.head with minecraft:air
execute if items entity @s armor.chest * summon minecraft:item run item replace entity @s contents from entity @e[type=minecraft:armor_stand, tag=weapons.stripping, limit=1] armor.chest
item replace entity @s armor.chest with minecraft:air
execute if items entity @s armor.legs * summon minecraft:item run item replace entity @s contents from entity @e[type=minecraft:armor_stand, tag=weapons.stripping, limit=1] armor.legs
item replace entity @s armor.legs with minecraft:air
execute if items entity @s armor.feet * summon minecraft:item run item replace entity @s contents from entity @e[type=minecraft:armor_stand, tag=weapons.stripping, limit=1] armor.feet
item replace entity @s armor.feet with minecraft:air
tag @s remove weapons.stripping
data merge entity @s {ShowArms: 0b, DisabledSlots: 4144959}
tag @s add weapons.dummy.bare
