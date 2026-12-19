data modify storage weapons:tmp instance set value {id: "test_gravis__arcanum", enchantments: [{}, {}, {}, {}, {}], stats: [{}, {}, {}, {}, {}, {}], speed_tier: 1, damage: {thunder: {min: 426, max: 581}}}
function weapons:instance/new_uid
function weapons:test_gravis__arcanum/compute
function weapons:test_gravis__arcanum/texts
loot give @s loot weapons:test_gravis__arcanum
