# Vanilla heal of #delta (hundredths of the 20 vanilla HP): the same share of the max health,
# × (1 + Healing Efficiency + 3% per Light piece) (weapons:health/mend). A pet, summon or image
# (weapons.companion, no health of the pack) heals that share of its own max health instead.
execute unless entity @s[type=minecraft:player] run return run function weapons:health/heal/companion
scoreboard players operation #heal weapons.calc = #delta weapons.calc
scoreboard players operation #heal weapons.calc *= @s weapons.max_hp
scoreboard players set #t weapons.calc 2000
scoreboard players operation #heal weapons.calc /= #t weapons.calc
function weapons:health/mend

function weapons:health/heal/companion:
    execute store result score #max weapons.calc run attribute @s minecraft:max_health get 100
    scoreboard players operation #heal weapons.calc = #max weapons.calc
    scoreboard players operation #heal weapons.calc *= #delta weapons.calc
    scoreboard players set #t weapons.calc 2000
    scoreboard players operation #heal weapons.calc /= #t weapons.calc
    # Health is a float: rounded to hundredths, a truncation would lose one each heal
    execute store result score #now weapons.calc run data get entity @s Health 1000
    scoreboard players add #now weapons.calc 5
    scoreboard players set #t weapons.calc 10
    scoreboard players operation #now weapons.calc /= #t weapons.calc
    scoreboard players operation #now weapons.calc += #heal weapons.calc
    scoreboard players operation #now weapons.calc < #max weapons.calc
    execute store result entity @s Health float 0.01 run scoreboard players get #now weapons.calc
