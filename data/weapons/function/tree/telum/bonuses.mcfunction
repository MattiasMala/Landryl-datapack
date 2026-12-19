scoreboard players set #t weapons.calc 0
scoreboard players set #t weapons.calc 2
scoreboard players operation #t weapons.calc *= @s weapons.node.telum.eagle_eye
scoreboard players operation @s weapons.id.criticalRate += #t weapons.calc
scoreboard players set #t weapons.calc 8
scoreboard players operation #t weapons.calc *= @s weapons.node.telum.steady_hand
scoreboard players operation @s weapons.id.spellRange += #t weapons.calc
scoreboard players set #t weapons.calc 6
scoreboard players operation #t weapons.calc *= @s weapons.node.telum.deadly_aim
scoreboard players operation @s weapons.id.criticalDamageBonus += #t weapons.calc
scoreboard players set #t weapons.calc 8
scoreboard players operation #t weapons.calc *= @s weapons.node.telum.fletcher
scoreboard players operation @s weapons.id.spellHoming += #t weapons.calc
scoreboard players set #t weapons.calc 10
scoreboard players operation #t weapons.calc *= @s weapons.node.telum.long_leash
scoreboard players operation @s weapons.id.spellDuration += #t weapons.calc
scoreboard players set #t weapons.calc -5
scoreboard players operation #t weapons.calc *= @s weapons.node.telum.trainer
scoreboard players operation @s weapons.id.spellCooldown += #t weapons.calc
scoreboard players set #t weapons.calc 4
scoreboard players operation #t weapons.calc *= @s weapons.node.telum.black_powder
scoreboard players operation @s weapons.id.fireDamage += #t weapons.calc
scoreboard players set #t weapons.calc 10
scoreboard players operation #t weapons.calc *= @s weapons.node.telum.long_fuse
scoreboard players operation @s weapons.id.spellDuration += #t weapons.calc
scoreboard players set #t weapons.calc 6
scoreboard players operation #t weapons.calc *= @s weapons.node.telum.wide_blast
scoreboard players operation @s weapons.id.spellRange += #t weapons.calc
scoreboard players set #t weapons.calc -4
scoreboard players operation #t weapons.calc *= @s weapons.node.telum.tinkerer
scoreboard players operation @s weapons.id.spellCooldown += #t weapons.calc
