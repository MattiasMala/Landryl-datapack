function weapons:text/width
scoreboard players operation #px weapons.calc = #free weapons.calc
scoreboard players operation #px weapons.calc -= #width weapons.calc
data modify storage weapons:tmp line set value {text: "", extra: []}
execute if score #px weapons.calc matches 256.. run data modify storage weapons:tmp line.extra append value {text: "\U000d0100", font: "minecraft:space"}
execute if score #px weapons.calc matches 256.. run scoreboard players remove #px weapons.calc 256
execute if score #px weapons.calc matches 128.. run data modify storage weapons:tmp line.extra append value {text: "\U000d0080", font: "minecraft:space"}
execute if score #px weapons.calc matches 128.. run scoreboard players remove #px weapons.calc 128
execute if score #px weapons.calc matches 64.. run data modify storage weapons:tmp line.extra append value {text: "\U000d0040", font: "minecraft:space"}
execute if score #px weapons.calc matches 64.. run scoreboard players remove #px weapons.calc 64
execute if score #px weapons.calc matches 32.. run data modify storage weapons:tmp line.extra append value {text: "\U000d0020", font: "minecraft:space"}
execute if score #px weapons.calc matches 32.. run scoreboard players remove #px weapons.calc 32
execute if score #px weapons.calc matches 16.. run data modify storage weapons:tmp line.extra append value {text: "\U000d0010", font: "minecraft:space"}
execute if score #px weapons.calc matches 16.. run scoreboard players remove #px weapons.calc 16
execute if score #px weapons.calc matches 8.. run data modify storage weapons:tmp line.extra append value {text: "\U000d0008", font: "minecraft:space"}
execute if score #px weapons.calc matches 8.. run scoreboard players remove #px weapons.calc 8
execute if score #px weapons.calc matches 4.. run data modify storage weapons:tmp line.extra append value {text: "\U000d0004", font: "minecraft:space"}
execute if score #px weapons.calc matches 4.. run scoreboard players remove #px weapons.calc 4
execute if score #px weapons.calc matches 2.. run data modify storage weapons:tmp line.extra append value {text: "\U000d0002", font: "minecraft:space"}
execute if score #px weapons.calc matches 2.. run scoreboard players remove #px weapons.calc 2
execute if score #px weapons.calc matches 1.. run data modify storage weapons:tmp line.extra append value {text: "\U000d0001", font: "minecraft:space"}
execute if score #px weapons.calc matches 1.. run scoreboard players remove #px weapons.calc 1
data modify storage weapons:tmp line.extra append value {text: "", font: "minecraft:language/landryl"}
data modify storage weapons:tmp line.extra[-1].text set from storage weapons:tmp string
data modify storage weapons:tmp line.extra[-1].color set from storage weapons:tmp color
