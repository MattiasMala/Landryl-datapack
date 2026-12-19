scoreboard players set #min weapons.calc 0
scoreboard players set #max weapons.calc 0
execute store result score #t weapons.calc run data get storage weapons:tmp instance.damage.earth.min
scoreboard players operation #min weapons.calc += #t weapons.calc
execute store result score #t weapons.calc run data get storage weapons:tmp instance.damage.earth.max
scoreboard players operation #max weapons.calc += #t weapons.calc
data remove storage weapons:tmp instance.damage.earth
execute store result score #t weapons.calc run data get storage weapons:tmp instance.damage.thunder.min
scoreboard players operation #min weapons.calc += #t weapons.calc
execute store result score #t weapons.calc run data get storage weapons:tmp instance.damage.thunder.max
scoreboard players operation #max weapons.calc += #t weapons.calc
data remove storage weapons:tmp instance.damage.thunder
execute store result score #t weapons.calc run data get storage weapons:tmp instance.damage.water.min
scoreboard players operation #min weapons.calc += #t weapons.calc
execute store result score #t weapons.calc run data get storage weapons:tmp instance.damage.water.max
scoreboard players operation #max weapons.calc += #t weapons.calc
data remove storage weapons:tmp instance.damage.water
execute store result score #t weapons.calc run data get storage weapons:tmp instance.damage.fire.min
scoreboard players operation #min weapons.calc += #t weapons.calc
execute store result score #t weapons.calc run data get storage weapons:tmp instance.damage.fire.max
scoreboard players operation #max weapons.calc += #t weapons.calc
data remove storage weapons:tmp instance.damage.fire
execute store result score #t weapons.calc run data get storage weapons:tmp instance.damage.air.min
scoreboard players operation #min weapons.calc += #t weapons.calc
execute store result score #t weapons.calc run data get storage weapons:tmp instance.damage.air.max
scoreboard players operation #max weapons.calc += #t weapons.calc
data remove storage weapons:tmp instance.damage.air
data modify storage weapons:tmp instance.damage.elemental set value {min: 0, max: 0}
execute store result storage weapons:tmp instance.damage.elemental.min int 1 run scoreboard players get #min weapons.calc
execute store result storage weapons:tmp instance.damage.elemental.max int 1 run scoreboard players get #max weapons.calc
tellraw @s [{text: "Earth, Thunder, Water, Fire and Air together: Elemental damage ", color: "light_purple"}, {score: {name: "#min", objective: "weapons.calc"}}, "-", {score: {name: "#max", objective: "weapons.calc"}}]
