data modify storage weapons:tmp instance set value {id: "umbral_greaves__arcanum", enchantments: [{}, {}, {}, {}, {}], stats: [{}, {}, {}, {}, {}, {}], skills: {}, element: {darkness: true}}
execute store result score #roll weapons.calc run random value 0..3
execute if score #roll weapons.calc matches 0 run data modify storage weapons:tmp instance.skills.tertiary set value "strength"
execute if score #roll weapons.calc matches 1 run data modify storage weapons:tmp instance.skills.tertiary set value "dexterity"
execute if score #roll weapons.calc matches 2 run data modify storage weapons:tmp instance.skills.tertiary set value "intelligence"
execute if score #roll weapons.calc matches 3 run data modify storage weapons:tmp instance.skills.tertiary set value "defence"
execute store result storage weapons:tmp instance.skills.tertiary_points int 1 run random value 9..13
function weapons:instance/new_uid
function weapons:umbral_greaves__arcanum/compute
function weapons:umbral_greaves__arcanum/texts
loot give @s loot weapons:umbral_greaves__arcanum
