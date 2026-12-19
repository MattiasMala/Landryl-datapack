# As an enemy (positioned at it, facing the projectile's direction): Knockback/Punch push it
# away, KNOCKBACK_PER_LEVEL blocks/tick per level (#p.knockback levels).
from landryl.combat import KNOCKBACK_PER_LEVEL

MOTION_SCALE = KNOCKBACK_PER_LEVEL / 1000
execute store result score #x weapons.calc run data get entity @s Pos[0] 1000
execute store result score #z weapons.calc run data get entity @s Pos[2] 1000
execute positioned ^ ^ ^1 summon minecraft:marker run function weapons:combat/knockback_probe
scoreboard players operation #dx weapons.calc -= #x weapons.calc
scoreboard players operation #dz weapons.calc -= #z weapons.calc
scoreboard players operation #dx weapons.calc *= #p.knockback weapons.calc
scoreboard players operation #dz weapons.calc *= #p.knockback weapons.calc
execute store result entity @s Motion[0] double MOTION_SCALE run scoreboard players get #dx weapons.calc
execute store result entity @s Motion[2] double MOTION_SCALE run scoreboard players get #dz weapons.calc
data modify entity @s Motion[1] set value 0.3d
