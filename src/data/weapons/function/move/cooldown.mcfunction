# As a player starting an attack: the ticks before the next one. Attack speed = the tier of the
# weapon + the Attack Speed sub effect (tiers), clamped; then × #cool (thousandths).
from landryl.combat import SPEED_TIERS, cooldown_ticks

LAST_TIER = len(SPEED_TIERS) - 1
scoreboard players operation #tier weapons.calc = @s weapons.speed_tier
scoreboard players operation #tier weapons.calc += @s weapons.id.rawAttackSpeed
execute if score #tier weapons.calc matches ..-1 run scoreboard players set #tier weapons.calc 0
execute if score #tier weapons.calc matches (LAST_TIER).. run scoreboard players set #tier weapons.calc LAST_TIER
for tier_index, ticks in enumerate(cooldown_ticks()):
    execute if score #tier weapons.calc matches (tier_index)..(tier_index) run scoreboard players set @s weapons.cooldown ticks
scoreboard players operation @s weapons.cooldown *= #cool weapons.calc
scoreboard players operation @s weapons.cooldown /= #thousand weapons.calc
execute if score @s weapons.cooldown matches ..0 run scoreboard players set @s weapons.cooldown 1
# the time between two attacks, for the DPS a training dummy shows
scoreboard players operation @s weapons.m.interval = @s weapons.cooldown
