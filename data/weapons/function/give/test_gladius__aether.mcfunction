data modify storage weapons:tmp instance set value {id: "test_gladius__aether", enchantments: [{}, {}, {}, {}, {}], stats: [{}, {}, {}, {}, {}], speed_tier: 4, damage: {earth: {min: 50, max: 64}, water: {min: 50, max: 64}}}
function weapons:instance/new_uid
function weapons:test_gladius__aether/compute
function weapons:test_gladius__aether/texts
loot give @s loot weapons:test_gladius__aether
