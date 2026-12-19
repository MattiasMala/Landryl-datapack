scoreboard players operation #mend weapons.calc = @s weapons.p.mend
scoreboard players operation #mend_serial weapons.calc = @s weapons.p.serial
function weapons:node/focus/luminary/mend_giving
execute as @a[tag=weapons.target] at @s run function weapons:combat/projectile/mend_player
tag @a[tag=weapons.target] remove weapons.target
execute as @e[tag=weapons.companion, distance=..1] at @s run function weapons:combat/projectile/mend_player
function weapons:node/focus/luminary/mend_given
