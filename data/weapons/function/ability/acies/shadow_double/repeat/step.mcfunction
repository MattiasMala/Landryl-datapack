execute at @e[tag=weapons.mirror, limit=1] facing entity @s feet rotated ~ 0 positioned ^ ^ ^-1.5 run summon minecraft:marker ~ ~ ~ {Tags: ["weapons.way.goal"]}
function weapons:move/way
execute unless score #way weapons.calc matches 1 run return run function weapons:move/way/done
execute positioned ~ ~1 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/15
execute at @e[type=minecraft:marker, tag=weapons.way.end, limit=1] anchored eyes run tp @s ~ ~ ~ facing entity @e[tag=weapons.mirror, limit=1] eyes
function weapons:move/way/done
function weapons:ability/acies/shadow_double/repeat/stepping
execute at @s positioned ~ ~1 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/15
execute at @s run function weapons:ability/acies/shadow_double/repeat/step/nested_execute_0
