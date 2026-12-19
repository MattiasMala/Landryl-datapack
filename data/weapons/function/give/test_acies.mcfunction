data modify storage weapons:tmp instance set value {id: "test_acies", enchantments: [{}, {}, {}, {}, {}], stats: [{}, {}, {}, {}, {}, {}, {}], speed_tier: 6, damage: {air: {min: 100, max: 130}}}
function weapons:instance/new_uid
function weapons:test_acies/compute
function weapons:test_acies/texts
loot give @s loot weapons:test_acies
