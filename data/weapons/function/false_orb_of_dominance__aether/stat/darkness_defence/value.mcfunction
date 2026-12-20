execute store result score #value weapons.calc run data get storage weapons:tmp current.roll
execute store result score #sum weapons.calc run data get storage weapons:tmp effective.darkness_defence
scoreboard players operation #sum weapons.calc += #value weapons.calc
execute store result storage weapons:tmp effective.darkness_defence int 1 run scoreboard players get #sum weapons.calc
