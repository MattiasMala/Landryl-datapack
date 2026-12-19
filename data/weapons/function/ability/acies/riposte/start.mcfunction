scoreboard players set @s weapons.a.riposte 30
function weapons:move/defaults
scoreboard players set #cool weapons.calc 0
function weapons:move/start/acies_parry
scoreboard players operation #vfx.owner weapons.calc = @s weapons.pid
execute unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/11
playsound minecraft:item.armor.equip_iron player @a ~ ~ ~ 0.8 1.4
