# As an enemy; the position of the command is where it is pulled to (module weapons:abilities
# pull). It is thrown #pull thousandths of the way there a tick, and up at #lift thousandths of
# a block a tick: in the air it loses a little of that speed every tick, so 140 lands it about
# there. A training dummy stays where it is; a companion of a player (weapons.companion) is
# never dragged.
execute if entity @s[tag=weapons.dummy] run return 0
execute if entity @s[tag=weapons.companion] run return 0
execute store result score #x weapons.calc run data get entity @s Pos[0] 1000
execute store result score #z weapons.calc run data get entity @s Pos[2] 1000
execute summon minecraft:marker run function weapons:combat/knockback_probe
scoreboard players operation #dx weapons.calc -= #x weapons.calc
scoreboard players operation #dz weapons.calc -= #z weapons.calc
scoreboard players operation #dx weapons.calc *= #pull weapons.calc
scoreboard players operation #dz weapons.calc *= #pull weapons.calc
execute store result entity @s Motion[0] double 0.000001 run scoreboard players get #dx weapons.calc
execute store result entity @s Motion[2] double 0.000001 run scoreboard players get #dz weapons.calc
execute store result entity @s Motion[1] double 0.001 run scoreboard players get #lift weapons.calc
