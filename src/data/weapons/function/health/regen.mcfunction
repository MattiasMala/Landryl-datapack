# As a living player with Health Regen Raw (a sub effect of their gear and of their skill tree),
# every tick (weapons:health/player): every HEALTH_REGEN_EVERY ticks they heal that much health
# × (1 + their Health Regen %), more with Healing Efficiency, as every heal (weapons:health/mend).
# Health Regen % alone heals nothing: it is a share of the raw one.
from landryl.combat import HEALTH_REGEN_EVERY

scoreboard players add @s weapons.regen_t 1
execute unless score @s weapons.regen_t matches (HEALTH_REGEN_EVERY).. run return 0
scoreboard players set @s weapons.regen_t 0
scoreboard players set #heal weapons.calc 100
scoreboard players operation #heal weapons.calc += @s weapons.id.healthRegen
execute if score #heal weapons.calc matches ..0 run return 0
scoreboard players operation #heal weapons.calc *= @s weapons.id.healthRegenRaw
scoreboard players operation #heal weapons.calc /= #hundred weapons.calc
execute if score #heal weapons.calc matches 1.. run function weapons:health/mend
