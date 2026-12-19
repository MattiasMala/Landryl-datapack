"""Which entity types of the game are monsters: asked of the game's own entity type registry
(the MobCategory of each type). They are the enemies an allied wild animal of Wild Call hunts
by itself (docs/spells/nodes/telum_beastmaster.md), through the entity type tag
weapons:monster built from landryl/monster_types.txt.
"""
from . import jvm

jvm.start()
from net.minecraft.core.registries import BuiltInRegistries  # noqa: E402
from net.minecraft.world.entity import MobCategory  # noqa: E402


def monster_types() -> list[str]:
    """The ids of the game's monster entity types, without their namespace, sorted."""
    found = []
    for kind in BuiltInRegistries.ENTITY_TYPE:
        if kind.getCategory() == MobCategory.MONSTER:
            found.append(str(BuiltInRegistries.ENTITY_TYPE.getKey(kind).getPath()))
    return sorted(found)
