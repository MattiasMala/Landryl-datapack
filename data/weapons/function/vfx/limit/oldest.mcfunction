scoreboard players operation #damage_look.was weapons.calc = #damage_look.cut weapons.calc
scoreboard players set #damage_look.age weapons.calc 0
scoreboard players operation #damage_look.age weapons.calc > @e[type=minecraft:item_display, tag=weapons.heave] weapons.heave
scoreboard players remove #damage_look.age weapons.calc 1
scoreboard players operation #damage_look.age weapons.calc > @e[type=minecraft:item_display, tag=weapons.cracks] weapons.vfx.age
execute store result storage weapons:tmp limit.age int 1 run scoreboard players get #damage_look.age weapons.calc
scoreboard players add #damage_look.age weapons.calc 1
execute store result storage weapons:tmp limit.heave int 1 run scoreboard players get #damage_look.age weapons.calc
execute store result storage weapons:tmp limit.cut int 1 run scoreboard players get #damage_look.cut weapons.calc
function weapons:vfx/limit/ground with storage weapons:tmp limit
execute if score #damage_look.cut weapons.calc matches 1.. store result storage weapons:tmp limit.cut int 1 run scoreboard players get #damage_look.cut weapons.calc
execute if score #damage_look.cut weapons.calc matches 1.. run function weapons:vfx/limit/cracks with storage weapons:tmp limit
execute if score #damage_look.cut weapons.calc matches 1.. if score #damage_look.cut weapons.calc < #damage_look.was weapons.calc run function weapons:vfx/limit/oldest
