scoreboard players set #look weapons.calc 48
function weapons:ability/range/aim
scoreboard players set #look.through weapons.calc 0
function weapons:ability/look
function weapons:combat/payload
scoreboard players set #s.factor weapons.calc 600
scoreboard players operation #s.factor weapons.calc *= @s weapons.a.souls
scoreboard players add #s.factor weapons.calc 1000
function weapons:move/scale
scoreboard players set @s weapons.a.souls 0
scoreboard players operation #owner weapons.calc = @s weapons.pid
execute as @e[type=minecraft:item_display, tag=weapons.soul] if score @s weapons.vfx.owner = #owner weapons.calc run kill @s
execute as @e[tag=weapons.aim, limit=1] run function weapons:ability/hasta/soul_rend/lock
function weapons:ability/look/done
scoreboard players set #p.speed weapons.calc 2
scoreboard players set #p.life weapons.calc 40
scoreboard players set #p.event weapons.calc 5
function weapons:ability/range/flight
function weapons:ability/homing
execute anchored eyes positioned ^ ^ ^0.3 rotated ~ ~ summon minecraft:item_display run function weapons:ability/shot/253
playsound minecraft:entity.vex.charge player @a ~ ~ ~ 0.9 0.7
