execute on origin if entity @s[type=player] run return 0
scoreboard players set #shove weapons.calc 800
scoreboard players set #lift weapons.calc 100
function weapons:ability/shove
execute unless score #displays weapons.option matches 0 summon minecraft:item_display run function weapons:vfx/new/161
playsound minecraft:entity.breeze.deflect player @a ~ ~ ~ 0.4 1.4
