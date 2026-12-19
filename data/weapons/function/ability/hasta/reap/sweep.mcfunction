execute anchored eyes positioned ^ ^ ^ anchored feet run function weapons:move/area/cone_90_2.5
scoreboard players set #s.factor weapons.calc 1600
scoreboard players set #s.push weapons.calc 0
function weapons:combat/strike
scoreboard players operation @s weapons.a.souls += #s.count weapons.calc
execute if score @s weapons.a.souls matches 6.. at @e[tag=weapons.struck, sort=nearest, limit=1] run function weapons:node/hasta/soul_lantern/spill
execute if score @s weapons.a.souls matches 6.. run scoreboard players set @s weapons.a.souls 5
execute if score #s.count weapons.calc matches 1.. run function weapons:ability/hasta/reap/souls
execute positioned ~ ~1 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/243
scoreboard players operation #vfx.owner weapons.calc = @s weapons.pid
execute unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/244
execute at @e[tag=weapons.struck] run particle minecraft:soul ~ ~1 ~ 0.2 0.4 0.2 0.03 6
playsound minecraft:entity.player.attack.sweep player @a ~ ~ ~ 0.9 0.6
execute if score #s.count weapons.calc matches 1.. run playsound minecraft:particle.soul_escape player @a ~ ~ ~ 1 1
execute at @e[tag=weapons.struck, sort=nearest, limit=1] run function weapons:impact/hit/22
