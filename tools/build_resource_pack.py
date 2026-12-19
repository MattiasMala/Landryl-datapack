"""Build the single resource pack used by Landryl Weapons.

    uv run --project <beet monorepo> python tools/build_resource_pack.py

Result: resourcepacks/Landryl Weapons Resources (replaced on every run), made of
1. NewDefault without blocks (blockstates, block models and block textures, in the base pack
   and in every overlay). Item files that still point to a NewDefault-only block model or
   texture are dropped too, so those items fall back to vanilla instead of rendering broken.
2. The tooltip GUI: the fonts used by the weapon tooltips (with every font and texture they
   reference) and the rarity tooltip styles (used by the tiers), copied as they are from
   resourcepacks/Tooltip GUI (source). That folder is third-party art kept outside the
   project (docs/items, "Resource pack licence"): the fonts in it are named in TOOLTIP_FONTS.
3. New weapons:* fonts: enchantment icons (NewDefault enchanted_book_*_e textures, centered),
   enchantment labels (3 letters, drawn like the STR/DEX… labels of the tooltip GUI), the
   Light, Darkness and Elemental icons, and the skill tree tiles.
"""

import json
import os
import re
import shutil
import stat
import sys
import zipfile
from pathlib import Path

PROJECT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(PROJECT))

from PIL import Image  # noqa: E402

from landryl.font import decode_png  # noqa: E402
from landryl.glyphs import (  # noqa: E402
    ELEMENT_CHARS, EMPTY_LABEL, F_ELEMENT, F_ENCHANT_ICON, F_ENCHANT_LABEL, F_TREE, Vanilla, abbreviation,
    draw_element_icon, draw_label, tree_font,
)

INSTANCE = PROJECT.parents[3]
RESOURCE_PACKS = INSTANCE / "resourcepacks"
NEW_DEFAULT = RESOURCE_PACKS / "NewDefault+v1.82[MC1.20-26.3]"
TOOLTIP_GUI = RESOURCE_PACKS / "Tooltip GUI (source)"
OUTPUT = RESOURCE_PACKS / "Landryl Weapons Resources"
GAME_JAR = Path(r"C:\Users\User\AppData\Local\com.cubic.launcher\cache\minecraft\26.2\client.jar")

# fonts of the tooltip GUI used by the tooltips; fonts they reference are copied too.
TOOLTIP_FONTS = [
    "space", "keybind", "banner/box", "banner/pill", "language/landryl", "offset/landryl_quad/12",
    "tooltip/attribute/sprite", "tooltip/divider", "tooltip/emblem/frame", "tooltip/emblem/sprite",
    "tooltip/identification/major", "tooltip/requirement/frame", "tooltip/requirement/sprite",
]
BLOCK_REFERENCE = re.compile(r"^(?:([a-z0-9_.-]+):)?block/(.+)$")

# layout of the new glyphs (px)
ENCHANT_ICON_SIZE = 16
ENCHANT_ICON_ASCENT = 10  # centered in the requirement frame (frame ascent 15, 24px)
ENCHANT_LABEL_ASCENT = 17  # where the STR/DEX… labels sit on top of the frame


def remove_tree(path: Path):
    """rmtree that also removes read-only files and folders (NewDefault ships some)."""

    def make_writable(function, target, _error):
        os.chmod(target, stat.S_IWRITE | stat.S_IREAD | stat.S_IEXEC)
        function(target)

    shutil.rmtree(path, onexc=make_writable)


