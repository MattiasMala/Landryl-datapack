# As a click box a player right clicked: counts as a right click with the held item
# (weapons.use, read by weapons:combat/tick right after), then forgets the click.
execute on target run scoreboard players add @s weapons.use 1
data remove entity @s interaction
