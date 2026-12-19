data modify storage weapons:tmp instance set value {id: "test_gladius__viridis", enchantments: [{}, {}, {}, {}, {}], stats: [{}, {}, {}, {}], speed_tier: 4, damage: {earth: {min: 30, max: 38}, water: {min: 30, max: 38}}}
function weapons:instance/new_uid
function weapons:test_gladius__viridis/compute
function weapons:test_gladius__viridis/texts
loot give @s loot weapons:test_gladius__viridis
