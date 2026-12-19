data modify storage weapons:tmp instance set value {id: "test_hasta", enchantments: [{}, {}, {}, {}, {}], stats: [{}, {}, {}, {}, {}, {}, {}], speed_tier: 3, damage: {darkness: {min: 220, max: 300}}}
function weapons:instance/new_uid
function weapons:test_hasta/compute
function weapons:test_hasta/texts
loot give @s loot weapons:test_hasta
