# Advancements weapons:hurt/category/<category> and weapons:hurt/element/<element>: when a player is
# hurt they set the hit flags read by weapons:health/hurt (damage type tag of the hit; element
# tag weapons.element.<element> on the attacker or its projectile) and revoke themselves.
from beet import Advancement
from landryl.combat import HIT_CATEGORIES, HIT_ELEMENTS

for category, damage_tag in HIT_CATEGORIES.items():
    ADVANCEMENT_ID = f"weapons:hurt/category/{category}"
    ctx.data[ADVANCEMENT_ID] = Advancement({
        "criteria": {"hit": {"trigger": "minecraft:entity_hurt_player", "conditions": {"damage": {"type": {"tags": [{"id": damage_tag, "expected": True}]}}}}},
        "rewards": {"function": f"weapons:health/hit/category/{category}"},
    })
    function f"weapons:health/hit/category/{category}":
        scoreboard players set @s f"weapons.hit.{category}" 1
        advancement revoke @s only ADVANCEMENT_ID

for element_index, hit_element in enumerate(HIT_ELEMENTS):
    ADVANCEMENT_ID = f"weapons:hurt/element/{hit_element}"
    ELEMENT_NUMBER = element_index + 1
    ELEMENT_NBT = '{Tags:["weapons.element.' + hit_element + '"]}'
    ctx.data[ADVANCEMENT_ID] = Advancement({
        "criteria": {
            "by_attacker": {"trigger": "minecraft:entity_hurt_player", "conditions": {"damage": {"type": {"source_entity": {"nbt": ELEMENT_NBT}}}}},
            "by_projectile": {"trigger": "minecraft:entity_hurt_player", "conditions": {"damage": {"type": {"direct_entity": {"nbt": ELEMENT_NBT}}}}},
        },
        "requirements": [["by_attacker", "by_projectile"]],
        "rewards": {"function": f"weapons:health/hit/element/{hit_element}"},
    })
    function f"weapons:health/hit/element/{hit_element}":
        scoreboard players set @s weapons.hit_element ELEMENT_NUMBER
        advancement revoke @s only ADVANCEMENT_ID
