tag @e[tag=weapons.sentenced] add weapons.target
scoreboard players set #s.factor weapons.calc 0
scoreboard players operation #s.add weapons.calc = #sentence weapons.calc
function weapons:combat/strike
