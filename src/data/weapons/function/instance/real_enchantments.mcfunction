# As a player holding an armour piece (weapons:tmp instance): its real enchantments = its
# enchantment slots, so vanilla armour enchantments act (Thorns, Depth Strider...). Protections
# are read by weapons:health/hurt (Resistance V blocks vanilla damage before them).
from landryl.weapon import ENCHANT_SLOTS

data modify storage weapons:tmp real_enchantments set value {}
for index in range(ENCHANT_SLOTS):
    SLOT_PATH = f"instance.enchantments[{index}]"
    execute if data storage weapons:tmp f"{SLOT_PATH}.id" run function weapons:instance/real_enchantment with storage weapons:tmp SLOT_PATH
item modify entity @s weapon.mainhand weapons:instance/enchantments
