execute if function weapons:node/focus/displacement/swap run return 0
scoreboard players set #look weapons.calc 20
function weapons:ability/range/aim
scoreboard players set #look.through weapons.calc 1
function weapons:ability/look
execute at @e[type=minecraft:marker, tag=weapons.point, limit=1] positioned ~ ~-1.62 ~ run summon minecraft:marker ~ ~ ~ {Tags: ["weapons.way.goal"]}
function weapons:move/way
execute if score #way.walked weapons.calc matches ..1 run return run function weapons:ability/focus/blink/blocked
scoreboard players set #t.kind weapons.calc 12
scoreboard players set #t.life weapons.calc 60
function weapons:ability/duration/life
scoreboard players operation #t.owner weapons.calc = @s weapons.pid
execute summon minecraft:mannequin run function weapons:ability/thing/make/12
execute positioned ~ ~1 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/81
function weapons:ability/focus/blink/arrive
function weapons:ability/look/done
playsound minecraft:entity.enderman.teleport player @a ~ ~ ~ 0.7 1.4
