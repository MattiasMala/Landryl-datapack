scoreboard players set #t weapons.calc 10
scoreboard players operation #t weapons.calc *= @s weapons.id.spellCooldown
scoreboard players set #u weapons.calc -3
scoreboard players operation #u weapons.calc *= @s weapons.skill.dexterity
scoreboard players operation #t weapons.calc += #u weapons.calc
scoreboard players add #t weapons.calc 1000
execute if score #t weapons.calc matches ..299 run scoreboard players set #t weapons.calc 300
scoreboard players operation #cooldown weapons.calc *= #t weapons.calc
scoreboard players operation #cooldown weapons.calc /= #thousand weapons.calc
function weapons:ability/cooldown
