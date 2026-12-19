data modify storage weapons:tmp instance set value {id: "test_gladius", enchantments: [{}, {}, {}, {}, {}], stats: [{}, {}, {}, {}, {}, {}, {}], speed_tier: 4, damage: {earth: {min: 90, max: 115}, water: {min: 90, max: 115}}}
function weapons:instance/new_uid
function weapons:test_gladius/compute
function weapons:test_gladius/texts
loot give @s loot weapons:test_gladius
