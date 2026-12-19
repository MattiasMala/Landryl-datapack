execute if score #p.home weapons.calc matches 1.. run return 0
scoreboard players operation #p.curve weapons.calc = @s weapons.id.spellHoming
execute if score #p.curve weapons.calc matches ..-1 run scoreboard players set #p.curve weapons.calc 0
execute if score #p.curve weapons.calc matches 101.. run scoreboard players set #p.curve weapons.calc 100
