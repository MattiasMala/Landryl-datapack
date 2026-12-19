# With weapons:tmp instance and model loaded: copies made before attack speed and base damage
# were stored in the copy take them from the model (saved into the item at the next change).
execute unless data storage weapons:tmp instance.damage run data modify storage weapons:tmp instance.damage set from storage weapons:tmp model.damage
execute unless data storage weapons:tmp instance.speed_tier run data modify storage weapons:tmp instance.speed_tier set from storage weapons:tmp model.speed_tier
# Copies made before Neutral damage was removed lose it.
data remove storage weapons:tmp instance.damage.neutral
# Armour copies keep their own element (weapons:element/*): older copies take the model's.
execute if data storage weapons:tmp model{kind: "armour"} unless data storage weapons:tmp instance.element run data modify storage weapons:tmp instance.element set from storage weapons:tmp model.element
# Potion effect slots, upgrades and the tooltip page system are gone.
data remove storage weapons:tmp instance.effects
data remove storage weapons:tmp instance.upgrade
data remove storage weapons:tmp instance.next_page
