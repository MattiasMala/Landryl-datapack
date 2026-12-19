scoreboard players operation #amount weapons.calc = #hit_damage weapons.calc
scoreboard players operation #dealt weapons.calc = #hit_damage weapons.calc
function weapons:combat/dummy/record
scoreboard players operation @s weapons.dummy.hit = #hit_damage weapons.calc
scoreboard players operation @s weapons.dummy.crit = #hit_crit weapons.calc
scoreboard players operation @s weapons.dummy.interval = #p.interval weapons.calc
