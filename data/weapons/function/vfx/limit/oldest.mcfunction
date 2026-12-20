scoreboard players operation #shown.was weapons.calc = #shown.cut weapons.calc
scoreboard players set #shown.age weapons.calc 0
scoreboard players operation #shown.age weapons.calc > @e[type=minecraft:item_display, tag=weapons.heave] weapons.heave
scoreboard players remove #shown.age weapons.calc 1
scoreboard players operation #shown.age weapons.calc > @e[type=minecraft:item_display, tag=weapons.shown] weapons.vfx.age
execute store result storage weapons:tmp limit.age int 1 run scoreboard players get #shown.age weapons.calc
scoreboard players add #shown.age weapons.calc 1
execute store result storage weapons:tmp limit.heave int 1 run scoreboard players get #shown.age weapons.calc
execute store result storage weapons:tmp limit.cut int 1 run scoreboard players get #shown.cut weapons.calc
function weapons:vfx/limit/ground with storage weapons:tmp limit
execute if score #shown.cut weapons.calc matches 1.. store result storage weapons:tmp limit.cut int 1 run scoreboard players get #shown.cut weapons.calc
execute if score #shown.cut weapons.calc matches 1.. run function weapons:vfx/limit/effects with storage weapons:tmp limit
execute if score #shown.cut weapons.calc matches 1.. if score #shown.cut weapons.calc < #shown.was weapons.calc run function weapons:vfx/limit/oldest
