# As a training dummy: adds #amount to the total. After DUMMY_IDLE_TICKS without damage the
# next damage starts a new measure (total and DPS from zero).
from landryl.combat import DUMMY_IDLE_TICKS

execute store result score #now weapons.calc run time query gametime
scoreboard players operation #idle weapons.calc = #now weapons.calc
scoreboard players operation #idle weapons.calc -= @s weapons.dummy.last_time
execute if score #idle weapons.calc matches (DUMMY_IDLE_TICKS).. run scoreboard players set @s weapons.dummy.total 0
execute if score #idle weapons.calc matches (DUMMY_IDLE_TICKS).. run scoreboard players operation @s weapons.dummy.first = #now weapons.calc
scoreboard players operation @s weapons.dummy.total += #amount weapons.calc
scoreboard players operation @s weapons.dummy.last_time = #now weapons.calc
