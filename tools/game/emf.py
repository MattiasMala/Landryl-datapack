"""Entity Model Features and Entity Texture Features, the two client mods that animate the
player model for landryl/body.py, run inside this process (jvm.start(mods=True)).

What runs here is the code of the mods, called the way the game calls it:
  - `read_model(file)`: a .jem model file read by the mod's own classes, and `lines(part)` the
    lines of the animations of one of its parts as the mod rewrites them
    (EMFModelHandler.getJemDataWithDirectory, EMFJemData.prepare).
  - `Compiled(lines)`: those lines through the mod's parser, in the state the mod checks an
    animation in, then through its compiler to Java bytecode (its setting asmMaths, on unless
    turned off): what EMFModelHandler.setupAnimationsFromJemToModel does when the game loads
    the file. One line the parser refuses, or a compiler error, and the mod drops the whole
    animation with an error in the log. `frame()` runs the compiled animation once, as
    ASMAnimationHandler does each time the entity is drawn.
  - `drawn(nbt)`: the entity the mods take as the one being drawn, with that NBT: the function
    nbt() of an animation tests it with the mods' code (NBTMethod, NBTProperty); `nbt_test()`
    is that function.
  - `player_parts()`: the names the mod gives the parts of the player model.
The settings of the mods are those of the game instance (a copy of its config files).

What the game itself gives the mods is not here, no game is running: the clock, where the head
looks, the values of the model parts, the variables kept for an entity. frame() takes them and
gives back what the animation wrote, as ASMAnimationHandler passes them: everything an
animation reads is read before its first line runs, everything it wrote is given to the model
and kept for the entity after its last.
"""
import shutil
import tempfile
from pathlib import Path

import jpype

from . import jvm

MODEL = "traben.entity_model_features."
TEXTURE = "traben.entity_texture_features."
_started = []
_entity = []


def _class(name):
    return jpype.JClass(name)


def _field(owner, name):
    field = owner.getClass().getDeclaredField(name)
    field.setAccessible(True)
    return field.get(owner)


def start():
    """Starts the JVM with the mods on it and gives them what they ask at once."""
    if _started:
        return
    jvm.start(mods=True)
    # the mods ask the mod loader for the folder of their settings: a copy of the instance's
    settings = Path(tempfile.gettempdir()) / "landryl_weapons" / "game"
    (settings / "config").mkdir(parents=True, exist_ok=True)
    for file in (jvm.INSTANCE / "config").glob("entity_*_features.json"):
        shutil.copyfile(file, settings / "config" / file.name)
    loader = _class("net.fabricmc.loader.impl.FabricLoaderImpl")
    set_folder = loader.class_.getDeclaredMethod("setGameDir", _class("java.nio.file.Path").class_)
    set_folder.setAccessible(True)
    set_folder.invoke(loader.INSTANCE, _class("java.io.File")(str(settings)).toPath())
    # the entity being drawn is only told to the thread that draws: this one
    _class("com.mojang.blaze3d.systems.RenderSystem").initRenderThread()
    # the clock asks the running game (EMFMath.getTime): while an animation is checked it reads 0
    clock = jpype.JProxy(_class(MODEL + "models.animation.math.expression_tree.MathValue$ResultSupplier"), dict={"get": lambda: jpype.JFloat(0.0)})
    registry = _class(MODEL + "models.animation.math.variables.VariableRegistry").getInstance()
    variable = _class(MODEL + "models.animation.math.expression_tree.MathVariable")
    known = _field(registry, "singletonVariables")
    known.put("time", variable("time", False, clock))
    known.put("-time", variable("-time", True, clock))
    registry.singletonASMVariablesFloat.put("time", clock)
    _started.append(True)


def asm() -> bool:
    """Whether the mod compiles animations (its setting asmMaths), as the instance has it."""
    start()
    return bool(_class(MODEL + "EMF").config().getConfig().asmMaths)


# ------------------------------------------------------------------ model files
def read_model(file: Path):
    """A .jem file as the mod reads it (EMFJemData: models, each with part, attach, boxes,
    submodels, animations). A file the mod cannot read raises (JsonSyntaxException)."""
    start()
    gson = _class("com.google.gson.GsonBuilder")().setPrettyPrinting().create()
    return gson.fromJson(jpype.JString(Path(file).read_text(encoding="utf-8")), _class(MODEL + "models.jem_objects.EMFJemData").class_)


def lines(part) -> list[tuple[str, str]]:
    """The lines of the animations of a part of a model file, in the order the mod runs them:
    (key, expression), both as the mod rewrites them (no spaces, the words `this` and `part`
    replaced)."""
    data = _class(MODEL + "models.jem_objects.EMFJemData")
    rewrite = data.class_.getDeclaredMethod("processAnimAndKeyString", _class(MODEL + "models.jem_objects.EMFPartData").class_, _class("java.lang.String").class_)
    rewrite.setAccessible(True)
    found = []
    for animation in part.animations or []:
        for entry in animation.entrySet():
            key, expression = (str(rewrite.invoke(None, part, text)) for text in (entry.getKey(), entry.getValue()))
            if key and expression:
                found.append((key, expression))
    return found


