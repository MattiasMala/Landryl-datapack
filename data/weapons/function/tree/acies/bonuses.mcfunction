scoreboard players set #t weapons.calc 0
scoreboard players set #t weapons.calc 2
scoreboard players operation #t weapons.calc *= @s weapons.node.acies.keen_edge
scoreboard players operation @s weapons.id.criticalRate += #t weapons.calc
scoreboard players set #t weapons.calc 5
scoreboard players operation #t weapons.calc *= @s weapons.node.acies.deep_cuts
scoreboard players operation @s weapons.id.criticalDamageBonus += #t weapons.calc
scoreboard players set #t weapons.calc -3
scoreboard players operation #t weapons.calc *= @s weapons.node.acies.sleight_of_hand
scoreboard players operation @s weapons.id.spellCooldown += #t weapons.calc
scoreboard players set #t weapons.calc 6
scoreboard players operation #t weapons.calc *= @s weapons.node.acies.quick_draw
scoreboard players operation @s weapons.id.spellRange += #t weapons.calc
scoreboard players set #t weapons.calc 4
scoreboard players operation #t weapons.calc *= @s weapons.node.acies.umbral_edge
scoreboard players operation @s weapons.id.darknessDamage += #t weapons.calc
scoreboard players set #t weapons.calc 3
scoreboard players operation #t weapons.calc *= @s weapons.node.acies.veil
scoreboard players operation @s weapons.id.darknessDefence += #t weapons.calc
scoreboard players set #t weapons.calc -5
scoreboard players operation #t weapons.calc *= @s weapons.node.acies.slip_away
scoreboard players operation @s weapons.id.spellCooldown += #t weapons.calc
scoreboard players set #t weapons.calc 8
scoreboard players operation #t weapons.calc *= @s weapons.node.acies.dusk
scoreboard players operation @s weapons.id.rawMaxMana += #t weapons.calc
