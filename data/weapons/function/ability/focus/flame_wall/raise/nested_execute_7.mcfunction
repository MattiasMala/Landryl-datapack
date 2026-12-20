scoreboard players set #t.kind weapons.calc 9
scoreboard players set #t.life weapons.calc 120
function weapons:ability/duration/life
scoreboard players operation #t.owner weapons.calc = @s weapons.pid
execute summon minecraft:item_display run function weapons:ability/thing/make/9
execute positioned ^-3 ^ ^ run function weapons:ability/focus/flame_wall/raise/nested_execute_0
execute positioned ^-2 ^ ^ run function weapons:ability/focus/flame_wall/raise/nested_execute_1
execute positioned ^-1 ^ ^ run function weapons:ability/focus/flame_wall/raise/nested_execute_2
execute positioned ^ ^ ^ run function weapons:ability/focus/flame_wall/raise/nested_execute_3
execute positioned ^1 ^ ^ run function weapons:ability/focus/flame_wall/raise/nested_execute_4
execute positioned ^2 ^ ^ run function weapons:ability/focus/flame_wall/raise/nested_execute_5
execute positioned ^3 ^ ^ run function weapons:ability/focus/flame_wall/raise/nested_execute_6
function weapons:impact/hit/15
