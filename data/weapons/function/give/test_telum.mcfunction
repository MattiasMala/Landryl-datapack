data modify storage weapons:tmp instance set value {id: "test_telum", enchantments: [{}, {}, {}, {}, {}], stats: [{}, {}, {}, {}, {}, {}, {}], speed_tier: 3, damage: {light: {min: 200, max: 280}}}
function weapons:instance/new_uid
function weapons:test_telum/compute
function weapons:test_telum/texts
loot give @s loot weapons:test_telum
