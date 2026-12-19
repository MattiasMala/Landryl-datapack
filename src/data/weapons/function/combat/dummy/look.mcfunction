# As a player near a training dummy: follows the view line (up to 32 blocks, stopping at solid
# blocks); on a dummy the action bar shows its numbers.
tag @s add weapons.looker
scoreboard players set #step weapons.calc 0
execute anchored eyes positioned ^ ^ ^ run function weapons:combat/dummy/ray
tag @s remove weapons.looker
