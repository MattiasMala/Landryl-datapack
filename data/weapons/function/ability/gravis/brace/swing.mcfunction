function weapons:move/gravis/arc
scoreboard players operation #s.add weapons.calc = @s weapons.a.blocked
scoreboard players set @s weapons.a.blocked 0
scoreboard players set #s.factor weapons.calc 1000
scoreboard players set #s.push weapons.calc 0
function weapons:combat/strike
execute positioned ~ ~1.1 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/181
execute at @e[tag=weapons.struck] positioned ~ ~1 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/182
playsound minecraft:entity.player.attack.sweep player @a ~ ~ ~ 0.9 0.7
execute at @e[tag=weapons.struck, sort=nearest, limit=1] run function weapons:impact/hit/4
