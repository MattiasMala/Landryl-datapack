scoreboard players set #lum.heal weapons.calc 0
scoreboard players set #lum.spark weapons.calc 0
execute unless score @s weapons.attack matches 1 run return 0
scoreboard players operation #lum.healer weapons.calc = @s weapons.pid
scoreboard players set #lum.heal weapons.calc 1000
execute if score @s weapons.node.focus.sunlit matches 1.. at @s run function weapons:node/focus/sunlit/shine
execute if score @s weapons.node.focus.benediction matches 1.. run scoreboard players add #lum.heal weapons.calc 400
execute if score @s weapons.node.focus.guiding_light matches 1.. run scoreboard players set #lum.spark weapons.calc 1
