data modify storage weapons:tmp instance set value {id: "test_hasta__viridis", enchantments: [{}, {}, {}, {}, {}], stats: [{}, {}, {}, {}], speed_tier: 3, damage: {darkness: {min: 72, max: 98}}}
function weapons:instance/new_uid
function weapons:test_hasta__viridis/compute
function weapons:test_hasta__viridis/texts
loot give @s loot weapons:test_hasta__viridis
