$scoreboard players set #level weapons.calc $(level)
execute unless score #level weapons.calc matches 1..100 run return run tellraw @s {text: "The level goes from 1 to 100.", color: "red"}
scoreboard players operation @s weapons.player_level = #level weapons.calc
scoreboard players set @s weapons.held_uid -1
$tellraw @s {text: "Player level $(level).", color: "green"}
