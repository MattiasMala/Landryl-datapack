scoreboard players operation #elapsed weapons.calc = @s weapons.dummy.last_time
scoreboard players operation #elapsed weapons.calc -= @s weapons.dummy.first
scoreboard players operation #elapsed weapons.calc += @s weapons.dummy.interval
scoreboard players operation @s weapons.dummy.dps = @s weapons.dummy.total
scoreboard players operation @s weapons.dummy.dps /= #elapsed weapons.calc
scoreboard players operation @s weapons.dummy.dps *= #twenty weapons.calc
scoreboard players operation #rest weapons.calc = @s weapons.dummy.total
scoreboard players operation #rest weapons.calc %= #elapsed weapons.calc
scoreboard players operation #rest weapons.calc *= #twenty weapons.calc
scoreboard players operation #rest weapons.calc /= #elapsed weapons.calc
scoreboard players operation @s weapons.dummy.dps += #rest weapons.calc
scoreboard players set @a[tag=weapons.looker, limit=1] weapons.looking 3
execute if score @s weapons.dummy.crit matches 1 run return run title @a[tag=weapons.looker, limit=1] actionbar [{text: "DPS ", color: "gray"}, {score: {name: "@s", objective: "weapons.dummy.dps"}, color: "gold"}, {text: "   Total ", color: "gray"}, {score: {name: "@s", objective: "weapons.dummy.total"}, color: "white"}, {text: "   Hit ", color: "gray"}, {score: {name: "@s", objective: "weapons.dummy.hit"}, color: "yellow"}, {text: " Crit", color: "yellow"}]
title @a[tag=weapons.looker, limit=1] actionbar [{text: "DPS ", color: "gray"}, {score: {name: "@s", objective: "weapons.dummy.dps"}, color: "gold"}, {text: "   Total ", color: "gray"}, {score: {name: "@s", objective: "weapons.dummy.total"}, color: "white"}, {text: "   Hit ", color: "gray"}, {score: {name: "@s", objective: "weapons.dummy.hit"}, color: "white"}]
