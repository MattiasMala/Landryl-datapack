scoreboard players set @s weapons.busy 2
scoreboard players operation #t weapons.calc = @s weapons.channel_t
scoreboard players set #n weapons.calc 7
scoreboard players operation #t weapons.calc %= #n weapons.calc
execute unless score #t weapons.calc matches 1 run return 0
function weapons:ability/range/caster
execute if score #range weapons.calc matches 100 run tag @e[distance=..4, type=!#weapons:not_target, type=!player, tag=!weapons.thing, tag=!weapons.companion] add weapons.target
execute unless score #range weapons.calc matches 100 run function weapons:ability/gladius/bladestorm/each/nested_execute_0
scoreboard players set #s.factor weapons.calc 600
scoreboard players set #s.push weapons.calc 0
function weapons:combat/strike
scoreboard players operation #vfx.owner weapons.calc = @s weapons.pid
execute unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/140
execute at @e[tag=weapons.struck] positioned ~ ~1 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/73
playsound minecraft:entity.player.attack.sweep player @a ~ ~ ~ 0.7 1.2
function weapons:impact/hit/2
