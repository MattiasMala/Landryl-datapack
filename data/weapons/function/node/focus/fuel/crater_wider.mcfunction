scoreboard players add @s weapons.a.fuel_wider 1
scoreboard players operation #t weapons.calc = @s weapons.a.fuel_wider
scoreboard players add #t weapons.calc 4
scoreboard players operation #vfx.times weapons.calc = #t weapons.calc
scoreboard players operation #vfx.times weapons.calc *= #thousand weapons.calc
scoreboard players remove #t weapons.calc 1
scoreboard players operation #vfx.times weapons.calc /= #t weapons.calc
function weapons:vfx/times
