function weapons:move/gladius/arc
scoreboard players set #s.factor weapons.calc 1600
scoreboard players set #s.push weapons.calc 0
function weapons:combat/strike
execute positioned ~ ~1.1 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/142
execute at @e[tag=weapons.struck] positioned ~ ~1 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/143
playsound minecraft:entity.player.attack.sweep player @a ~ ~ ~ 0.9 1.2
execute at @e[tag=weapons.struck, sort=nearest, limit=1] run function weapons:impact/hit/38
