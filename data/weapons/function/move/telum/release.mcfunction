function weapons:move/defaults
scoreboard players operation #m.factor weapons.calc = @s weapons.charge
scoreboard players set #t weapons.calc 1000
scoreboard players operation #m.factor weapons.calc *= #t weapons.calc
scoreboard players set #t weapons.calc 30
scoreboard players operation #m.factor weapons.calc /= #t weapons.calc
scoreboard players add #m.factor weapons.calc 1000
execute if score @s weapons.charge matches 30.. run scoreboard players set #m.level weapons.calc 1
scoreboard players set @s weapons.charge 0
function weapons:move/telum/pick
