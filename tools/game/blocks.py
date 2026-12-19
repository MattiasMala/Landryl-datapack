"""Which blocks of the game are ground for the blows (landryl/impact.py, docs/combat): asked of
the game's own block registry.

A block is ground when a copy of it can stand in for it: in every one of its states its shape
is the whole block, it is drawn by a block model, it holds nothing (no block entity), it has
an item with its own name (whose model is the block) and a loot table (silk touch gives the
block back: the blow reads the block with `loot ... mine`), and the pack does not count it as
free space (its block tag weapons:passable: the leaves that flower are in it). So stone,
dirt, planks, glass and ice are ground; a slab, a fence, a chest, farmland (not a whole
block), powder snow (its item is a bucket), bedrock and a barrier (no loot) are not.
"""
import json
import zipfile

from . import jvm

jvm.start()
from net.minecraft.core import BlockPos  # noqa: E402
from net.minecraft.core.registries import BuiltInRegistries  # noqa: E402
from net.minecraft.world.item import Items  # noqa: E402
from net.minecraft.world.level import EmptyBlockGetter  # noqa: E402
from net.minecraft.world.level.block import Block, RenderShape  # noqa: E402


def tagged_blocks(name: str) -> set[str]:
    """The ids of the blocks of a block tag (without their namespace): a tag of the pack as
    its source says (src/data), a tag of the game as the game's jar says."""
    namespace, _, rest = name.partition(":")
    if namespace == "minecraft":
        with zipfile.ZipFile(jvm.JAR) as jar:
            values = json.loads(jar.read(f"data/minecraft/tags/block/{rest}.json"))["values"]
    else:
        values = json.loads((jvm.PROJECT / "src" / "data" / namespace / "tags" / "block" / f"{rest}.json").read_text(encoding="utf-8"))["values"]
    found = set()
    for value in values:
        value = value["id"] if isinstance(value, dict) else value
        if value.startswith("#"):
            found |= tagged_blocks(value[1:])
        else:
            found.add(value.removeprefix("minecraft:"))
    return found


def ground_blocks() -> list[str]:
    """The ids of the ground blocks, without their namespace, sorted."""
    passable = tagged_blocks("weapons:passable")
    found = []
    for block in BuiltInRegistries.BLOCK:
        name = str(BuiltInRegistries.BLOCK.getKey(block).getPath())
        if name in passable or block.asItem() == Items.AIR or not block.getLootTable().isPresent():
            continue
        if BuiltInRegistries.ITEM.getKey(block.asItem()) != BuiltInRegistries.BLOCK.getKey(block):
            continue
        whole = True
        for state in block.getStateDefinition().getPossibleStates():
            if state.hasBlockEntity() or state.getRenderShape() != RenderShape.MODEL:
                whole = False
                break
            if not Block.isShapeFullBlock(state.getShape(EmptyBlockGetter.INSTANCE, BlockPos.ZERO)):
                whole = False
                break
        if whole:
            found.append(name)
    return sorted(found)
