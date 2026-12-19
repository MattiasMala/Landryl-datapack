data modify storage weapons:tmp panel set value {slot: 11, kind: "stat"}
execute unless data storage weapons:tmp instance.stats[10].key run function weapons:admin/line/empty with storage weapons:tmp panel
execute if data storage weapons:tmp instance.stats[10].key run function weapons:admin/nested_execute_25
