"""Runs the game's own Java code inside this Python process (JPype), so the checks can ask
Minecraft itself: its command parser, its NBT classes, its codecs, its transform math.

Nothing is compiled: the classes come from the client jar of beet.yml (meta.weapons.game_jar),
the libraries from the launcher's cache next to it, the Java runtime from the launcher
(<launcher>/java-runtimes; or the jvm.dll named by the environment variable LANDRYL_JVM).
Needs the package jpype1:  uv run --project <beet monorepo> --with jpype1 python tools/<check>.py

start(mods=True) also loads the two client mods that animate the player model (MODS, from the
mods folder of the game instance the world is in), so a check can run their own code
(tools/check_body.py: the math of the animations, the test of an entity's NBT). The mods need
game classes less closed than they are (their access wideners, applied by the mod loader in
the game): the JVM then reads the game from a copy of the client jar with those classes opened
(everything public, nothing final) and without Mojang's signature, which a changed class
would break. The copy is made once for a client jar and a version of the mods, in the
temporary folder of the system; the copy it replaces is removed.
"""
import os
import struct
import sys
import tempfile
import zipfile
import zlib
from pathlib import Path

import jpype
import jpype.imports  # Java packages as Python modules, after start()
import yaml

PROJECT = Path(__file__).resolve().parents[2]
CONFIG = yaml.safe_load((PROJECT / "beet.yml").read_text(encoding="utf-8"))["meta"]["weapons"]
JAR = Path(CONFIG["game_jar"])  # <launcher>/cache/minecraft/<version>/client.jar
RESOURCE_PACK = (PROJECT / CONFIG["resource_pack"]).resolve()
INSTANCE = PROJECT.parents[3]  # the game instance of the world: its mods, the libraries of its mod loader
MODS = ("entity_model_features", "entity_texture_features")


def _runtime() -> str:
    if os.environ.get("LANDRYL_JVM"):
        return os.environ["LANDRYL_JVM"]
    found = sorted(JAR.parents[3].glob("java-runtimes/*/*/bin/server/jvm.dll"))
    if not found:
        raise FileNotFoundError(f"no Java runtime under {JAR.parents[3] / 'java-runtimes'}: set LANDRYL_JVM to a jvm.dll of the game's Java version")
    return str(found[-1])


def mod_jars() -> list[Path]:
    """The jars of MODS in the instance. FileNotFoundError when one is not installed."""
    found = []
    for name in MODS:
        jars = sorted((INSTANCE / "mods").glob(f"{name}-*.jar"))
        if not jars:
            raise FileNotFoundError(f"the mod {name} is not in {INSTANCE / 'mods'}")
        found.append(jars[-1])
    return found


def _opened(data: bytes) -> bytes:
    """A class file with everything public and nothing final (class, fields, methods)."""
    out = bytearray(data)
    at = 10
    index = 1
    count = struct.unpack_from(">H", out, 8)[0]
    while index < count:  # the constant pool
        tag = out[at]
        if tag == 1:
            at += 3 + struct.unpack_from(">H", out, at + 1)[0]
        elif tag in (3, 4, 9, 10, 11, 12, 17, 18):
            at += 5
        elif tag in (5, 6):
            at += 9
            index += 1
        elif tag in (7, 8, 16, 19, 20):
            at += 3
        elif tag == 15:
            at += 4
        else:
            raise ValueError(f"unknown constant pool tag {tag}")
        index += 1

    def open_flags(where: int):
        flags = struct.unpack_from(">H", out, where)[0]
        struct.pack_into(">H", out, where, (flags & ~0x0016) | 0x0001)  # not private, protected or final; public

    open_flags(at)
    at += 6
    at += 2 + 2 * struct.unpack_from(">H", out, at)[0]  # interfaces
    for _ in range(2):  # fields, then methods
        members = struct.unpack_from(">H", out, at)[0]
        at += 2
        for _ in range(members):
            open_flags(at)
            attributes = struct.unpack_from(">H", out, at + 6)[0]
            at += 8
            for _ in range(attributes):
                at += 6 + struct.unpack_from(">I", out, at + 2)[0]
    return bytes(out)


