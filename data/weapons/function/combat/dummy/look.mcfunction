tag @s add weapons.looker
scoreboard players set #step weapons.calc 0
execute anchored eyes positioned ^ ^ ^ run function weapons:combat/dummy/ray
tag @s remove weapons.looker
