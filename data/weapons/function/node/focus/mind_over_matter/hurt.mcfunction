execute unless score @s weapons.attack matches 1 run return 0
execute unless score @s weapons.a.mana_per_hp matches 1.. run return 0
execute unless score @s weapons.mana matches 1.. run return 0
scoreboard players operation #mom.share weapons.calc = #damage weapons.calc
scoreboard players set #t weapons.calc 30
scoreboard players operation #mom.share weapons.calc *= #t weapons.calc
scoreboard players operation #mom.share weapons.calc /= #hundred weapons.calc
scoreboard players operation #mom.pay weapons.calc = #mom.share weapons.calc
scoreboard players operation #mom.pay weapons.calc *= @s weapons.a.mana_per_hp
execute if score @s weapons.mana < #mom.pay weapons.calc run return run function weapons:node/focus/mind_over_matter/drain
scoreboard players operation @s weapons.mana -= #mom.pay weapons.calc
scoreboard players operation #damage weapons.calc -= #mom.share weapons.calc
