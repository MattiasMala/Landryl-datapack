data modify storage weapons:tmp instance set value {id: "test_gravis__viridis", enchantments: [{}, {}, {}, {}, {}], stats: [{}, {}, {}, {}], speed_tier: 1, damage: {thunder: {min: 179, max: 244}}}
function weapons:instance/new_uid
function weapons:test_gravis__viridis/compute
function weapons:test_gravis__viridis/texts
loot give @s loot weapons:test_gravis__viridis
