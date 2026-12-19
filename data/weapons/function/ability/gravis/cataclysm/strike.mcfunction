scoreboard players set #t.kind weapons.calc 24
scoreboard players set #t.life weapons.calc 40
scoreboard players operation #t.owner weapons.calc = @s weapons.pid
execute summon minecraft:marker run function weapons:ability/thing/make/24
execute positioned ~ ~0.08 ~ run function weapons:ability/gravis/cataclysm/strike/nested_execute_0
playsound minecraft:entity.warden.dig player @a ~ ~ ~ 1 0.6
function weapons:impact/hit/27
