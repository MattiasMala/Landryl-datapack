data modify storage weapons:tmp instance set value {id: "bastion_plate__aether", enchantments: [{}, {}, {}, {}, {}], stats: [{}, {}, {}, {}, {}], skills: {}, element: {earth: true, water: true}}
execute store result score #roll weapons.calc run random value 0..3
execute if score #roll weapons.calc matches 0 run data modify storage weapons:tmp instance.skills.tertiary set value "strength"
execute if score #roll weapons.calc matches 1 run data modify storage weapons:tmp instance.skills.tertiary set value "dexterity"
execute if score #roll weapons.calc matches 2 run data modify storage weapons:tmp instance.skills.tertiary set value "intelligence"
execute if score #roll weapons.calc matches 3 run data modify storage weapons:tmp instance.skills.tertiary set value "agility"
execute store result storage weapons:tmp instance.skills.tertiary_points int 1 run random value 7..11
function weapons:instance/new_uid
function weapons:bastion_plate__aether/compute
function weapons:bastion_plate__aether/texts
loot give @s loot weapons:bastion_plate__aether
