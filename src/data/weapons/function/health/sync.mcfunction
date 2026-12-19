# Vanilla hearts = share of virtual health left (hundredths of 20 HP, at least 0.01).
# Lower: damage of the difference (weapons:health: no knockback, ignores every protection).
# Higher by 1 HP or more: Instant Health fills them, next tick they come down to the share.
scoreboard players operation #target weapons.calc = @s weapons.hp
scoreboard players set #t weapons.calc 2000
scoreboard players operation #target weapons.calc *= #t weapons.calc
scoreboard players operation #target weapons.calc /= @s weapons.max_hp
execute if score #target weapons.calc matches ..0 run scoreboard players set #target weapons.calc 1
scoreboard players operation #diff weapons.calc = #now weapons.calc
scoreboard players operation #diff weapons.calc -= #target weapons.calc
scoreboard players operation @s weapons.health_seen = #now weapons.calc
execute if score #diff weapons.calc matches 3.. run return run function weapons:health/sync_down
execute if score #diff weapons.calc matches ..-100 run return run function weapons:health/sync_up
