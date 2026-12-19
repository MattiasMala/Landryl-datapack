scoreboard players set #echo weapons.calc 0
execute as @a[tag=weapons.owner, limit=1] if score @s weapons.node.acies.lethal_echo matches 1.. if score @s weapons.attack matches 3 run scoreboard players set #echo weapons.calc 1
execute unless score #echo weapons.calc matches 1 run return 0
scoreboard players operation #echo weapons.calc = #dealt weapons.calc
scoreboard players set #t weapons.calc 2
scoreboard players operation #echo weapons.calc /= #t weapons.calc
execute unless score #echo weapons.calc matches 1.. run return 0
execute as @a[tag=weapons.owner, limit=1] run function weapons:node/acies/lethal_echo/slain/nested_execute_0
