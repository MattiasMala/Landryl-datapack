function weapons:move/gladius/arc
scoreboard players set #s.factor weapons.calc 1800
scoreboard players set #s.push weapons.calc 0
function weapons:move/strike
execute positioned ~ ~1.1 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/154
execute at @e[tag=weapons.struck] unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/110
execute at @e[tag=weapons.struck, sort=nearest, limit=1] run function weapons:impact/hit/34
playsound minecraft:entity.player.attack.crit player @a ~ ~ ~ 0.9 1
execute if score #s.count weapons.calc matches 1.. run function weapons:move/gladius/mend
