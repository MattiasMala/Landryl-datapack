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
#   player dies; back from death the health is full (weapons:health/respawn);
# - when the max health changes (an item taken in hand or put away, a level, a node), the
#   health keeps its share of it (weapons:health/max_changed);
# - Absorption and Health Boost are taken off: the bar of the pack is the whole health.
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

# Back from death (weapons:health/die left the health and the hearts seen at 0): the health is
# full, a fresh start and no heal (no heal hook, no Healing Efficiency)
function weapons:health/respawn:
    scoreboard players operation @s weapons.hp = @s weapons.max_hp
    scoreboard players operation @s weapons.health_seen = #now weapons.calc

# The max health is not the one the share of the health was kept for: the health keeps its
# share (rounded), so an item put away and taken again gives back the health it took
function weapons:health/max_changed:
    execute if score @s weapons.max_seen matches 1.. run function weapons:health/max_changed/share
    scoreboard players operation @s weapons.max_seen = @s weapons.max_hp

function weapons:health/max_changed/share:
    scoreboard players operation @s weapons.hp *= @s weapons.max_hp
    scoreboard players operation #half weapons.calc = @s weapons.max_seen
    scoreboard players set #t weapons.calc 2
    scoreboard players operation #half weapons.calc /= #t weapons.calc
    scoreboard players operation @s weapons.hp += #half weapons.calc
    scoreboard players operation @s weapons.hp /= @s weapons.max_seen
