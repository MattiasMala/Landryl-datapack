data modify storage weapons:tmp instance set value {id: "test_hasta__aether", enchantments: [{}, {}, {}, {}, {}], stats: [{}, {}, {}, {}, {}], speed_tier: 3, damage: {darkness: {min: 121, max: 165}}}
function weapons:instance/new_uid
function weapons:test_hasta__aether/compute
function weapons:test_hasta__aether/texts
loot give @s loot weapons:test_hasta__aether
