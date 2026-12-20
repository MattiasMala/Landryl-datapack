scoreboard players set #t.kind weapons.calc 15
scoreboard players set #t.life weapons.calc 30
scoreboard players operation #t.owner weapons.calc = @s weapons.pid
execute summon minecraft:item_display run function weapons:ability/thing/make/15
execute positioned ~ ~0.08 ~ run function weapons:ability/focus/meteor/call/nested_execute_0
function weapons:impact/hit/19
