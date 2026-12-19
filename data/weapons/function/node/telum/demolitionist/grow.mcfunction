scoreboard players operation #demo weapons.calc = @s weapons.id.spellRange
scoreboard players set #t weapons.calc 40
scoreboard players operation #demo weapons.calc *= #t weapons.calc
scoreboard players operation #demo weapons.calc /= #hundred weapons.calc
scoreboard players add #demo weapons.calc 40
scoreboard players operation @s weapons.range_more += #demo weapons.calc
execute unless score @s weapons.a.demolitionist_added matches -2147483648.. run scoreboard players set @s weapons.a.demolitionist_added 0
scoreboard players operation @s weapons.a.demolitionist_added += #demo weapons.calc
