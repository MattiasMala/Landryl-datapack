tag @s add weapons.quench_stone
execute store result score @s weapons.t.age run time query gametime
scoreboard players operation @s weapons.t.owner = #quench.owner weapons.calc
