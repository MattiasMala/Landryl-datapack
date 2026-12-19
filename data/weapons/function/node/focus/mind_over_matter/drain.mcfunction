scoreboard players operation #mom.pay weapons.calc = @s weapons.mana
scoreboard players operation #mom.pay weapons.calc /= @s weapons.a.mana_per_hp
scoreboard players operation #damage weapons.calc -= #mom.pay weapons.calc
scoreboard players operation #mom.pay weapons.calc *= @s weapons.a.mana_per_hp
scoreboard players operation @s weapons.mana -= #mom.pay weapons.calc
