function weapons:combat/inputs/player
execute unless score #main weapons.calc matches 1 run scoreboard players set #in.sharp weapons.calc 0
scoreboard players set #mode weapons.calc 0
function weapons:combat/damage
scoreboard players set #force_crit weapons.calc 0
execute unless score #main weapons.calc matches 1 run function weapons:combat/pace
scoreboard players set #p.main weapons.calc 0
execute if score #main weapons.calc matches 1 run scoreboard players set #p.main weapons.calc 1
scoreboard players set #main weapons.calc 0
scoreboard players operation #p.owner weapons.calc = @s weapons.pid
scoreboard players operation #p.interval weapons.calc = @s weapons.m.interval
scoreboard players set #p.life weapons.calc 15
scoreboard players operation #p.damage weapons.calc = #total weapons.calc
scoreboard players operation #p.earth weapons.calc = #hit.earth weapons.calc
scoreboard players operation #p.earth weapons.calc *= @s weapons.pieces.earth
scoreboard players operation #p.thunder weapons.calc = #hit.thunder weapons.calc
scoreboard players operation #p.thunder weapons.calc *= @s weapons.pieces.thunder
scoreboard players operation #p.water weapons.calc = #hit.water weapons.calc
scoreboard players operation #p.water weapons.calc *= @s weapons.pieces.water
scoreboard players operation #p.fire weapons.calc = #hit.fire weapons.calc
scoreboard players operation #p.fire weapons.calc *= @s weapons.pieces.fire
scoreboard players operation #p.air weapons.calc = #hit.air weapons.calc
scoreboard players operation #p.air weapons.calc *= @s weapons.pieces.air
scoreboard players operation #p.crit weapons.calc = #crit weapons.calc
scoreboard players operation #p.burn weapons.calc = @s weapons.enchantment.fire_aspect
scoreboard players set #per_level weapons.calc 80
scoreboard players operation #p.burn weapons.calc *= #per_level weapons.calc
execute if score @s weapons.enchantment.flame matches 1.. if score #p.burn weapons.calc matches ..99 run scoreboard players set #p.burn weapons.calc 100
scoreboard players operation #p.knockback weapons.calc = @s weapons.enchantment.knockback
scoreboard players operation #p.knockback weapons.calc += @s weapons.enchantment.punch
scoreboard players set #per_level weapons.calc 100
scoreboard players operation #p.smite weapons.calc = @s weapons.enchantment.smite
scoreboard players operation #p.smite weapons.calc *= #per_level weapons.calc
scoreboard players operation #p.bane weapons.calc = @s weapons.enchantment.bane_of_arthropods
scoreboard players operation #p.bane weapons.calc *= #per_level weapons.calc
scoreboard players operation #p.impaling weapons.calc = @s weapons.enchantment.impaling
scoreboard players operation #p.impaling weapons.calc *= #per_level weapons.calc
scoreboard players set #p.gravity weapons.calc 0
scoreboard players set #p.burst weapons.calc 0
scoreboard players set #p.reach weapons.calc 100
scoreboard players set #p.mend weapons.calc 0
scoreboard players set #p.trail weapons.calc 0
scoreboard players operation #p.critx weapons.calc = #crit_x weapons.calc
scoreboard players set #p.pierce weapons.calc 0
scoreboard players set #p.home weapons.calc 0
scoreboard players set #p.curve weapons.calc 0
scoreboard players set #p.speed weapons.calc 4
scoreboard players set #p.wide weapons.calc 0
scoreboard players set #p.event weapons.calc 0
scoreboard players set #p.arrow weapons.calc 0
scoreboard players set #p.phase weapons.calc 0
scoreboard players set #p.factor weapons.calc 1000
function weapons:ability/payload
