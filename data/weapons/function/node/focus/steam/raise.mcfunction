execute unless score @s weapons.node.focus.steam matches 1.. run return 0
execute unless score @s weapons.attack matches 1 run return 0
scoreboard players set #t.kind weapons.calc 17
scoreboard players set #t.life weapons.calc 100
function weapons:ability/duration/life
scoreboard players operation #t.owner weapons.calc = @s weapons.pid
execute summon minecraft:item_display run function weapons:ability/thing/make/17
playsound minecraft:block.fire.extinguish player @a ~ ~ ~ 1 1.1
