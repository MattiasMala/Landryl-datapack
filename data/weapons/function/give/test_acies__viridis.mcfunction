data modify storage weapons:tmp instance set value {id: "test_acies__viridis", enchantments: [{}, {}, {}, {}, {}], stats: [{}, {}, {}, {}], speed_tier: 6, damage: {air: {min: 33, max: 43}}}
function weapons:instance/new_uid
function weapons:test_acies__viridis/compute
function weapons:test_acies__viridis/texts
loot give @s loot weapons:test_acies__viridis
