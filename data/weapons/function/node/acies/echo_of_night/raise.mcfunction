execute unless score @s weapons.node.acies.echo_of_night matches 1.. run return 0
execute unless score @s weapons.attack matches 3 run return 0
scoreboard players set #t.kind weapons.calc 7
scoreboard players set #t.life weapons.calc 80
function weapons:ability/duration/life
scoreboard players operation #t.owner weapons.calc = @s weapons.pid
execute summon minecraft:mannequin run function weapons:ability/thing/make/7
execute positioned ~ ~1 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/61
playsound minecraft:entity.vex.ambient player @a ~ ~ ~ 0.5 0.7
