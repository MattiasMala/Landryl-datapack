scoreboard players operation #wild.owner weapons.calc = @s weapons.pid
execute as @e[tag=weapons.wild_ally] if score @s weapons.t.owner = #wild.owner weapons.calc run tag @s add weapons.pack
