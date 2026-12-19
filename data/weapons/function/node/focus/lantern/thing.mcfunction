scoreboard players operation #lum.pid weapons.calc = @s weapons.t.owner
execute as @a if score @s weapons.pid = #lum.pid weapons.calc run function weapons:node/focus/lantern/light
