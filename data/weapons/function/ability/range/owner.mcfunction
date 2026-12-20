scoreboard players operation #range.owner weapons.calc = @s weapons.t.owner
execute as @a if score @s weapons.pid = #range.owner weapons.calc run function weapons:ability/range
