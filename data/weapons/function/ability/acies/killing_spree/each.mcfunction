scoreboard players operation #t weapons.calc = @s weapons.a.spree
scoreboard players set #n weapons.calc 6
scoreboard players operation #t weapons.calc %= #n weapons.calc
execute unless score #t weapons.calc matches 0 run return 0
scoreboard players operation #me weapons.calc = @s weapons.pid
function weapons:ability/acies/killing_spree/pick
tag @e[tag=weapons.unway] remove weapons.unway
