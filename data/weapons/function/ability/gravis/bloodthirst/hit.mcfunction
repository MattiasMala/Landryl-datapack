function weapons:move/gravis/arc
scoreboard players set #s.factor weapons.calc 2000
scoreboard players set #s.push weapons.calc 0
function weapons:combat/strike
execute if score #s.dealt weapons.calc matches 1.. run function weapons:ability/gravis/bloodthirst/drink
execute positioned ~ ~1.1 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/177
execute at @e[tag=weapons.struck] positioned ~ ~1 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/178
playsound minecraft:entity.ravager.attack player @a ~ ~ ~ 0.7 1.1
execute at @e[tag=weapons.struck, sort=nearest, limit=1] run function weapons:impact/hit/4
