scoreboard players set @s weapons.msteal_t 60
scoreboard players operation #gain weapons.calc = @s weapons.id.manaSteal
scoreboard players operation #gain weapons.calc *= #thousand weapons.calc
function weapons:ability/mana/give
