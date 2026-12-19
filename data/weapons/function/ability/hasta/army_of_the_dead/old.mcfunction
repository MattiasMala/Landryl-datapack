scoreboard players operation #age weapons.calc = #now weapons.calc
scoreboard players operation #age weapons.calc -= @s weapons.t.age
execute if score #age weapons.calc matches 201.. run kill @s