def write_json(path: Path, data: object):
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(json.dumps(data, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")


def _skip(directory: str, names: list[str]) -> set[str]:
    """copytree filter: blockstates/, models/block/ and textures/block/ of every namespace, and
    the .mcassetsroot marker (Minecraft warns about files directly inside assets/)."""
    parent = Path(directory).name
    return {
        name for name in names
        if name in ("blockstates", ".mcassetsroot") or (name == "block" and parent in ("models", "textures"))
    }


def copy_new_default():
    shutil.copytree(NEW_DEFAULT, OUTPUT, ignore=_skip)
    roots = [OUTPUT, *sorted(p for p in OUTPUT.iterdir() if p.is_dir() and (p / "assets").is_dir())]
    drop_broken_references(roots)


def drop_broken_references(roots: list[Path]):
    """Remove item definitions and models that point to a missing model or block texture.

    Repeated until nothing changes: removing a model breaks the items that use it."""
    with zipfile.ZipFile(GAME_JAR) as jar:
        vanilla = set(jar.namelist())

    def exists(kind: str, resource: str) -> bool:
        namespace, _, path = resource.rpartition(":")
        file = f"assets/{namespace or 'minecraft'}/{kind}/{path}" + (".json" if kind == "models" else ".png")
        return file in vanilla or any((root / file).is_file() for root in roots)

    def references(value: object, key: str = ""):
        if isinstance(value, dict):
            for k, v in value.items():
                yield from references(v, k)
        elif isinstance(value, list):
            for v in value:
                yield from references(v, key)
        elif isinstance(value, str):
            if key in ("model", "parent", "base") and not value.removeprefix("minecraft:").startswith("builtin/"):
                yield "models", value
            elif BLOCK_REFERENCE.match(value):
                yield "textures", value

    dropped = 0
    while True:
        removed = 0
        for root in roots:
            for folder in ("items", "models"):
                for file in (root / "assets").glob(f"*/{folder}/**/*.json"):
                    try:
                        data = json.loads(file.read_text(encoding="utf-8-sig"))
                    except (UnicodeDecodeError, json.JSONDecodeError):
                        continue
                    if any(not exists(kind, resource) for kind, resource in references(data)):
                        file.unlink()
                        removed += 1
        dropped += removed
        if not removed:
            break
    print(f"  dropped {dropped} item files pointing to removed or missing models")


def label_texture(label: Image.Image) -> Image.Image:
    """Label at the top of a texture ENCHANT_LABEL_ASCENT tall, so that height = ascent:
    Minecraft rejects a font whose ascent is higher than its height."""
    texture = Image.new("RGBA", (label.width, ENCHANT_LABEL_ASCENT), (0, 0, 0, 0))
    texture.alpha_composite(label)
    return texture


def copy_tooltip_gui():
    source = TOOLTIP_GUI / "assets" / "minecraft"
    target = OUTPUT / "assets" / "minecraft"
    pending = list(TOOLTIP_FONTS)
    seen: set[str] = set()
    while pending:
        font = pending.pop().removeprefix("minecraft:")
        if font in seen:
            continue
        seen.add(font)
        path = source / "font" / f"{font}.json"
        (target / "font" / path.relative_to(source / "font")).parent.mkdir(parents=True, exist_ok=True)
        shutil.copy2(path, target / "font" / f"{font}.json")
        for provider in json.loads(path.read_text(encoding="utf-8"))["providers"]:
            if provider["type"] == "reference":
                pending.append(provider["id"])
            elif "file" in provider:
                file = provider["file"].removeprefix("minecraft:")
                (target / "textures" / file).parent.mkdir(parents=True, exist_ok=True)
                shutil.copy2(source / "textures" / file, target / "textures" / file)
    print(f"  copied {len(seen)} fonts of the tooltip GUI")

    # rarity tooltip styles (background/frame of the default tooltip stay NewDefault/vanilla)
    styles = source / "textures" / "gui" / "sprites" / "tooltip"
    for file in styles.iterdir():
        if file.name.split(".")[0] in ("background", "frame"):
            continue
        (target / "textures" / "gui" / "sprites" / "tooltip").mkdir(parents=True, exist_ok=True)
        shutil.copy2(file, target / "textures" / "gui" / "sprites" / "tooltip" / file.name)


def font_path(font: str, kind: str, suffix: str) -> Path:
    namespace, _, path = font.partition(":")
    return OUTPUT / "assets" / namespace / kind / f"{path}{suffix}"


def build_weapon_fonts(vanilla: Vanilla):
    textures = OUTPUT / "assets" / "weapons" / "textures" / "font"
    new_default = NEW_DEFAULT / "assets" / "minecraft" / "textures"

    icons, labels = [], []
    for enchantment in vanilla.enchantments:
        image = Image.open(new_default / "item" / f"enchanted_book_{enchantment}_e.png").convert("RGBA")
        content = image.crop(image.getchannel("A").getbbox())
        icon = Image.new("RGBA", (ENCHANT_ICON_SIZE, ENCHANT_ICON_SIZE), (0, 0, 0, 0))
        icon.alpha_composite(content, ((ENCHANT_ICON_SIZE - content.width) // 2, (ENCHANT_ICON_SIZE - content.height) // 2))
        (textures / "enchantment" / "icon").mkdir(parents=True, exist_ok=True)
        icon.save(textures / "enchantment" / "icon" / f"{enchantment}.png")
        icons.append({"type": "bitmap", "file": f"weapons:font/enchantment/icon/{enchantment}.png",
                      "height": ENCHANT_ICON_SIZE, "ascent": ENCHANT_ICON_ASCENT, "chars": [vanilla.enchantment_icon(enchantment)]})

        (textures / "enchantment" / "label").mkdir(parents=True, exist_ok=True)
        label_texture(draw_label(abbreviation(enchantment))).save(textures / "enchantment" / "label" / f"{enchantment}.png")
        labels.append({"type": "bitmap", "file": f"weapons:font/enchantment/label/{enchantment}.png",
                       "height": ENCHANT_LABEL_ASCENT, "ascent": ENCHANT_LABEL_ASCENT, "chars": [vanilla.enchantment_label(enchantment)]})
    label_texture(draw_label("", active=False, min_text_width=11)).save(textures / "enchantment" / "label" / "empty.png")
    labels.append({"type": "bitmap", "file": "weapons:font/enchantment/label/empty.png",
                   "height": ENCHANT_LABEL_ASCENT, "ascent": ENCHANT_LABEL_ASCENT, "chars": [EMPTY_LABEL]})
    write_json(font_path(F_ENCHANT_ICON, "font", ".json"), {"providers": icons})
    write_json(font_path(F_ENCHANT_LABEL, "font", ".json"), {"providers": labels})

    # Light, Darkness and Elemental: same cell size and placement as tooltip/attribute/sprite
    elements = []
    (textures / "element").mkdir(parents=True, exist_ok=True)
    for element, char in ELEMENT_CHARS.items():
        draw_element_icon(element).save(textures / "element" / f"{element}.png")
        elements.append({"type": "bitmap", "file": f"weapons:font/element/{element}.png", "height": 12, "ascent": 9, "chars": [char]})
    write_json(font_path(F_ELEMENT, "font", ".json"), {"providers": elements})
    print(f"  {len(icons)} enchantment icons and labels, {len(elements)} element icons")


def build_tree_font():
    """weapons:tree: lines and nodes of the skill tree dialogs (landryl/tree.py). The folder holds
    nothing else, so textures of an older layout go away."""
    textures, font = tree_font()
    folder = OUTPUT / "assets" / "weapons" / "textures" / "font" / "tree"
    if folder.exists():
        remove_tree(folder)
    folder.mkdir(parents=True)
    for name, texture in textures.items():
        texture.save(folder / name)
    write_json(font_path(F_TREE, "font", ".json"), font)
    print(f"  skill tree tiles ({len(textures)} textures)")


def write_pack_meta():
    meta = json.loads((NEW_DEFAULT / "pack.mcmeta").read_text(encoding="utf-8-sig"))
    meta["pack"]["description"] = [
        {"text": "Landryl Weapons Resources", "color": "gold"},
        {"text": "\nNewDefault + tooltip GUI", "color": "gray"},
    ]
    write_json(OUTPUT / "pack.mcmeta", meta)


def main():
    if not TOOLTIP_GUI.is_dir():
        sys.exit(f"{TOOLTIP_GUI} is missing: the fonts and the rarity styles of the tooltips are copied from it (docs/items, Resource pack licence)")
    vanilla = Vanilla(GAME_JAR)
    if OUTPUT.exists():
        remove_tree(OUTPUT)
    print("NewDefault without blocks…")
    copy_new_default()
    print("Tooltip GUI…")
    copy_tooltip_gui()
    print("weapons:* fonts…")
    build_weapon_fonts(vanilla)
    build_tree_font()
    write_pack_meta()
    print(f"Done: {OUTPUT}")


if __name__ == "__main__":
    main()
