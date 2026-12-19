scoreboard players set #t weapons.calc 0
scoreboard players set #t weapons.calc 2
scoreboard players operation #t weapons.calc *= @s weapons.node.gladius.weapon_master
scoreboard players operation @s weapons.id.criticalRate += #t weapons.calc
scoreboard players set #t weapons.calc 40
scoreboard players operation #t weapons.calc *= @s weapons.node.gladius.iron_grip
scoreboard players operation @s weapons.id.rawHealth += #t weapons.calc
scoreboard players set #t weapons.calc 8
scoreboard players operation #t weapons.calc *= @s weapons.node.gladius.follow_through
scoreboard players operation @s weapons.id.criticalDamageBonus += #t weapons.calc
scoreboard players set #t weapons.calc 12
scoreboard players operation #t weapons.calc *= @s weapons.node.gladius.second_wind
scoreboard players operation @s weapons.id.lifeSteal += #t weapons.calc
scoreboard players set #t weapons.calc 4
scoreboard players operation #t weapons.calc *= @s weapons.node.gladius.zeal
scoreboard players operation @s weapons.id.lightDamage += #t weapons.calc
scoreboard players set #t weapons.calc 5
scoreboard players operation #t weapons.calc *= @s weapons.node.gladius.faith
scoreboard players operation @s weapons.id.healingEfficiency += #t weapons.calc
scoreboard players set #t weapons.calc 5
scoreboard players operation #t weapons.calc *= @s weapons.node.gladius.aegis
scoreboard players operation @s weapons.id.lightDefence += #t weapons.calc
scoreboard players set #t weapons.calc 10
scoreboard players operation #t weapons.calc *= @s weapons.node.gladius.devotion
scoreboard players operation @s weapons.id.healthRegenRaw += #t weapons.calc
scoreboard players set #t weapons.calc 4
scoreboard players operation #t weapons.calc *= @s weapons.node.gladius.gale_edge
scoreboard players operation @s weapons.id.airDamage += #t weapons.calc
scoreboard players set #t weapons.calc -3
scoreboard players operation #t weapons.calc *= @s weapons.node.gladius.light_feet
scoreboard players operation @s weapons.id.spellCooldown += #t weapons.calc
scoreboard players set #t weapons.calc 8
scoreboard players operation #t weapons.calc *= @s weapons.node.gladius.breath_control
scoreboard players operation @s weapons.id.rawMaxMana += #t weapons.calc
