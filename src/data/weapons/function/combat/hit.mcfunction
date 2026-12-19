# As the entity an attack hit (positioned at it, facing the attack's direction; the attack's
# values in #p.<name>, its owner tagged weapons.owner). The damage of this target: #hit_damage.
# An attack that carries no damage (a thrown trap, the arrow of a bomb) does nothing to it.
# - element wheel: an enemy tagged weapons.element.<element> takes +2% per piece of each base
#   element part that beats its element (#p.<element> = part × pieces; landryl/combat.py wheel_bonus)
# - player, or a companion of a player (weapons.companion): an ally, takes nothing
# - what the abilities left on it (tag weapons.marked, weapons:ability/mark/hit): more damage,
#   a critical hit (#hit_crit)
# - training dummy: records the damage
# - anything else: an enemy, takes the damage and every on-hit effect (weapons:combat/hurt)
# Out: #dealt, the damage it took, added to #s.dealt (the total of a strike); the super of the
# owner fills by the share of the weapon's hit it was (weapons:ability/super/hit). Then what the
# marks on it do after a hit (weapons:ability/mark/after), and the Life Steal and the Mana
# Steal of the owner (sub effects: weapons:health/steal, weapons:ability/mana/steal). A hit of a plain attack (a melee
# strike, #attack_hit 1: weapons:move/strike; a shot of an attack, #p.trail 1..) shows the grey
# hit effect, a cross when it was a critical hit; the abilities show their own.
from landryl.combat import LIFE_STEAL_EVERY, WHEEL_BONUS
from landryl.identifications import WHEEL
from weapons:vfx import vfx

execute if score #p.damage weapons.calc matches ..0 run return 0
scoreboard players operation #hit_damage weapons.calc = #p.damage weapons.calc
scoreboard players set #per_piece weapons.calc WHEEL_BONUS
for attacker, beaten in WHEEL.items():
    TARGET_TAG = f"weapons.element.{beaten}"
    execute if entity @s[tag=TARGET_TAG]:
        scoreboard players operation #t weapons.calc = f"#p.{attacker}" weapons.calc
        scoreboard players operation #t weapons.calc *= #per_piece weapons.calc
        scoreboard players operation #t weapons.calc /= #thousand weapons.calc
        scoreboard players operation #hit_damage weapons.calc += #t weapons.calc

execute if entity @s[type=player] run return 0
execute if entity @s[tag=weapons.companion] run return 0
scoreboard players operation #hit_crit weapons.calc = #p.crit weapons.calc
execute if entity @s[tag=weapons.marked] run function weapons:ability/mark/hit
# what the nodes of the attacker's skill tree do to the hit (hook hit)
function weapons:ability/hit
execute if entity @s[type=armor_stand, tag=weapons.dummy] run function weapons:combat/dummy/hit
execute unless entity @s[type=armor_stand, tag=weapons.dummy] run function weapons:combat/hurt
scoreboard players operation #s.dealt weapons.calc += #dealt weapons.calc
execute if score #dealt weapons.calc matches 1.. as @a[tag=weapons.owner, limit=1] run function weapons:ability/super/hit
execute if entity @s[tag=weapons.marked] run function weapons:ability/mark/after
function weapons:ability/after
execute if score #dealt weapons.calc matches 1.. as @a[tag=weapons.owner, limit=1] if score @s weapons.id.lifeSteal matches 1.. unless score @s weapons.steal_t matches 1.. at @s run function weapons:health/steal
execute if score #dealt weapons.calc matches 1.. as @a[tag=weapons.owner, limit=1] if score @s weapons.id.manaSteal matches 1.. unless score @s weapons.msteal_t matches 1.. at @s run function weapons:ability/mana/steal

execute if score #attack_hit weapons.calc matches 1 positioned ~ ~1 ~ run function weapons:combat/hit/effect
execute if score #p.trail weapons.calc matches 1.. positioned ~ ~1 ~ run function weapons:combat/hit/effect

# As a player with Life Steal whose hit dealt damage, at their position: they heal that much
# health (more with Healing Efficiency, as every heal), and not again for LIFE_STEAL_EVERY ticks
# (weapons.steal_t, counted down by weapons:health/player).
function weapons:health/steal:
    scoreboard players set @s weapons.steal_t LIFE_STEAL_EVERY
    scoreboard players operation #heal weapons.calc = @s weapons.id.lifeSteal
    function weapons:health/mend
    execute positioned ~ ~1 ~:
        vfx("heal", "blood", size=0.8)

function weapons:combat/hit/effect:
    execute if score #hit_crit weapons.calc matches 1 run return run function weapons:combat/hit/critical
    vfx("spark", "grey", size=0.9)

function weapons:combat/hit/critical:
    vfx("cross", "grey", size=1.3)