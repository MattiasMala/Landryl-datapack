effect give @s minecraft:resistance infinite 4 true
effect clear @s minecraft:absorption
effect clear @s minecraft:health_boost
execute if score @s weapons.steal_t matches 1.. run scoreboard players remove @s weapons.steal_t 1
execute unless score @s weapons.max_hp matches 1.. run return 0
execute store result score #now weapons.calc run data get storage weapons:tmp self.Health 100
execute if score #now weapons.calc matches ..0 run return 0
execute unless score @s weapons.hp matches -2147483648.. run scoreboard players operation @s weapons.hp = @s weapons.max_hp
execute unless score @s weapons.health_seen matches -2147483648.. run scoreboard players operation @s weapons.health_seen = #now weapons.calc
execute if score @s weapons.hp matches ..0 if score @s weapons.health_seen matches 0 run function weapons:health/respawn
execute unless score @s weapons.max_seen = @s weapons.max_hp run function weapons:health/max_changed
scoreboard players operation #delta weapons.calc = #now weapons.calc
scoreboard players operation #delta weapons.calc -= @s weapons.health_seen
execute if score #delta weapons.calc matches 3.. run function weapons:health/heal
execute if score #delta weapons.calc matches ..-3 run function weapons:health/vanilla_loss
execute if score @s weapons.hurt matches 1.. run function weapons:health/hurt
function weapons:health/clear_hit
execute if score @s weapons.id.healthRegenRaw matches 1.. run function weapons:health/regen
execute if score @s weapons.hp > @s weapons.max_hp run scoreboard players operation @s weapons.hp = @s weapons.max_hp
execute if score @s weapons.hp matches ..0 run return run function weapons:health/die
function weapons:health/sync
