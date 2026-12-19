$scoreboard players set #level weapons.calc $(level)
execute unless score #level weapons.calc matches 0..100 run return run tellraw @s {text: "The mastery level goes from 0 to 100.", color: "red"}
$data modify storage weapons:tmp args set value {category: "$(category)"}
scoreboard players set #found weapons.calc 0
execute store success score #this weapons.calc if data storage weapons:tmp args{category: "acies"}
execute if data storage weapons:tmp args{category: "all"} run scoreboard players set #this weapons.calc 1
execute if score #this weapons.calc matches 1 run scoreboard players operation @s weapons.mastery.acies = #level weapons.calc
execute if score #this weapons.calc matches 1 run scoreboard players set #found weapons.calc 1
execute store success score #this weapons.calc if data storage weapons:tmp args{category: "gladius"}
execute if data storage weapons:tmp args{category: "all"} run scoreboard players set #this weapons.calc 1
execute if score #this weapons.calc matches 1 run scoreboard players operation @s weapons.mastery.gladius = #level weapons.calc
execute if score #this weapons.calc matches 1 run scoreboard players set #found weapons.calc 1
execute store success score #this weapons.calc if data storage weapons:tmp args{category: "gravis"}
execute if data storage weapons:tmp args{category: "all"} run scoreboard players set #this weapons.calc 1
execute if score #this weapons.calc matches 1 run scoreboard players operation @s weapons.mastery.gravis = #level weapons.calc
execute if score #this weapons.calc matches 1 run scoreboard players set #found weapons.calc 1
execute store success score #this weapons.calc if data storage weapons:tmp args{category: "hasta"}
execute if data storage weapons:tmp args{category: "all"} run scoreboard players set #this weapons.calc 1
execute if score #this weapons.calc matches 1 run scoreboard players operation @s weapons.mastery.hasta = #level weapons.calc
execute if score #this weapons.calc matches 1 run scoreboard players set #found weapons.calc 1
execute store success score #this weapons.calc if data storage weapons:tmp args{category: "telum"}
execute if data storage weapons:tmp args{category: "all"} run scoreboard players set #this weapons.calc 1
execute if score #this weapons.calc matches 1 run scoreboard players operation @s weapons.mastery.telum = #level weapons.calc
execute if score #this weapons.calc matches 1 run scoreboard players set #found weapons.calc 1
execute store success score #this weapons.calc if data storage weapons:tmp args{category: "focus"}
execute if data storage weapons:tmp args{category: "all"} run scoreboard players set #this weapons.calc 1
execute if score #this weapons.calc matches 1 run scoreboard players operation @s weapons.mastery.focus = #level weapons.calc
execute if score #this weapons.calc matches 1 run scoreboard players set #found weapons.calc 1
execute if score #found weapons.calc matches 0 run return run tellraw @s {text: "The category is acies, gladius, gravis, hasta, telum, focus or all.", color: "red"}
$tellraw @s {text: "Mastery of $(category): level $(level).", color: "green"}