def _opened_game(mods: list[Path]) -> Path:
    """The copy of the client jar the mods can load on: the classes their access wideners name
    opened, no signature. Made when it is not there yet for this client jar and these mods,
    in place of the copies made for others."""
    names = set()
    for mod in mods:
        with zipfile.ZipFile(mod) as archive:
            for member in archive.namelist():
                if member.endswith(".accesswidener"):
                    for line in archive.read(member).decode("utf-8").splitlines():
                        words = line.split()
                        if len(words) >= 3 and words[0] in ("accessible", "extendable", "mutable"):
                            names.add(f"{words[2]}.class")
    # one copy per client jar and set of mods (a name that is the same in every run)
    stamp = f"{JAR.stat().st_size}-{int(JAR.stat().st_mtime)}-{len(names)}-" + "-".join(mod.stem for mod in mods)
    target = Path(tempfile.gettempdir()) / "landryl_weapons" / f"client-{zlib.crc32(stamp.encode('utf-8')):08x}.jar"
    if not target.is_file():
        target.parent.mkdir(parents=True, exist_ok=True)
        for old in target.parent.glob("client-*.jar"):
            old.unlink()
        partial = target.with_suffix(".part")
        with zipfile.ZipFile(JAR) as game, zipfile.ZipFile(partial, "w", zipfile.ZIP_STORED) as copy:
            for member in game.infolist():
                if member.is_dir() or member.filename.startswith("META-INF/MOJANG") or member.filename == "META-INF/MANIFEST.MF":
                    continue
                data = game.read(member)
                copy.writestr(member.filename, _opened(data) if member.filename in names else data)
        partial.replace(target)
    return target


_started_with_mods = []


def start(mods: bool = False):
    """Starts the JVM once, with the game's registries built (what the game does before anything
    else). mods: with MODS and the libraries of the instance's mod loader on the class path; it
    must be the first start() of the process."""
    if jpype.isJVMStarted():
        if mods and not _started_with_mods:
            raise RuntimeError("the JVM was started without the mods: call start(mods=True) first")
        return
    libraries = [str(path) for path in sorted((JAR.parents[1] / "libraries").rglob("*.jar")) if "natives" not in path.name]
    game = [str(JAR)]
    if mods:
        jars = mod_jars()
        game = [str(_opened_game(jars))]
        libraries += [str(path) for path in sorted((INSTANCE / "libraries").rglob("*.jar"))] + [str(jar) for jar in jars]
        _started_with_mods.append(True)
    jpype.startJVM(_runtime(), "-Xmx2g", classpath=[*game, *libraries], convertStrings=True)
    from net.minecraft import SharedConstants
    from net.minecraft.server import Bootstrap

    SharedConstants.tryDetectVersion()
    Bootstrap.bootStrap()
    # the project's own code (landryl/) and the working directory the checks expect
    os.chdir(PROJECT)
    if str(PROJECT) not in sys.path:
        sys.path.insert(0, str(PROJECT))


ADDED = []  # names of what the pack adds to the game's registries (filled by registries())
_registries = None


def _bootstrap(entries):
    @jpype.JImplements("net.minecraft.core.RegistrySetBuilder$RegistryBootstrap")
    class Bootstrap:
        @jpype.JOverride
        def run(self, context):
            for key, value in entries:
                context.register(key, value)

    return Bootstrap()


def registries():
    """The game's registries plus what the pack adds to them: its damage types and its
    enchantments (data/<namespace>/damage_type, enchantment), decoded with the game's codecs
    and joined to the vanilla entries the way the game's own data generator joins a patch
    (RegistryPatchGenerator). With them the game's parser and codecs know the pack's names.
    ValueError when the game cannot decode one of the files."""
    global _registries
    if _registries is not None:
        return _registries
    start()
    from com.google.gson import JsonParser
    from com.mojang.serialization import JsonOps
    from java.util.concurrent import CompletableFuture
    from net.minecraft.core import RegistrySetBuilder
    from net.minecraft.core.registries import Registries
    from net.minecraft.data.registries import RegistryPatchGenerator, VanillaRegistries
    from net.minecraft.resources import Identifier, RegistryOps, ResourceKey
    from net.minecraft.world.damagesource import DamageType
    from net.minecraft.world.item.enchantment import Enchantment

    vanilla = VanillaRegistries.createLookup()
    ops = RegistryOps.create(JsonOps.INSTANCE, vanilla)
    builder = RegistrySetBuilder()
    for folder, registry, codec in (("damage_type", Registries.DAMAGE_TYPE, DamageType.DIRECT_CODEC), ("enchantment", Registries.ENCHANTMENT, Enchantment.DIRECT_CODEC)):
        entries = []
        for file in sorted((PROJECT / "data").glob(f"*/{folder}/*.json")):
            result = codec.parse(ops, JsonParser.parseString(file.read_text(encoding="utf-8")))
            if result.error().isPresent():
                raise ValueError(f"{file.relative_to(PROJECT)}: {result.error().get().message()}")
            entries.append((ResourceKey.create(registry, Identifier.fromNamespaceAndPath(file.parts[-3], file.stem)), result.result().get()))
            ADDED.append(f"{folder} {file.parts[-3]}:{file.stem}")
        builder.add(registry, _bootstrap(entries))
    _registries = RegistryPatchGenerator.createLookup(CompletableFuture.completedFuture(vanilla), builder).join().full()
    return _registries
