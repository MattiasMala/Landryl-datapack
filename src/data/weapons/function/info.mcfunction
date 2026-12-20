# /function weapons:info: prints model, instance and effective values of the held weapon or armour piece.
execute unless function weapons:instance/from_hand run return run tellraw @s {text: "Hold a weapon or armour piece of this pack.", color: "red"}
function weapons:instance/compute with storage weapons:tmp instance

tellraw @s [{text: "", color: "gray"}, {nbt: "model.name", storage: "weapons:tmp", interpret: true, color: "gold"}, " #", {nbt: "instance.uid", storage: "weapons:tmp", color: "white"}]
tellraw @s [{text: "Enchantments ", color: "gray"}, {nbt: "instance.enchantments", storage: "weapons:tmp", color: "white"}]
tellraw @s [{text: "Substats ", color: "gray"}, {nbt: "instance.stats", storage: "weapons:tmp", color: "white"}]
tellraw @s [{text: "Effective ", color: "gray"}, {nbt: "effective", storage: "weapons:tmp", color: "green"}]
tellraw @s [{text: "Possible substats ", color: "gray"}, {nbt: "model.stats", storage: "weapons:tmp", color: "white"}]
