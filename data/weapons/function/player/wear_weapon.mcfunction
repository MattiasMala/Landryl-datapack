function weapons:player/style with storage weapons:tmp instance
execute unless function weapons:player/apex run return 0
function weapons:instance/compute with storage weapons:tmp instance
function weapons:instance/identifications with storage weapons:tmp instance
execute store result score @s weapons.damage.earth.min run data get storage weapons:tmp instance.damage.earth.min
execute store result score @s weapons.damage.earth.max run data get storage weapons:tmp instance.damage.earth.max
execute store result score @s weapons.damage.thunder.min run data get storage weapons:tmp instance.damage.thunder.min
execute store result score @s weapons.damage.thunder.max run data get storage weapons:tmp instance.damage.thunder.max
execute store result score @s weapons.damage.water.min run data get storage weapons:tmp instance.damage.water.min
execute store result score @s weapons.damage.water.max run data get storage weapons:tmp instance.damage.water.max
execute store result score @s weapons.damage.fire.min run data get storage weapons:tmp instance.damage.fire.min
execute store result score @s weapons.damage.fire.max run data get storage weapons:tmp instance.damage.fire.max
execute store result score @s weapons.damage.air.min run data get storage weapons:tmp instance.damage.air.min
execute store result score @s weapons.damage.air.max run data get storage weapons:tmp instance.damage.air.max
execute store result score @s weapons.damage.light.min run data get storage weapons:tmp instance.damage.light.min
execute store result score @s weapons.damage.light.max run data get storage weapons:tmp instance.damage.light.max
execute store result score @s weapons.damage.darkness.min run data get storage weapons:tmp instance.damage.darkness.min
execute store result score @s weapons.damage.darkness.max run data get storage weapons:tmp instance.damage.darkness.max
execute store result score @s weapons.damage.elemental.min run data get storage weapons:tmp instance.damage.elemental.min
execute store result score @s weapons.damage.elemental.max run data get storage weapons:tmp instance.damage.elemental.max
execute store result score @s weapons.speed_tier run data get storage weapons:tmp instance.speed_tier
execute if data storage weapons:tmp model{category: "focus"} run scoreboard players set @s weapons.attack 1
execute if data storage weapons:tmp model{category: "focus"} run function weapons:tree/focus/bonuses
execute if data storage weapons:tmp model{category: "telum"} run scoreboard players set @s weapons.attack 2
execute if data storage weapons:tmp model{category: "telum"} run function weapons:tree/telum/bonuses
execute if data storage weapons:tmp model{category: "acies"} run scoreboard players set @s weapons.attack 3
execute if data storage weapons:tmp model{category: "acies"} run function weapons:tree/acies/bonuses
execute if data storage weapons:tmp model{category: "gladius"} run scoreboard players set @s weapons.attack 4
execute if data storage weapons:tmp model{category: "gladius"} run function weapons:tree/gladius/bonuses
execute if data storage weapons:tmp model{category: "gravis"} run scoreboard players set @s weapons.attack 5
execute if data storage weapons:tmp model{category: "gravis"} run function weapons:tree/gravis/bonuses
execute if data storage weapons:tmp model{category: "hasta"} run scoreboard players set @s weapons.attack 6
execute if data storage weapons:tmp model{category: "hasta"} run function weapons:tree/hasta/bonuses
data remove storage weapons:tmp current
data modify storage weapons:tmp current set from storage weapons:tmp instance.enchantments[0]
execute if data storage weapons:tmp current{id: "aqua_affinity"} store result score @s weapons.enchantment.aqua_affinity run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "bane_of_arthropods"} store result score @s weapons.enchantment.bane_of_arthropods run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "binding_curse"} store result score @s weapons.enchantment.binding_curse run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "blast_protection"} store result score @s weapons.enchantment.blast_protection run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "breach"} store result score @s weapons.enchantment.breach run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "channeling"} store result score @s weapons.enchantment.channeling run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "density"} store result score @s weapons.enchantment.density run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "depth_strider"} store result score @s weapons.enchantment.depth_strider run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "efficiency"} store result score @s weapons.enchantment.efficiency run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "feather_falling"} store result score @s weapons.enchantment.feather_falling run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "fire_aspect"} store result score @s weapons.enchantment.fire_aspect run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "fire_protection"} store result score @s weapons.enchantment.fire_protection run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "flame"} store result score @s weapons.enchantment.flame run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "fortune"} store result score @s weapons.enchantment.fortune run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "frost_walker"} store result score @s weapons.enchantment.frost_walker run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "impaling"} store result score @s weapons.enchantment.impaling run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "infinity"} store result score @s weapons.enchantment.infinity run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "knockback"} store result score @s weapons.enchantment.knockback run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "looting"} store result score @s weapons.enchantment.looting run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "loyalty"} store result score @s weapons.enchantment.loyalty run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "luck_of_the_sea"} store result score @s weapons.enchantment.luck_of_the_sea run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "lunge"} store result score @s weapons.enchantment.lunge run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "lure"} store result score @s weapons.enchantment.lure run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "mending"} store result score @s weapons.enchantment.mending run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "multishot"} store result score @s weapons.enchantment.multishot run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "piercing"} store result score @s weapons.enchantment.piercing run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "power"} store result score @s weapons.enchantment.power run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "projectile_protection"} store result score @s weapons.enchantment.projectile_protection run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "protection"} store result score @s weapons.enchantment.protection run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "punch"} store result score @s weapons.enchantment.punch run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "quick_charge"} store result score @s weapons.enchantment.quick_charge run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "respiration"} store result score @s weapons.enchantment.respiration run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "riptide"} store result score @s weapons.enchantment.riptide run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "sharpness"} store result score @s weapons.enchantment.sharpness run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "silk_touch"} store result score @s weapons.enchantment.silk_touch run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "smite"} store result score @s weapons.enchantment.smite run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "soul_speed"} store result score @s weapons.enchantment.soul_speed run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "sweeping_edge"} store result score @s weapons.enchantment.sweeping_edge run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "swift_sneak"} store result score @s weapons.enchantment.swift_sneak run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "thorns"} store result score @s weapons.enchantment.thorns run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "unbreaking"} store result score @s weapons.enchantment.unbreaking run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "vanishing_curse"} store result score @s weapons.enchantment.vanishing_curse run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "wind_burst"} store result score @s weapons.enchantment.wind_burst run data get storage weapons:tmp current.level
data remove storage weapons:tmp current
data modify storage weapons:tmp current set from storage weapons:tmp instance.enchantments[1]
execute if data storage weapons:tmp current{id: "aqua_affinity"} store result score @s weapons.enchantment.aqua_affinity run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "bane_of_arthropods"} store result score @s weapons.enchantment.bane_of_arthropods run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "binding_curse"} store result score @s weapons.enchantment.binding_curse run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "blast_protection"} store result score @s weapons.enchantment.blast_protection run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "breach"} store result score @s weapons.enchantment.breach run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "channeling"} store result score @s weapons.enchantment.channeling run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "density"} store result score @s weapons.enchantment.density run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "depth_strider"} store result score @s weapons.enchantment.depth_strider run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "efficiency"} store result score @s weapons.enchantment.efficiency run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "feather_falling"} store result score @s weapons.enchantment.feather_falling run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "fire_aspect"} store result score @s weapons.enchantment.fire_aspect run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "fire_protection"} store result score @s weapons.enchantment.fire_protection run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "flame"} store result score @s weapons.enchantment.flame run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "fortune"} store result score @s weapons.enchantment.fortune run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "frost_walker"} store result score @s weapons.enchantment.frost_walker run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "impaling"} store result score @s weapons.enchantment.impaling run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "infinity"} store result score @s weapons.enchantment.infinity run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "knockback"} store result score @s weapons.enchantment.knockback run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "looting"} store result score @s weapons.enchantment.looting run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "loyalty"} store result score @s weapons.enchantment.loyalty run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "luck_of_the_sea"} store result score @s weapons.enchantment.luck_of_the_sea run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "lunge"} store result score @s weapons.enchantment.lunge run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "lure"} store result score @s weapons.enchantment.lure run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "mending"} store result score @s weapons.enchantment.mending run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "multishot"} store result score @s weapons.enchantment.multishot run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "piercing"} store result score @s weapons.enchantment.piercing run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "power"} store result score @s weapons.enchantment.power run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "projectile_protection"} store result score @s weapons.enchantment.projectile_protection run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "protection"} store result score @s weapons.enchantment.protection run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "punch"} store result score @s weapons.enchantment.punch run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "quick_charge"} store result score @s weapons.enchantment.quick_charge run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "respiration"} store result score @s weapons.enchantment.respiration run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "riptide"} store result score @s weapons.enchantment.riptide run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "sharpness"} store result score @s weapons.enchantment.sharpness run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "silk_touch"} store result score @s weapons.enchantment.silk_touch run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "smite"} store result score @s weapons.enchantment.smite run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "soul_speed"} store result score @s weapons.enchantment.soul_speed run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "sweeping_edge"} store result score @s weapons.enchantment.sweeping_edge run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "swift_sneak"} store result score @s weapons.enchantment.swift_sneak run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "thorns"} store result score @s weapons.enchantment.thorns run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "unbreaking"} store result score @s weapons.enchantment.unbreaking run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "vanishing_curse"} store result score @s weapons.enchantment.vanishing_curse run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "wind_burst"} store result score @s weapons.enchantment.wind_burst run data get storage weapons:tmp current.level
data remove storage weapons:tmp current
data modify storage weapons:tmp current set from storage weapons:tmp instance.enchantments[2]
execute if data storage weapons:tmp current{id: "aqua_affinity"} store result score @s weapons.enchantment.aqua_affinity run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "bane_of_arthropods"} store result score @s weapons.enchantment.bane_of_arthropods run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "binding_curse"} store result score @s weapons.enchantment.binding_curse run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "blast_protection"} store result score @s weapons.enchantment.blast_protection run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "breach"} store result score @s weapons.enchantment.breach run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "channeling"} store result score @s weapons.enchantment.channeling run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "density"} store result score @s weapons.enchantment.density run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "depth_strider"} store result score @s weapons.enchantment.depth_strider run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "efficiency"} store result score @s weapons.enchantment.efficiency run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "feather_falling"} store result score @s weapons.enchantment.feather_falling run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "fire_aspect"} store result score @s weapons.enchantment.fire_aspect run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "fire_protection"} store result score @s weapons.enchantment.fire_protection run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "flame"} store result score @s weapons.enchantment.flame run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "fortune"} store result score @s weapons.enchantment.fortune run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "frost_walker"} store result score @s weapons.enchantment.frost_walker run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "impaling"} store result score @s weapons.enchantment.impaling run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "infinity"} store result score @s weapons.enchantment.infinity run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "knockback"} store result score @s weapons.enchantment.knockback run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "looting"} store result score @s weapons.enchantment.looting run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "loyalty"} store result score @s weapons.enchantment.loyalty run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "luck_of_the_sea"} store result score @s weapons.enchantment.luck_of_the_sea run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "lunge"} store result score @s weapons.enchantment.lunge run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "lure"} store result score @s weapons.enchantment.lure run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "mending"} store result score @s weapons.enchantment.mending run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "multishot"} store result score @s weapons.enchantment.multishot run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "piercing"} store result score @s weapons.enchantment.piercing run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "power"} store result score @s weapons.enchantment.power run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "projectile_protection"} store result score @s weapons.enchantment.projectile_protection run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "protection"} store result score @s weapons.enchantment.protection run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "punch"} store result score @s weapons.enchantment.punch run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "quick_charge"} store result score @s weapons.enchantment.quick_charge run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "respiration"} store result score @s weapons.enchantment.respiration run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "riptide"} store result score @s weapons.enchantment.riptide run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "sharpness"} store result score @s weapons.enchantment.sharpness run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "silk_touch"} store result score @s weapons.enchantment.silk_touch run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "smite"} store result score @s weapons.enchantment.smite run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "soul_speed"} store result score @s weapons.enchantment.soul_speed run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "sweeping_edge"} store result score @s weapons.enchantment.sweeping_edge run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "swift_sneak"} store result score @s weapons.enchantment.swift_sneak run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "thorns"} store result score @s weapons.enchantment.thorns run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "unbreaking"} store result score @s weapons.enchantment.unbreaking run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "vanishing_curse"} store result score @s weapons.enchantment.vanishing_curse run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "wind_burst"} store result score @s weapons.enchantment.wind_burst run data get storage weapons:tmp current.level
data remove storage weapons:tmp current
data modify storage weapons:tmp current set from storage weapons:tmp instance.enchantments[3]
execute if data storage weapons:tmp current{id: "aqua_affinity"} store result score @s weapons.enchantment.aqua_affinity run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "bane_of_arthropods"} store result score @s weapons.enchantment.bane_of_arthropods run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "binding_curse"} store result score @s weapons.enchantment.binding_curse run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "blast_protection"} store result score @s weapons.enchantment.blast_protection run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "breach"} store result score @s weapons.enchantment.breach run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "channeling"} store result score @s weapons.enchantment.channeling run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "density"} store result score @s weapons.enchantment.density run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "depth_strider"} store result score @s weapons.enchantment.depth_strider run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "efficiency"} store result score @s weapons.enchantment.efficiency run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "feather_falling"} store result score @s weapons.enchantment.feather_falling run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "fire_aspect"} store result score @s weapons.enchantment.fire_aspect run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "fire_protection"} store result score @s weapons.enchantment.fire_protection run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "flame"} store result score @s weapons.enchantment.flame run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "fortune"} store result score @s weapons.enchantment.fortune run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "frost_walker"} store result score @s weapons.enchantment.frost_walker run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "impaling"} store result score @s weapons.enchantment.impaling run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "infinity"} store result score @s weapons.enchantment.infinity run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "knockback"} store result score @s weapons.enchantment.knockback run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "looting"} store result score @s weapons.enchantment.looting run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "loyalty"} store result score @s weapons.enchantment.loyalty run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "luck_of_the_sea"} store result score @s weapons.enchantment.luck_of_the_sea run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "lunge"} store result score @s weapons.enchantment.lunge run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "lure"} store result score @s weapons.enchantment.lure run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "mending"} store result score @s weapons.enchantment.mending run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "multishot"} store result score @s weapons.enchantment.multishot run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "piercing"} store result score @s weapons.enchantment.piercing run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "power"} store result score @s weapons.enchantment.power run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "projectile_protection"} store result score @s weapons.enchantment.projectile_protection run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "protection"} store result score @s weapons.enchantment.protection run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "punch"} store result score @s weapons.enchantment.punch run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "quick_charge"} store result score @s weapons.enchantment.quick_charge run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "respiration"} store result score @s weapons.enchantment.respiration run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "riptide"} store result score @s weapons.enchantment.riptide run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "sharpness"} store result score @s weapons.enchantment.sharpness run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "silk_touch"} store result score @s weapons.enchantment.silk_touch run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "smite"} store result score @s weapons.enchantment.smite run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "soul_speed"} store result score @s weapons.enchantment.soul_speed run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "sweeping_edge"} store result score @s weapons.enchantment.sweeping_edge run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "swift_sneak"} store result score @s weapons.enchantment.swift_sneak run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "thorns"} store result score @s weapons.enchantment.thorns run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "unbreaking"} store result score @s weapons.enchantment.unbreaking run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "vanishing_curse"} store result score @s weapons.enchantment.vanishing_curse run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "wind_burst"} store result score @s weapons.enchantment.wind_burst run data get storage weapons:tmp current.level
data remove storage weapons:tmp current
data modify storage weapons:tmp current set from storage weapons:tmp instance.enchantments[4]
execute if data storage weapons:tmp current{id: "aqua_affinity"} store result score @s weapons.enchantment.aqua_affinity run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "bane_of_arthropods"} store result score @s weapons.enchantment.bane_of_arthropods run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "binding_curse"} store result score @s weapons.enchantment.binding_curse run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "blast_protection"} store result score @s weapons.enchantment.blast_protection run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "breach"} store result score @s weapons.enchantment.breach run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "channeling"} store result score @s weapons.enchantment.channeling run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "density"} store result score @s weapons.enchantment.density run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "depth_strider"} store result score @s weapons.enchantment.depth_strider run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "efficiency"} store result score @s weapons.enchantment.efficiency run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "feather_falling"} store result score @s weapons.enchantment.feather_falling run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "fire_aspect"} store result score @s weapons.enchantment.fire_aspect run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "fire_protection"} store result score @s weapons.enchantment.fire_protection run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "flame"} store result score @s weapons.enchantment.flame run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "fortune"} store result score @s weapons.enchantment.fortune run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "frost_walker"} store result score @s weapons.enchantment.frost_walker run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "impaling"} store result score @s weapons.enchantment.impaling run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "infinity"} store result score @s weapons.enchantment.infinity run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "knockback"} store result score @s weapons.enchantment.knockback run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "looting"} store result score @s weapons.enchantment.looting run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "loyalty"} store result score @s weapons.enchantment.loyalty run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "luck_of_the_sea"} store result score @s weapons.enchantment.luck_of_the_sea run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "lunge"} store result score @s weapons.enchantment.lunge run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "lure"} store result score @s weapons.enchantment.lure run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "mending"} store result score @s weapons.enchantment.mending run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "multishot"} store result score @s weapons.enchantment.multishot run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "piercing"} store result score @s weapons.enchantment.piercing run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "power"} store result score @s weapons.enchantment.power run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "projectile_protection"} store result score @s weapons.enchantment.projectile_protection run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "protection"} store result score @s weapons.enchantment.protection run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "punch"} store result score @s weapons.enchantment.punch run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "quick_charge"} store result score @s weapons.enchantment.quick_charge run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "respiration"} store result score @s weapons.enchantment.respiration run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "riptide"} store result score @s weapons.enchantment.riptide run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "sharpness"} store result score @s weapons.enchantment.sharpness run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "silk_touch"} store result score @s weapons.enchantment.silk_touch run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "smite"} store result score @s weapons.enchantment.smite run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "soul_speed"} store result score @s weapons.enchantment.soul_speed run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "sweeping_edge"} store result score @s weapons.enchantment.sweeping_edge run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "swift_sneak"} store result score @s weapons.enchantment.swift_sneak run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "thorns"} store result score @s weapons.enchantment.thorns run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "unbreaking"} store result score @s weapons.enchantment.unbreaking run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "vanishing_curse"} store result score @s weapons.enchantment.vanishing_curse run data get storage weapons:tmp current.level
execute if data storage weapons:tmp current{id: "wind_burst"} store result score @s weapons.enchantment.wind_burst run data get storage weapons:tmp current.level
data modify storage weapons:tmp piece set from storage weapons:tmp instance.damage
function weapons:player/piece
