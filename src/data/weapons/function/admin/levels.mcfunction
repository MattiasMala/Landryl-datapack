# #level → storage weapons:tmp panel.level, panel.up (level + 1, at most MAX_LEVEL) and
# panel.down (level - 1, at least 1), for the [+] [-] buttons.
from landryl.weapon import MAX_LEVEL

execute store result storage weapons:tmp panel.level int 1 run scoreboard players get #level weapons.calc
scoreboard players operation #up weapons.calc = #level weapons.calc
scoreboard players add #up weapons.calc 1
execute if score #up weapons.calc matches (MAX_LEVEL + 1).. run scoreboard players set #up weapons.calc MAX_LEVEL
execute store result storage weapons:tmp panel.up int 1 run scoreboard players get #up weapons.calc
scoreboard players operation #down weapons.calc = #level weapons.calc
scoreboard players remove #down weapons.calc 1
execute if score #down weapons.calc matches ..0 run scoreboard players set #down weapons.calc 1
execute store result storage weapons:tmp panel.down int 1 run scoreboard players get #down weapons.calc
