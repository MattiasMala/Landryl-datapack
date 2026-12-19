scoreboard players set #t weapons.calc 0
scoreboard players set #t weapons.calc 2
scoreboard players operation #t weapons.calc *= @s weapons.node.hasta.hunter_s_eye
scoreboard players operation @s weapons.id.criticalRate += #t weapons.calc
scoreboard players set #t weapons.calc -6
scoreboard players operation #t weapons.calc *= @s weapons.node.hasta.trapper
scoreboard players operation @s weapons.id.spellCooldown += #t weapons.calc
scoreboard players set #t weapons.calc 6
scoreboard players operation #t weapons.calc *= @s weapons.node.hasta.long_arm
scoreboard players operation @s weapons.id.spellRange += #t weapons.calc
scoreboard players set #t weapons.calc 40
scoreboard players operation #t weapons.calc *= @s weapons.node.hasta.steady
scoreboard players operation @s weapons.id.rawHealth += #t weapons.calc
scoreboard players set #t weapons.calc 4
scoreboard players operation #t weapons.calc *= @s weapons.node.hasta.grim_edge
scoreboard players operation @s weapons.id.darknessDamage += #t weapons.calc
scoreboard players set #t weapons.calc 10
scoreboard players operation #t weapons.calc *= @s weapons.node.hasta.soul_thirst
scoreboard players operation @s weapons.id.lifeSteal += #t weapons.calc
scoreboard players set #t weapons.calc 6
scoreboard players operation #t weapons.calc *= @s weapons.node.hasta.dread
scoreboard players operation @s weapons.id.criticalDamageBonus += #t weapons.calc
scoreboard players set #t weapons.calc 4
scoreboard players operation #t weapons.calc *= @s weapons.node.hasta.deathless
scoreboard players operation @s weapons.id.darknessDefence += #t weapons.calc
scoreboard players set #t weapons.calc 4
scoreboard players operation #t weapons.calc *= @s weapons.node.hasta.deep_current
scoreboard players operation @s weapons.id.waterDamage += #t weapons.calc
scoreboard players set #t weapons.calc 4
scoreboard players operation #t weapons.calc *= @s weapons.node.hasta.flow
scoreboard players operation @s weapons.id.manaRegen += #t weapons.calc
scoreboard players set #t weapons.calc 4
scoreboard players operation #t weapons.calc *= @s weapons.node.hasta.storm_surge
scoreboard players operation @s weapons.id.thunderDamage += #t weapons.calc
scoreboard players set #t weapons.calc 6
scoreboard players operation #t weapons.calc *= @s weapons.node.hasta.sea_legs
scoreboard players operation @s weapons.id.spellEfficiency += #t weapons.calc
