execute unless score @s weapons.attack matches 3 run return 0
execute unless score @s weapons.a.footwork_moving matches 1 run return 0
scoreboard players operation #footwork.bonus weapons.calc = @s weapons.node.acies.footwork
scoreboard players set #footwork.t weapons.calc 50
scoreboard players operation #footwork.bonus weapons.calc *= #footwork.t weapons.calc
scoreboard players operation #footwork.bonus weapons.calc *= #p.damage weapons.calc
scoreboard players operation #footwork.bonus weapons.calc /= #thousand weapons.calc
scoreboard players operation #p.damage weapons.calc += #footwork.bonus weapons.calc
