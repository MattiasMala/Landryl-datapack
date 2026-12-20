# As a player: rolls one hit of the held weapon and fills what a hit carries (#p.<name>,
# landryl/combat.py PROJECTILE_PARAMS), for a projectile (weapons:combat/projectile/new) or for the
# entities of a melee area (weapons:move/strike). Damage formula and numbers: landryl/combat.py.
# Scores in thousandths (1000 = ×1). #force_crit 1: the hit is a critical hit (then back to 0).
# #main 1: a hit of the main attack (set by its move just before, then back to 0): with
# Sharpness and Power, one hit of the weapon. Any other hit (an ability, an ultimate, what they
# leave, a node) has neither and is a share of the weapon's damage per second (weapons:combat/pace).
from landryl.combat import FIRE_ASPECT_TICKS_PER_LEVEL, FLAME_TICKS, PROJECTILE_LIFE, PROJECTILE_STEPS, TYPE_BONUS_PER_LEVEL
from landryl.identifications import BASE_ELEMENTS

# --- damage of this hit (weapons:combat/damage, from the player's scores)
function weapons:combat/inputs/player
execute unless score #main weapons.calc matches 1 run scoreboard players set #in.sharp weapons.calc 0
scoreboard players set #mode weapons.calc 0
function weapons:combat/damage
scoreboard players set #force_crit weapons.calc 0
execute unless score #main weapons.calc matches 1 run function weapons:combat/pace
scoreboard players set #p.main weapons.calc 0
execute if score #main weapons.calc matches 1 run scoreboard players set #p.main weapons.calc 1
scoreboard players set #main weapons.calc 0

# --- what the hit carries
scoreboard players operation #p.owner weapons.calc = @s weapons.pid
# time between two attacks of the weapon (weapons:move/cooldown)
scoreboard players operation #p.interval weapons.calc = @s weapons.m.interval
scoreboard players set #p.life weapons.calc PROJECTILE_LIFE
scoreboard players operation #p.damage weapons.calc = #total weapons.calc
# the part of each base element × the pieces holding that element, for the element wheel at the hit
for elem in BASE_ELEMENTS:
    scoreboard players operation f"#p.{elem}" weapons.calc = f"#hit.{elem}" weapons.calc
    scoreboard players operation f"#p.{elem}" weapons.calc *= @s f"weapons.pieces.{elem}"
scoreboard players operation #p.crit weapons.calc = #crit weapons.calc
# ticks of fire (Fire Aspect, Flame)
scoreboard players operation #p.burn weapons.calc = @s weapons.enchantment.fire_aspect
scoreboard players set #per_level weapons.calc FIRE_ASPECT_TICKS_PER_LEVEL
scoreboard players operation #p.burn weapons.calc *= #per_level weapons.calc
execute if score @s weapons.enchantment.flame matches 1.. if score #p.burn weapons.calc matches ..(FLAME_TICKS - 1) run scoreboard players set #p.burn weapons.calc FLAME_TICKS
scoreboard players operation #p.knockback weapons.calc = @s weapons.enchantment.knockback
scoreboard players operation #p.knockback weapons.calc += @s weapons.enchantment.punch
scoreboard players set #per_level weapons.calc TYPE_BONUS_PER_LEVEL
scoreboard players operation #p.smite weapons.calc = @s weapons.enchantment.smite
scoreboard players operation #p.smite weapons.calc *= #per_level weapons.calc
scoreboard players operation #p.bane weapons.calc = @s weapons.enchantment.bane_of_arthropods
scoreboard players operation #p.bane weapons.calc *= #per_level weapons.calc
scoreboard players operation #p.impaling weapons.calc = @s weapons.enchantment.impaling
scoreboard players operation #p.impaling weapons.calc *= #per_level weapons.calc
# a projectile: flies straight, hits one entity, heals nobody, leaves its trail where it is
# (the moves change these)
scoreboard players set #p.gravity weapons.calc 0
scoreboard players set #p.burst weapons.calc 0
scoreboard players set #p.reach weapons.calc 100
scoreboard players set #p.mend weapons.calc 0
scoreboard players set #p.trail weapons.calc 0
# the critical hit it would be (for the marks of the abilities, weapons:ability/mark/hit);
# it stops at the first entity, flies straight at the usual speed, touches a box of one
# block, and no ability waits for it to land
scoreboard players operation #p.critx weapons.calc = #crit_x weapons.calc
scoreboard players set #p.pierce weapons.calc 0
scoreboard players set #p.home weapons.calc 0
scoreboard players set #p.curve weapons.calc 0
scoreboard players set #p.speed weapons.calc PROJECTILE_STEPS
scoreboard players set #p.wide weapons.calc 0
scoreboard players set #p.event weapons.calc 0
scoreboard players set #p.arrow weapons.calc 0
scoreboard players set #p.phase weapons.calc 0
# a whole hit of the weapon (the moves and the abilities scale it: weapons:move/scale)
scoreboard players set #p.factor weapons.calc 1000
# what the nodes of the player's skill tree change of it (hook payload)
function weapons:ability/payload
