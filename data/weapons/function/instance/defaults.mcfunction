execute unless data storage weapons:tmp instance.damage run data modify storage weapons:tmp instance.damage set from storage weapons:tmp model.damage
execute unless data storage weapons:tmp instance.speed_tier run data modify storage weapons:tmp instance.speed_tier set from storage weapons:tmp model.speed_tier
data remove storage weapons:tmp instance.damage.neutral
execute if data storage weapons:tmp model{kind: "armour"} unless data storage weapons:tmp instance.element run data modify storage weapons:tmp instance.element set from storage weapons:tmp model.element
data remove storage weapons:tmp instance.effects
data remove storage weapons:tmp instance.upgrade
data remove storage weapons:tmp instance.next_page
