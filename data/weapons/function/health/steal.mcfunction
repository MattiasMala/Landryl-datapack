scoreboard players set @s weapons.steal_t 60
scoreboard players operation #heal weapons.calc = @s weapons.id.lifeSteal
function weapons:health/mend
execute positioned ~ ~1 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/330
