execute as @e[tag=weapons.mirroring, limit=1] run function weapons:ability/acies/shadow_double/repeat/eviscerate_hit/nested_execute_0
execute anchored eyes positioned ^ ^ ^ anchored feet run function weapons:move/area/single_3
scoreboard players set #missing weapons.calc 0
execute as @e[tag=weapons.target, limit=1] run function weapons:ability/acies/eviscerate/missing
scoreboard players set #s.factor weapons.calc 3000
scoreboard players operation #s.factor weapons.calc *= #missing weapons.calc
scoreboard players operation #s.factor weapons.calc /= #thousand weapons.calc
scoreboard players add #s.factor weapons.calc 1500
scoreboard players set #t weapons.calc 400
scoreboard players operation #s.factor weapons.calc *= #t weapons.calc
scoreboard players operation #s.factor weapons.calc /= #thousand weapons.calc
function weapons:combat/strike
execute at @e[tag=weapons.struck] positioned ~ ~1 ~ run function weapons:ability/acies/shadow_double/repeat/eviscerate_hit/nested_execute_1
playsound minecraft:entity.player.attack.crit player @a ~ ~ ~ 0.9 0.7
execute at @e[tag=weapons.struck, sort=nearest, limit=1] run function weapons:impact/hit/3
