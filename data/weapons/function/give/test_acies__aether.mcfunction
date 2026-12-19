data modify storage weapons:tmp instance set value {id: "test_acies__aether", enchantments: [{}, {}, {}, {}, {}], stats: [{}, {}, {}, {}, {}], speed_tier: 6, damage: {air: {min: 55, max: 72}}}
function weapons:instance/new_uid
function weapons:test_acies__aether/compute
function weapons:test_acies__aether/texts
loot give @s loot weapons:test_acies__aether
