data modify storage weapons:tmp instance set value {id: "test_telum__viridis", enchantments: [{}, {}, {}, {}, {}], stats: [{}, {}, {}, {}], speed_tier: 3, damage: {light: {min: 65, max: 91}}}
function weapons:instance/new_uid
function weapons:test_telum__viridis/compute
function weapons:test_telum__viridis/texts
loot give @s loot weapons:test_telum__viridis
