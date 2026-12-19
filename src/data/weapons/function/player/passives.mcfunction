# After every piece: skill points capped at 100, then their passives (docs/armour): max health
# (base of the player level + armour Health + Health substats, × Strength), damage reduction (Defence), Walk Speed
# (Agility), and the most mana (base of the player level + Max Mana substats). The passive of
# Dexterity is read when an ability starts its cooldown (weapons:ability/cooldown/start),
# Intelligence when the mana regen gives (weapons:ability/mana/regen).
from landryl.abilities import MANA_BASE
from landryl.combat import BASE_HEALTH_FIRST, BASE_HEALTH_MAX, PLAYER_MAX_LEVEL, SKILL_CAP, SKILL_PASSIVE
from landryl.identifications import SKILLS

for skill_name in SKILLS:
    execute if score @s f"weapons.skill.{skill_name}" matches (SKILL_CAP + 1).. run scoreboard players set @s f"weapons.skill.{skill_name}" SKILL_CAP

# base health of the player level (weapons.player_level, 1 when not set): linear from level 1 to max
execute unless score @s weapons.player_level matches 1.. run scoreboard players set @s weapons.player_level 1
execute if score @s weapons.player_level matches (PLAYER_MAX_LEVEL + 1).. run scoreboard players set @s weapons.player_level PLAYER_MAX_LEVEL
HEALTH_RANGE = BASE_HEALTH_MAX - BASE_HEALTH_FIRST
LEVEL_RANGE = PLAYER_MAX_LEVEL - 1
scoreboard players operation @s weapons.max_hp = @s weapons.player_level
scoreboard players remove @s weapons.max_hp 1
scoreboard players set #t weapons.calc HEALTH_RANGE
scoreboard players operation @s weapons.max_hp *= #t weapons.calc
scoreboard players set #t weapons.calc LEVEL_RANGE
scoreboard players operation @s weapons.max_hp /= #t weapons.calc
scoreboard players add @s weapons.max_hp BASE_HEALTH_FIRST
scoreboard players operation @s weapons.max_hp += @s weapons.armour_health
scoreboard players operation @s weapons.max_hp += @s weapons.id.rawHealth
STRENGTH_PER_POINT = SKILL_PASSIVE["strength"]
scoreboard players set #t weapons.calc STRENGTH_PER_POINT
scoreboard players operation #t weapons.calc *= @s weapons.skill.strength
scoreboard players add #t weapons.calc 1000
scoreboard players operation @s weapons.max_hp *= #t weapons.calc
scoreboard players operation @s weapons.max_hp /= #thousand weapons.calc
execute if score @s weapons.max_hp matches ..0 run scoreboard players set @s weapons.max_hp 1

DEFENCE_PER_POINT = SKILL_PASSIVE["defence"]
scoreboard players set @s weapons.reduction DEFENCE_PER_POINT
scoreboard players operation @s weapons.reduction *= @s weapons.skill.defence

# the most mana (docs/spells "Mana"): the base of the player level (MANA_BASE, linear as the
# base health) plus the sub effect Max Mana. A new player starts full; a pool larger than the
# most is cut to it. weapons.a.mana_per_hp: how much mana pays one point of damage for Mind
# Over Matter (weapons:node/focus/mind_over_matter), the base mana of the level × 1000 / its
# base health, in thousandths of a point (1000 at level 1, 200 at the highest level).
MANA_FIRST = MANA_BASE[0]
MANA_RANGE = MANA_BASE[1] - MANA_BASE[0]
scoreboard players operation @s weapons.mana_max = @s weapons.player_level
scoreboard players remove @s weapons.mana_max 1
scoreboard players set #t weapons.calc MANA_RANGE
scoreboard players operation @s weapons.mana_max *= #t weapons.calc
scoreboard players set #t weapons.calc LEVEL_RANGE
scoreboard players operation @s weapons.mana_max /= #t weapons.calc
scoreboard players add @s weapons.mana_max MANA_FIRST
scoreboard players operation #u weapons.calc = @s weapons.player_level
scoreboard players remove #u weapons.calc 1
scoreboard players set #t weapons.calc HEALTH_RANGE
scoreboard players operation #u weapons.calc *= #t weapons.calc
scoreboard players set #t weapons.calc LEVEL_RANGE
scoreboard players operation #u weapons.calc /= #t weapons.calc
scoreboard players add #u weapons.calc BASE_HEALTH_FIRST
scoreboard players operation @s weapons.a.mana_per_hp = @s weapons.mana_max
scoreboard players operation @s weapons.a.mana_per_hp *= #thousand weapons.calc
scoreboard players operation @s weapons.a.mana_per_hp /= #u weapons.calc
scoreboard players operation @s weapons.mana_max += @s weapons.id.rawMaxMana
execute if score @s weapons.mana_max matches ..0 run scoreboard players set @s weapons.mana_max 0
execute unless score @s weapons.mana matches 0.. run function weapons:ability/mana/fill
scoreboard players operation #t weapons.calc = @s weapons.mana_max
scoreboard players operation #t weapons.calc *= #thousand weapons.calc
execute if score @s weapons.mana > #t weapons.calc run scoreboard players operation @s weapons.mana = #t weapons.calc

attribute @s minecraft:movement_speed modifier remove weapons:agility
AGILITY_SCALE = SKILL_PASSIVE["agility"] / 1000
execute if score @s weapons.skill.agility matches 1..:
    execute store result storage weapons:tmp passive_args.speed double AGILITY_SCALE run scoreboard players get @s weapons.skill.agility
    function weapons:player/walk_speed with storage weapons:tmp passive_args
