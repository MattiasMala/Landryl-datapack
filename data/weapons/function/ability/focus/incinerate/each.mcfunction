scoreboard players set @s weapons.busy 2
execute anchored eyes positioned ^ ^-0.3 ^1.5 run particle minecraft:flame ~ ~ ~ 0.3 0.3 0.3 0.08 4
scoreboard players operation #t weapons.calc = @s weapons.channel_t
scoreboard players set #n weapons.calc 5
scoreboard players operation #t weapons.calc %= #n weapons.calc
execute unless score #t weapons.calc matches 0 run return 0
scoreboard players operation #s.factor weapons.calc = @s weapons.channel_t
execute if score #s.factor weapons.calc matches 61.. run scoreboard players set #s.factor weapons.calc 60
scoreboard players set #n weapons.calc 500
scoreboard players operation #s.factor weapons.calc *= #n weapons.calc
scoreboard players set #n weapons.calc 60
scoreboard players operation #s.factor weapons.calc /= #n weapons.calc
scoreboard players add #s.factor weapons.calc 500
execute anchored eyes positioned ^ ^ ^ anchored feet run function weapons:move/area/cone_25_6
function weapons:combat/strike
execute anchored eyes positioned ^ ^-0.4 ^0.8 anchored feet unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/78
execute at @e[tag=weapons.struck] positioned ~ ~1 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/79
playsound minecraft:entity.blaze.shoot player @a ~ ~ ~ 0.3 1.6
