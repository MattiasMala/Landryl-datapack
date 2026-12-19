scoreboard players set #t weapons.calc 0
scoreboard players set #t weapons.calc 4
scoreboard players operation #t weapons.calc *= @s weapons.node.focus.ember
scoreboard players operation @s weapons.id.fireDamage += #t weapons.calc
scoreboard players set #t weapons.calc 8
scoreboard players operation #t weapons.calc *= @s weapons.node.focus.fan_the_flames
scoreboard players operation @s weapons.id.spellDuration += #t weapons.calc
scoreboard players set #t weapons.calc 3
scoreboard players operation #t weapons.calc *= @s weapons.node.focus.combustion
scoreboard players operation @s weapons.id.criticalRate += #t weapons.calc
scoreboard players set #t weapons.calc 8
scoreboard players operation #t weapons.calc *= @s weapons.node.focus.inner_fire
scoreboard players operation @s weapons.id.rawMaxMana += #t weapons.calc
scoreboard players set #t weapons.calc 10
scoreboard players operation #t weapons.calc *= @s weapons.node.focus.deep_well
scoreboard players operation @s weapons.id.rawMaxMana += #t weapons.calc
scoreboard players set #t weapons.calc -4
scoreboard players operation #t weapons.calc *= @s weapons.node.focus.efficiency
scoreboard players operation @s weapons.id.spellCost += #t weapons.calc
scoreboard players set #t weapons.calc 3
scoreboard players operation #t weapons.calc *= @s weapons.node.focus.flow
scoreboard players operation @s weapons.id.manaRegen += #t weapons.calc
scoreboard players set #t weapons.calc 10
scoreboard players operation #t weapons.calc *= @s weapons.node.focus.seeker
scoreboard players operation @s weapons.id.spellHoming += #t weapons.calc
scoreboard players set #t weapons.calc 5
scoreboard players operation #t weapons.calc *= @s weapons.node.focus.grace
scoreboard players operation @s weapons.id.healingEfficiency += #t weapons.calc
scoreboard players set #t weapons.calc 8
scoreboard players operation #t weapons.calc *= @s weapons.node.focus.blessing
scoreboard players operation @s weapons.id.spellEfficiency += #t weapons.calc
scoreboard players set #t weapons.calc 4
scoreboard players operation #t weapons.calc *= @s weapons.node.focus.radiance
scoreboard players operation @s weapons.id.lightDamage += #t weapons.calc
scoreboard players set #t weapons.calc 10
scoreboard players operation #t weapons.calc *= @s weapons.node.focus.vigil
scoreboard players operation @s weapons.id.healthRegenRaw += #t weapons.calc
