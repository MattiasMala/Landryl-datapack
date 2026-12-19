scoreboard players operation #pyre.by weapons.calc = @s weapons.pid
scoreboard players set #pyre weapons.calc 0
execute as @e[tag=weapons.marked] if score @s weapons.a.burning matches 1.. if score @s weapons.a.burning.by = #pyre.by weapons.calc run scoreboard players set #pyre weapons.calc 1
execute unless score #pyre weapons.calc matches 1 run return run scoreboard players set @s weapons.a.pyre_t 0
scoreboard players add @s weapons.a.pyre_t 1
execute unless score @s weapons.a.pyre_t matches 20.. run return 0
scoreboard players set @s weapons.a.pyre_t 0
scoreboard players operation #pyre.loss weapons.calc = @s weapons.max_hp
scoreboard players operation #pyre.loss weapons.calc /= #hundred weapons.calc
scoreboard players operation @s weapons.hp -= #pyre.loss weapons.calc
execute positioned ~ ~2.1 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/107
playsound minecraft:block.fire.ambient player @s ~ ~ ~ 0.5 0.6
