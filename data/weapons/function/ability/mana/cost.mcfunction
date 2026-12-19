scoreboard players operation #mana.least weapons.calc = #mana_cost weapons.calc
scoreboard players set #t weapons.calc 30
scoreboard players operation #mana.least weapons.calc *= #t weapons.calc
scoreboard players operation #mana.least weapons.calc /= #hundred weapons.calc
scoreboard players set #t weapons.calc 100
scoreboard players operation #t weapons.calc += @s weapons.id.spellCost
scoreboard players operation #mana_cost weapons.calc *= #t weapons.calc
scoreboard players operation #mana_cost weapons.calc /= #hundred weapons.calc
execute if score #mana_cost weapons.calc < #mana.least weapons.calc run scoreboard players operation #mana_cost weapons.calc = #mana.least weapons.calc
function weapons:ability/mana
