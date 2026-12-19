scoreboard players set @s weapons.a.wild_bite 20
tag @e[tag=weapons.wild_prey, limit=1] add weapons.target
function weapons:node/telum/pets
scoreboard players set #s.factor weapons.calc 300
execute as @a if score @s weapons.pid = #wild.owner weapons.calc run function weapons:combat/strike
damage @e[tag=weapons.wild_prey, limit=1] 0 weapons:taunt by @s
execute at @e[tag=weapons.wild_prey, limit=1] positioned ~ ~0.8 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/325
