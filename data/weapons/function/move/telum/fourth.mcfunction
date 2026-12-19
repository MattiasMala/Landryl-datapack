scoreboard players operation #n weapons.calc = @s weapons.combo
scoreboard players set #t weapons.calc 4
scoreboard players operation #n weapons.calc %= #t weapons.calc
execute if score #n weapons.calc matches 0 if score @s weapons.node.telum.pack_volley matches 1.. run scoreboard players set #m.flag weapons.calc 1
