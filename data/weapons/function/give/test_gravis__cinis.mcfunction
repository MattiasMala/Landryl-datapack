data modify storage weapons:tmp instance set value {id: "test_gravis__cinis", enchantments: [{}, {}, {}, {}, {}], stats: [{}, {}, {}], speed_tier: 1, damage: {thunder: {min: 55, max: 75}}}
function weapons:instance/new_uid
function weapons:test_gravis__cinis/compute
function weapons:test_gravis__cinis/texts
loot give @s loot weapons:test_gravis__cinis
