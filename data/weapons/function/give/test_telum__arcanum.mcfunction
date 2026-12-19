data modify storage weapons:tmp instance set value {id: "test_telum__arcanum", enchantments: [{}, {}, {}, {}, {}], stats: [{}, {}, {}, {}, {}, {}], speed_tier: 3, damage: {light: {min: 155, max: 217}}}
function weapons:instance/new_uid
function weapons:test_telum__arcanum/compute
function weapons:test_telum__arcanum/texts
loot give @s loot weapons:test_telum__arcanum
