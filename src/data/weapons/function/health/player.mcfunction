# As a living player, every tick, after weapons:player/check (snapshot in weapons:tmp self):
# virtual health (weapons.hp / weapons.max_hp, landryl/combat.py, docs/armour).
# - Resistance V blocks every vanilla hit; the blocked amount (weapons.hurt, tenths of a
#   vanilla HP) becomes virtual damage (weapons:health/hurt);
# - a vanilla heal of 1 HP (regeneration, potions, food) heals 1/20 of the max health, more with
#   Healing Efficiency and Light pieces; other vanilla health loss (starvation) the same share;
# - the sub effects of health: Health Regen heals every HEALTH_REGEN_EVERY ticks
#   (weapons:health/regen), Life Steal after a hit, when its wait is over (weapons.steal_t,
#   weapons:combat/hit);
# - the vanilla hearts show the share of virtual health left (weapons:health/sync); at 0 the
#   player dies.
effect give @s minecraft:resistance infinite 4 true
execute if score @s weapons.steal_t matches 1.. run scoreboard players remove @s weapons.steal_t 1
execute unless score @s weapons.max_hp matches 1.. run return 0
execute store result score #now weapons.calc run data get storage weapons:tmp self.Health 100
execute if score #now weapons.calc matches ..0 run return 0
execute unless score @s weapons.hp matches -2147483648.. run scoreboard players operation @s weapons.hp = @s weapons.max_hp
execute unless score @s weapons.health_seen matches -2147483648.. run scoreboard players operation @s weapons.health_seen = #now weapons.calc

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
function weapons:health/show
