execute unless score @s weapons.a.demolitionist_added matches 1.. run return 0
scoreboard players operation @s weapons.range_more -= @s weapons.a.demolitionist_added
scoreboard players set @s weapons.a.demolitionist_added 0
