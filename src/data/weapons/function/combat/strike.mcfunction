# As a player, at the centre of the hit: the entities tagged weapons.target take one hit of
# the held weapon, rolled once for all of them (an attack: weapons:move/strike; an ability, or
# something an ability left in the world: weapons:abilities hit).
# In (then back to none, but the factor):
#   #s.factor  the damage of this hit (thousandths)
#   #s.push    levels of Knockback added to the weapon's
#   #s.add     damage added after the factor
#   #s.away    1: each target is pushed away from here, not along the rotation of the command
#   #force_crit 1: the hit is a critical hit
#   #main 1: a hit of the main attack (weapons:combat/payload)
# Out: #s.count, how many it hit, and #s.dealt, the damage they took together; they keep the
# tag weapons.struck until the next strike.
tag @e[tag=weapons.struck] remove weapons.struck
tag @e[type=minecraft:armor_stand, tag=weapons.target, tag=!weapons.dummy] remove weapons.target
# never something an ability left in the world (a pet of a player), nor a pet that is no
# thing (a wild ally of Wild Call: weapons:nodes/telum_beastmaster)
tag @e[tag=weapons.thing, tag=weapons.target] remove weapons.target
tag @e[tag=weapons.companion, tag=weapons.target] remove weapons.target
scoreboard players set #s.dealt weapons.calc 0
execute store result score #s.count weapons.calc if entity @e[tag=weapons.target]
execute if score #s.count weapons.calc matches 0 run return run function weapons:combat/strike/done
function weapons:combat/payload
function weapons:move/scale
scoreboard players operation #p.damage weapons.calc += #s.add weapons.calc
scoreboard players operation #p.knockback weapons.calc += #s.push weapons.calc
tag @s add weapons.owner
execute unless score #s.away weapons.calc matches 1 rotated ~ 0 as @e[tag=weapons.target] positioned as @s run function weapons:combat/hit
execute if score #s.away weapons.calc matches 1 as @e[tag=weapons.target] facing entity @s feet rotated ~ 0 positioned as @s run function weapons:combat/hit
tag @s remove weapons.owner
tag @e[tag=weapons.target] add weapons.struck
tag @e[tag=weapons.target] remove weapons.target
function weapons:combat/strike/done

function weapons:combat/strike/done:
    scoreboard players set #force_crit weapons.calc 0
    scoreboard players set #main weapons.calc 0
    scoreboard players set #s.push weapons.calc 0
    scoreboard players set #s.add weapons.calc 0
    scoreboard players set #s.away weapons.calc 0
