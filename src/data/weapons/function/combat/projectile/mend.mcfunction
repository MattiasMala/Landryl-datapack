# As a projectile that heals (weapons.p.mend, Mending Bolt), at its position: the other players
# it touches are not in its way; it heals each of them once and flies on. The pets, summons and
# images of the players within a block (weapons.companion; never in a projectile's way) too.
scoreboard players operation #mend weapons.calc = @s weapons.p.mend
scoreboard players operation #mend_serial weapons.calc = @s weapons.p.serial
function weapons:node/focus/luminary/mend_giving
execute as @a[tag=weapons.target] at @s run function weapons:combat/projectile/mend_player
tag @a[tag=weapons.target] remove weapons.target
execute as @e[tag=weapons.companion, distance=..1] at @s run function weapons:combat/projectile/mend_player
function weapons:node/focus/luminary/mend_given
