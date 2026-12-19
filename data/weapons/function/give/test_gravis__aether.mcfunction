data modify storage weapons:tmp instance set value {id: "test_gravis__aether", enchantments: [{}, {}, {}, {}, {}], stats: [{}, {}, {}, {}, {}], speed_tier: 1, damage: {thunder: {min: 303, max: 413}}}
function weapons:instance/new_uid
function weapons:test_gravis__aether/compute
function weapons:test_gravis__aether/texts
loot give @s loot weapons:test_gravis__aether
