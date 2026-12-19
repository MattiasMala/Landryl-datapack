function weapons:combat/inputs/player
scoreboard players set #mode weapons.calc 0
function weapons:combat/damage
scoreboard players operation #total weapons.calc *= #blast.factor weapons.calc
scoreboard players operation #total weapons.calc /= #thousand weapons.calc
scoreboard players set #t weapons.calc 4
scoreboard players operation #total weapons.calc /= #t weapons.calc
scoreboard players operation @s weapons.hp -= #total weapons.calc
execute at @s positioned ~ ~1 ~ unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/125
playsound minecraft:entity.player.hurt player @a ~ ~ ~ 0.7 1.0
