data modify storage weapons:tmp instance set value {id: "test_telum__aether", enchantments: [{}, {}, {}, {}, {}], stats: [{}, {}, {}, {}, {}], speed_tier: 3, damage: {light: {min: 110, max: 154}}}
function weapons:instance/new_uid
function weapons:test_telum__aether/compute
function weapons:test_telum__aether/texts
loot give @s loot weapons:test_telum__aether