def player_parts() -> dict[str, str]:
    """The parts of the player model an animation can name → their names in the game's model."""
    start()
    known = _class(MODEL + "models.EMFModelMappings").OPTIFINE_MODEL_MAP_CACHE.get("player")
    return {str(entry.getKey()): str(entry.getValue()) for entry in known.entrySet()}


# ------------------------------------------------------------------ animations
class Compiled:
    """The lines of an animation, (key, expression), loaded as the mod loads them.
    refused: the keys of the lines its parser does not take (the mod stops at the first).
    pieces: 0 when its compiler failed, or the lines were refused; 1 when it made one compiled
    animation of them; more when they were too long for one (frame() does not run those: the
    pieces would have to share what they write through the entity and the model).
    numbers, truths: the names it reads or writes, as numbers and as truths; `reads` and
    `writes` say which."""

    def __init__(self, lines: list[tuple[str, str]], name: str = "player.jem"):
        start()
        drawn(None)
        animation = MODEL + "models.animation."
        parser = _class(animation + "math.expression_tree.MathExpressionParser")
        value = _class(animation + "math.variables.EMFModelOrRenderVariable")
        handler = _class(animation + "math.expression_tree.OldEMFAnimationHandler")(name)
        context = _class(animation + "AnimSetupContext")(name, handler, _class("java.util.HashMap")())
        for key, expression in lines:
            applier = value.get(key.split(".")[1]) or value.getRenderVariable(key)
            handler.addAnimLineData(_class(animation + "EMFAnimationHandler$AnimLineData")(key, expression, None, applier))
        self.refused: list[str] = []
        self.pieces = 0
        manager = _class(MODEL + "EMFManager").getInstance()
        manager.isAnimationValidationPhase = True
        try:
            for line in handler.lines():
                context.animKey = line.animKey
                parsed = parser.getOptimizedExpression(line.expression, False, context)
                context.animKey = None
                if parsed.equals(parser.NULL_EXPRESSION):
                    self.refused.append(str(line.animKey))
                else:
                    handler.addParsedLine(line, parsed)
            built = None if self.refused else _class(animation + "math.asm.ASMParser").getOrNull(handler, context)
        finally:
            manager.isAnimationValidationPhase = False
        if built is None:
            return
        if not str(built.getClass().getName()).endswith(".ASMAnimationHandler"):
            self.pieces = len(_field(built, "delegates"))
            return
        self.pieces = 1
        self._run = jpype.JObject(_field(built, "compiledAnimationExecutor"), _class(animation + "math.asm.ASMParser$ASMExecutor"))
        names = _field(built, "asmVariableHandler")
        self.numbers = [str(name) for name in names.getFloatVarList()]
        self.truths = [str(name) for name in names.getBoolVarList()]
        self.reads = {name for name in (*self.numbers, *self.truths) if names.isReadVarName(name)}
        self.writes = {name for name in (*self.numbers, *self.truths) if names.isWriteVarName(name)}

    def frame(self, given: dict[str, float | bool]) -> dict[str, float | bool]:
        """Runs the animation once. given: a value for every name of `reads`. Returns the
        value of every name of `writes`."""
        numbers = jpype.JArray(jpype.JFloat)([float(given[name]) if name in self.reads else 0.0 for name in self.numbers])
        truths = jpype.JArray(jpype.JBoolean)([bool(given[name]) if name in self.reads else False for name in self.truths])
        self._run.execute(numbers, truths)
        written = {name: float(result) for name, result in zip(self.numbers, numbers) if name in self.writes}
        written.update({name: bool(result) for name, result in zip(self.truths, truths) if name in self.writes})
        return written


# ------------------------------------------------------------------ the NBT of the entity
class _Entity:
    """What the mods ask the state of the entity being drawn, to test its NBT."""

    def __init__(self):
        self.id = _class("java.util.UUID").randomUUID()
        self.tag = None

    def uuid(self):
        return self.id

    def nbt(self):
        return self.tag

    def activate(self, mounted):
        pass

    def deactivate(self, mounted):
        pass


def drawn(tag):
    """From now on the entity the mods take as the one being drawn has this NBT (a CompoundTag;
    None: no entity is being drawn). The mods keep the answer of a test for as long as they
    are given the same tag: a change is a new tag, as the game makes one each tick."""
    start()
    state = _class(TEXTURE + "features.state.ETFState")
    if tag is None:
        state.clear()
        _entity.clear()
        return
    if not _entity:
        entity = _Entity()
        _entity.append(entity)
        state.mount(jpype.JProxy(_class(MODEL + "models.animation.state.EMFEntityRenderState"), inst=entity))
    _entity[0].tag = tag


def nbt_test(key: str, test: str) -> bool:
    """nbt(key, test) of an animation, on the entity being drawn."""
    start()
    return bool(_class(MODEL + "models.animation.math.methods.emf.NBTMethod").nbtMethodStatic(key, test))
