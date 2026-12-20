"""Effects drawn in the world by item displays (weapons:vfx/*, docs/combat).

An effect is a sprite of art/vfx/sprites (frames of pixel art, art/vfx/README.md) shown on a
flat item display, or a 3D model of art/models (kind "model": cubes with a painted texture,
tools/things/kit.py): where it lies, how large, which frames at which ticks, how it moves. The
functions of the abilities and of the attacks ask for effects with `vfx(...)` (module
weapons:vfx); the build then writes, for the effects that are used,
  resource pack   assets/weapons/textures/item/vfx/   the frames, coloured by the palette
                  assets/weapons/models/vfx/          one flat model per frame
                  assets/weapons/items/vfx/           the item model that picks the frame
                  assets/weapons/{textures/item,models,items}/thing/   the same for the 3D models
                  assets/minecraft/particles/         the dots of the dust particles
  data pack       weapons:vfx/new/<n>                 as a new display: becomes the effect
                  weapons:vfx/run/<p>                 its animation, every tick
  previews/vfx.png                                    every effect, frame by frame

- `Effect`: one effect. `Program`: what the animation of an effect does every tick (effects
  that differ only in sprite, colour or size share it).
- `VfxAssets`: writes the resource pack files.
"""

import json
import math
import re
import shutil
from dataclasses import dataclass
from pathlib import Path
from typing import Any, NamedTuple

from nbtlib import Float, Int
from PIL import Image, ImageDraw

from .palette import PALETTES, colourize, dust_colour, is_ramp

__all__ = [
    "Effect", "Program", "Sprite", "VfxAssets", "KINDS", "VFX_OBJECTIVES", "OPTIONS", "DISPLAYS", "DISPLAY_LIMIT", "DISPLAY_LIMIT_FIRST", "CRACKED",
    "MAX_FRAMES", "TUMBLE_TICKS", "load_sprites", "thing_model",
    "vfx_preview",
]

SPRITES = Path(__file__).resolve().parents[1] / "art" / "vfx" / "sprites"
PARTICLES = Path(__file__).resolve().parents[1] / "art" / "vfx" / "particles"
# the 3D models of the things abilities leave (made in Blockbench): art/models/<name>/model.json
# (Java model, textures "0" and "particle") and art/models/<name>/texture.png
MODELS = Path(__file__).resolve().parents[1] / "art" / "models"
MAX_FRAMES = 8  # frames a sprite can have (item modifiers weapons:vfx/frame_<n>)
TUMBLE_TICKS = 2  # ticks between two turns of a model that tumbles: the game smooths each over that time
VFX_OBJECTIVES = [
    "weapons.vfx",  # on an effect display: its program (weapons:vfx/run/<p>)
    "weapons.vfx.age",  # ticks since it was made
    "weapons.vfx.owner",  # weapons.pid of the player it follows
]
# The options of the pack: scores of the objective OPTIONS, each on a name of its own, set by
# who runs the world (/scoreboard players set <name> weapons.option <value>); weapons:load
# gives each its value the first time.
OPTIONS = "weapons.option"
# DISPLAYS: 0, and nothing is made only to be seen as a display entity: no effect of an attack
# or of an ability (weapons:vfx: the sprites and the 3D models that are only shown, what a
# projectile leaves along its way, the icons over the enemies), no heaved ground and no
# chipped block (weapons:impact). For a world or a client that has too many of them to draw.
# What an ability leaves in the world to work with stays, with its look: a projectile, a
# totem, a trap. So do the sounds, the particles, the shake of the view, and the weapon an
# attack shows. Any other value (1 at first): everything is made.
DISPLAYS = "#displays"
# DISPLAY_LIMIT: the most display entities of the look of the damage that stay at once (the
# designer: only those; the circles, the models and the other effects show where the abilities
# are and always stay): the heaved ground (tag weapons.heave: the copies of the blocks, the
# cracks drawn on them, the flying pieces) and the cracks drawn on the ground (tag CRACKED: those
# of cracks(), not the ones held until a hit they announce lands). When a tick makes more, the
# oldest go (weapons:vfx/limit): the heaved ground first among those of one age, and by chance
# among them. DISPLAY_LIMIT_FIRST at first.
DISPLAY_LIMIT = "#display_limit"
DISPLAY_LIMIT_FIRST = 300
CRACKED = "weapons.cracks"  # cracks drawn on the ground by cracks() (weapons:vfx/new/<n>): the look of the damage

# How the flat model of an effect lies. The display of an effect made by a player looks where
# the player looks: its x is the player's left, y up, z ahead.
#   ground  flat on the ground (or on the plane of a cut): the top of the picture is ahead
#   board   upright, always turned to the camera
#   stand   upright on its bottom edge, turned to the camera around the vertical only
#   wall    upright across the view, as seen by who made it
#   beam    two crossed strips that start at the display and go ahead
#   model   a 3D model of art/models (the `sprite` is its name): its front (its -z side) ahead,
#           standing on the place of the display, or around it when `centred`
KINDS = ("ground", "board", "stand", "wall", "beam", "model")
BILLBOARD = {"ground": "fixed", "board": "center", "stand": "vertical", "wall": "fixed", "beam": "fixed", "model": "fixed"}
LEVEL = {"ground": True, "board": True, "stand": True, "wall": False, "beam": False, "model": True}
FOLLOWS = (None, "owner", "turn", "ride")
EFFECT_ITEM = "minecraft:stick"  # any item: minecraft:item_model draws it


class Sprite(NamedTuple):
    name: str
    frames: tuple[Image.Image, ...]
    ramp: bool  # drawn in greys: a palette colours it

    @property
    def aspect(self) -> float:
        """Height of the picture for a width of 1."""
        return self.frames[0].height / self.frames[0].width


def load_sprites(folder: Path = SPRITES) -> dict[str, Sprite]:
    """The sprites of art/vfx/sprites: <name>_<frame>.png, frames from 0."""
    found: dict[str, dict[int, Image.Image]] = {}
    for file in sorted(folder.glob("*.png")):
        match = re.fullmatch(r"(.+)_(\d+)", file.stem)
        if match:
            found.setdefault(match.group(1), {})[int(match.group(2))] = Image.open(file).convert("RGBA")
    sprites = {}
    for name, frames in found.items():
        if sorted(frames) != list(range(len(frames))) or len(frames) > MAX_FRAMES:
            raise ValueError(f"sprite {name!r}: its frames must be numbered 0 to at most {MAX_FRAMES - 1} without gaps, found {sorted(frames)}")
        if len({frame.size for frame in frames.values()}) != 1:
            raise ValueError(f"sprite {name!r}: its frames have different sizes")
        ordered = tuple(frames[index] for index in range(len(frames)))
        sprites[name] = Sprite(name, ordered, all(is_ramp(frame) for frame in ordered))
    return sprites


class Program(NamedTuple):
    """The animation of an effect, tick by tick (weapons:vfx/run/<p>)."""

    steps: tuple[int, ...]  # the frame of each step
    ticks: int  # game ticks a step lasts
    life: int  # ticks before the display is removed; 0: never by itself
    spin: float  # degrees it turns every tick
    follow: str | None
    level: bool
    grows: bool  # it moves or grows to an end state stored on the display
    dust: tuple[float, ...] | None = None  # the colour of the dot it leaves every tick
    hold: bool = False  # after its steps it keeps its last frame
    tumble: tuple[tuple[float, ...], ...] = ()  # the turns (left_rotation) a model that tumbles goes through, one every TUMBLE_TICKS
    wake: "Effect | None" = None  # the effect it leaves where it is, every tick

    @property
    def period(self) -> int:
        return len(self.steps) * self.ticks

    @property
    def loops(self) -> bool:
        return not self.hold and (self.life == 0 or self.life > self.period)

    def tumbles(self) -> list[tuple[int, dict[str, Any]]]:
        """(tick of the cycle of its tumble, what the display takes then) for a model that
        tumbles: its next turn, reached over TUMBLE_TICKS."""
        return [(index * TUMBLE_TICKS, {"start_interpolation": Int(0), "interpolation_duration": Int(TUMBLE_TICKS),
                                        "transformation": {"left_rotation": [Float(value) for value in turn]}})
                for index, turn in enumerate(self.tumble)]

    def changes(self) -> list[tuple[int, int]]:
        """(tick of the cycle, frame) of each change of frame after the first tick. A loop
        also goes back to its first frame at tick 0 of the next cycle."""
        changes = []
        for index in range(1, len(self.steps)):
            if self.steps[index] != self.steps[index - 1]:
                changes.append((index * self.ticks, self.steps[index]))
        if self.loops and len(self.steps) > 1 and self.steps[0] != self.steps[-1]:
            changes.append((0, self.steps[0]))
        return changes


@dataclass(frozen=True)
class Effect:
    """One effect. `size`: blocks across (the width of a beam); the height follows the
    proportions of the sprite. `length`: blocks a beam is long."""

    sprite: str
    palette: str | None = None  # the palette of a ramp sprite (landryl/palette.py)
    kind: str = "board"
    size: float = 1.0
    length: float = 1.0
    grow: float = 1.0  # it starts at this share of its size and grows to it during its life
    frames: tuple[int, ...] = ()  # the frame of each step; (): every frame once, in order
    ticks: int = 2  # game ticks a step lasts
    life: int = 0  # ticks before it is removed; 0: when its steps are over. Longer than the steps: they repeat
    forever: bool = False  # never removed by itself: whoever made it removes it
    spin: float = 0  # degrees it turns every tick
    offset: tuple[float, float, float] = (0.0, 0.0, 0.0)  # blocks to the left, up, ahead of where it is made
    drift: tuple[float, float, float] = (0.0, 0.0, 0.0)  # how far it moves during its life
    bank: float = 0  # ground: degrees the right side of its plane is raised (90: upright, a cut from above)
    level: bool | None = None  # level whatever the pitch of who made it (default: by kind, LEVEL)
    flip: bool = False  # right and left swapped
    follow: str | None = None  # "owner": stays on the player who made it; "turn": and turns with them; "ride": rides the entity it was made on
    glide: bool = False  # it is moved by commands (a projectile, a beast): the game smooths each move over a tick
    label: str | None = None  # a tag the display gets, for who made it to find it again
    dust: str | None = None  # a palette: it leaves a dot of that colour where it is, every tick
    hold: bool = False  # after its steps it keeps its last frame (a life longer than the steps repeats them otherwise)
    # --- of a model (kind "model"; `size` is how many times its own size it is shown: 1 = 16 units a block)
    stretch: tuple[float, float, float] = (1.0, 1.0, 1.0)  # how many times more it is shown to the side, in height, ahead
    centred: bool = False  # its middle (8, 8, 8) is at the place of the display (a model that flies); else it stands on it
    turn: tuple[float, float, float] = (0.0, 0.0, 0.0)  # degrees it is turned to the right, its front raised, its right side raised
    turn_to: tuple[float, float, float] | None = None  # the same at the end of its life: it turns from one to the other (half a turn at most)
    bright: bool | None = None  # as bright in the dark as in the sun (default: a flat effect is, a model is not)
    tumble: float = 0  # degrees a tick it turns end over end, its top going ahead, for as long as it is there (a thing thrown)
    # what it leaves behind: another effect, made every tick where this one is and turned as it is, which stays there for
    # its own life (the wake of what flies too fast for the eye: a line of copies of an arrow, a streak of light)
    wake: "Effect | None" = None

    def __post_init__(self):
        if self.kind not in KINDS:
            raise ValueError(f"effect {self.sprite!r}: kind {self.kind!r} is not one of {KINDS}")
        if self.wake is not None and (self.wake.wake is not None or self.wake.forever or self.wake.follow or self.wake.glide):
            raise ValueError(f"effect {self.sprite!r}: what it leaves behind stays where it is made for a time of its own, and leaves nothing itself")
        if self.tumble:
            step = self.tumble * TUMBLE_TICKS
            if self.kind != "model" or self.grow != 1.0 or any(self.drift) or self.turn_to is not None:
                raise ValueError(f"effect {self.sprite!r}: only a model that neither grows, drifts nor turns to an end can tumble")
            if not 0 < step <= 120 or 360 % step:
                raise ValueError(f"effect {self.sprite!r}: a tumble of {self.tumble} degrees a tick is {step} every {TUMBLE_TICKS} ticks, which must divide a full turn and be 120 at most")
        if self.palette is not None and self.palette not in PALETTES:
            raise ValueError(f"effect {self.sprite!r}: there is no palette {self.palette!r} (landryl/palette.py)")
        if self.follow not in FOLLOWS:
            raise ValueError(f"effect {self.sprite!r}: follow {self.follow!r} is not one of {FOLLOWS}")

    @property
    def texture(self) -> str:
        """Name of its textures (without the frame): the sprite and its palette."""
        return f"{self.sprite}_{self.palette}" if self.palette else self.sprite

    @property
    def model(self) -> str:
        """The item model of the display (assets/weapons/items/vfx/, or thing/ for a 3D model)."""
        if self.kind == "model":
            return f"weapons:thing/{self.texture}"
        return f"weapons:vfx/{self.texture}_{self.kind}"

    def steps(self, sprite: Sprite) -> tuple[int, ...]:
        steps = self.frames or tuple(range(len(sprite.frames)))
        if max(steps) >= len(sprite.frames):
            raise ValueError(f"effect {self.sprite!r}: frame {max(steps)} asked, the sprite has {len(sprite.frames)}")
        return steps

    def lifetime(self, sprite: Sprite) -> int:
        """Ticks before the display is removed (also for one that is never removed by itself:
        the time its growth and its drift take)."""
        return self.life or len(self.steps(sprite)) * self.ticks

    def program(self, sprite: Sprite) -> Program:
        level = LEVEL[self.kind] if self.level is None else self.level
        return Program(self.steps(sprite), self.ticks, 0 if self.forever else self.lifetime(sprite), self.spin, self.follow, level,
                       self._end(sprite) is not None, tuple(dust_colour(self.dust)) if self.dust else None, self.hold, self._tumbles(), self.wake)

    def _tumbles(self) -> tuple[tuple[float, ...], ...]:
        """The turns of a model that tumbles: after each TUMBLE_TICKS its top is that much
        further ahead and down, until it is back as it started."""
        if not self.tumble:
            return ()
        step = self.tumble * TUMBLE_TICKS
        base = _quaternion(*self.turn[:2], self.turn[2] + self.bank)
        return tuple(tuple(round(value, 4) for value in _times(_about(0, step * count), base)) for count in range(1, round(360 / step) + 1))

    def _transformation(self, sprite: Sprite, share: float, moved: float) -> dict[str, Any]:
        """The display at `share` of its size and `moved` of its drift (and of its turn)."""
        across = self.size * share
        if self.kind == "model":
            scale = tuple(across * factor for factor in self.stretch)
            place = [a + b * moved for a, b in zip(self.offset, self.drift)]
            if not self.centred:
                place[1] += 0.5 * scale[1]  # a model is drawn around its middle: up by half its height, it stands on the place
            end = self.turn_to or self.turn
            yaw, pitch, roll = (a + (b - a) * moved for a, b in zip(self.turn, end))
            if self.flip:
                scale = (-scale[0], scale[1], scale[2])
            return {
                "translation": [Float(round(value, 4)) for value in place],
                "left_rotation": [Float(round(value, 4)) for value in _quaternion(yaw, pitch, roll + self.bank)],
                "scale": [Float(round(value, 4)) for value in scale],
                "right_rotation": [Float(0), Float(0), Float(0), Float(1)],
            }
        if self.kind == "ground":
            scale = (across, 1.0, across * sprite.aspect)
        elif self.kind == "beam":
            scale = (across, across, self.length * share)
        else:
            scale = (across, across * sprite.aspect, 1.0)
        if self.flip:
            scale = (-scale[0], scale[1], scale[2])
        # around the line ahead; a positive angle raises the left side
        angle = math.radians(-self.bank) / 2
        place = [a + b * moved for a, b in zip(self.offset, self.drift)]
        return {
            "translation": [Float(round(value, 4)) for value in place],
            "left_rotation": [Float(0), Float(0), Float(round(math.sin(angle), 4)), Float(round(math.cos(angle), 4))],
            "scale": [Float(round(value, 4)) for value in scale],
            "right_rotation": [Float(0), Float(0), Float(0), Float(1)],
        }

    def _end(self, sprite: Sprite) -> dict[str, Any] | None:
        """What the display moves to from its second tick: its full size, the end of its drift."""
        if self.grow == 1.0 and self.drift == (0.0, 0.0, 0.0) and (self.turn_to is None or self.turn_to == self.turn):
            return None
        return {"transformation": self._transformation(sprite, 1.0, 1.0), "interpolation_duration": Int(max(1, self.lifetime(sprite) - 1)),
                "start_interpolation": Int(0)}

    def start(self, sprite: Sprite) -> dict[str, Any]:
        """The data of the display on its first tick."""
        components: dict[str, Any] = {
            "minecraft:item_model": self.model,
            "minecraft:custom_model_data": {"floats": [Float(self.steps(sprite)[0])]},
        }
        end = self._end(sprite)
        if end is not None:
            components["minecraft:custom_data"] = {"grow": end}
        data: dict[str, Any] = {
            "item": {"id": EFFECT_ITEM, "count": 1, "components": components},
            "billboard": BILLBOARD[self.kind],
            "transformation": self._transformation(sprite, self.grow, 0.0),
        }
        if self.bright if self.bright is not None else self.kind != "model":
            data["brightness"] = {"sky": 15, "block": 15}
        if self.spin or self.glide or self.follow in ("owner", "turn"):
            data["teleport_duration"] = Int(1)
        return data


def _about(axis: int, degrees: float) -> list[float]:
    """A turn of `degrees` around an axis of a display (0: its left, 1: up, 2: ahead), as the
    game writes it (x, y, z, w)."""
    half = math.radians(degrees) / 2
    turned = [0.0, 0.0, 0.0, math.cos(half)]
    turned[axis] = math.sin(half)
    return turned


def _times(a: list[float], b: list[float]) -> list[float]:
    """The turn `b`, then the turn `a`."""
    ax, ay, az, aw = a
    bx, by, bz, bw = b
    return [aw * bx + ax * bw + ay * bz - az * by, aw * by - ax * bz + ay * bw + az * bx, aw * bz + ax * by - ay * bx + az * bw, aw * bw - ax * bx - ay * by - az * bz]


def _quaternion(yaw: float, pitch: float, roll: float) -> list[float]:
    """The turn of a display, in its own space (x left, y up, z ahead): `roll` degrees the right
    side raised, then `pitch` degrees the front raised, then `yaw` degrees to the right."""
    return _times(_about(1, -yaw), _times(_about(0, -pitch), _about(2, -roll)))


# ------------------------------------------------------------------ resource pack
def _face(texture: str, uv: list[int]) -> dict[str, Any]:
    return {"texture": texture, "uv": uv}


# Flat models, one block across, a picture seen the same from both sides (as a sheet of glass).
# An item display turns the model half a turn around the vertical: the model's -z is ahead and
# its +x is to the right of the display. Faces and their pictures: landryl/item_icon.py FACES.
_PLAIN = [0, 0, 16, 16]
_MIRRORED = [16, 0, 0, 16]
_UPSIDE = [0, 16, 16, 0]
BASE_MODELS: dict[str, list[dict[str, Any]]] = {
    # the top of the picture ahead (-z), its right to the right (+x)
    "ground": [{"from": [0, 8, 0], "to": [16, 8, 16], "faces": {"up": _face("#0", _PLAIN), "down": _face("#0", _UPSIDE)}}],
    # the camera sees the north face of a display turned to it
    "board": [{"from": [0, 0, 8], "to": [16, 16, 8], "faces": {"north": _face("#0", _PLAIN), "south": _face("#0", _MIRRORED)}}],
    "stand": [{"from": [0, 8, 8], "to": [16, 24, 8], "faces": {"north": _face("#0", _PLAIN), "south": _face("#0", _MIRRORED)}}],
    # who made it sees the south face
    "wall": [{"from": [0, 0, 8], "to": [16, 16, 8], "faces": {"south": _face("#0", _PLAIN), "north": _face("#0", _MIRRORED)}}],
    # from the centre (z 8) one block ahead (z -8): a level strip, and an upright one whose
    # picture is the sprite turned a quarter (texture "side": its top to the left)
    "beam": [
        {"from": [0, 8, -8], "to": [16, 8, 8], "faces": {"up": _face("#0", _PLAIN), "down": _face("#0", _UPSIDE)}},
        {"from": [8, 0, -8], "to": [8, 16, 8], "faces": {"west": _face("#side", _PLAIN), "east": _face("#side", _MIRRORED)}},
    ],
}


def thing_model(name: str, scale: float = 1.0, glow: bool = False) -> dict[str, Any]:
    """The data of an item display that shows the 3D model art/models/<name>, standing on the
    display's position (a model stands on its y 0 and is drawn around its middle), `scale` times
    its size; `glow`: as bright as in full light."""
    data: dict[str, Any] = {
        "item": {"id": EFFECT_ITEM, "count": 1, "components": {"minecraft:item_model": f"weapons:thing/{name}"}},
        "billboard": "fixed",
        "transformation": {
            "translation": [Float(0), Float(round(0.5 * scale, 4)), Float(0)],
            "left_rotation": [Float(0), Float(0), Float(0), Float(1)],
            "scale": [Float(scale)] * 3,
            "right_rotation": [Float(0), Float(0), Float(0), Float(1)],
        },
        "teleport_duration": Int(1),
    }
    if glow:
        data["brightness"] = {"sky": 15, "block": 15}
    return data


class VfxAssets:
    """Writes the resource pack files of the effects in use; created once per build, it first
    removes the files of the previous build."""

    FOLDERS = ("assets/weapons/items/vfx", "assets/weapons/models/vfx", "assets/weapons/textures/item/vfx", "assets/weapons/textures/particle",
               "assets/weapons/items/thing", "assets/weapons/models/thing", "assets/weapons/textures/item/thing")
    # the dust particles of the game drawn as crisp dots that shrink (art/vfx/particles)
    DUST = ["dot_0", "dot_0", "dot_1", "dot_1", "dot_2", "dot_2", "dot_3", "dot_4"]

    def __init__(self, folder: Path):
        self.folder = Path(folder)
        self.sprites = load_sprites()
        self.missing: list[str] = []
        self.written: set[str] = set()
        for name in self.FOLDERS:
            shutil.rmtree(self.folder / name, ignore_errors=True)
        for kind, elements in BASE_MODELS.items():
            self._write(f"assets/weapons/models/vfx/base/{kind}.json", {"elements": elements})

    def frames_of(self, name: str) -> list[dict[str, Any]]:
        """The frames of the 3D model art/models/<name>: model.json, then model_1.json..."""
        folder = MODELS / name
        files = [folder / "model.json", *sorted(folder.glob("model_*.json"), key=lambda file: int(file.stem.split("_")[1]))]
        if len(files) > MAX_FRAMES:
            raise ValueError(f"model {name!r}: {len(files)} frames, at most {MAX_FRAMES}")
        return [json.loads(file.read_text(encoding="utf-8")) for file in files]

    def sprite(self, effect: Effect) -> Sprite:
        """The sprite of an effect; one that is not drawn yet is a placeholder (see `missing`).
        For a 3D model: its texture, once for each of its frames."""
        if effect.kind == "model":
            key = f"model:{effect.sprite}"
            if key not in self.sprites:
                if not (MODELS / effect.sprite / "model.json").exists():
                    raise ValueError(f"effect {effect.sprite!r}: there is no model art/models/{effect.sprite} (tools/build_thing_textures.py)")
                texture = Image.open(MODELS / effect.sprite / "texture.png").convert("RGBA")
                self.sprites[key] = Sprite(effect.sprite, tuple(texture for _ in self.frames_of(effect.sprite)), is_ramp(texture))
            model = self.sprites[key]
            if model.ramp and effect.palette is None:
                raise ValueError(f"effect {effect.sprite!r}: the texture of the model is drawn in greys, give the effect a palette")
            if not model.ramp and effect.palette is not None:
                raise ValueError(f"effect {effect.sprite!r}: the model has colours of its own, it takes no palette")
            return model
        if effect.sprite not in self.sprites:
            if effect.sprite not in self.missing:
                self.missing.append(effect.sprite)
            frames = max(effect.frames, default=3) + 1
            self.sprites[effect.sprite] = Sprite(effect.sprite, tuple(_placeholder(index) for index in range(frames)), False)
        sprite = self.sprites[effect.sprite]
        if sprite.ramp and effect.palette is None:
            raise ValueError(f"effect {effect.sprite!r}: the sprite is drawn in greys, give the effect a palette")
        return sprite

    def picture(self, effect: Effect, frame: int) -> Image.Image:
        """A frame of an effect in its colours."""
        sprite = self.sprite(effect)
        return colourize(sprite.frames[frame], effect.palette) if sprite.ramp and effect.palette else sprite.frames[frame]

    def add(self, effect: Effect):
        """Writes what the display of an effect needs: textures, models, item model."""
        sprite = self.sprite(effect)
        if effect.model in self.written:
            return
        self.written.add(effect.model)
        if effect.kind == "model":
            self.thing(effect.sprite, effect.texture, self.picture(effect, 0))
            return
        entries = []
        for frame in range(len(sprite.frames)):
            texture = f"item/vfx/{effect.texture}_{frame}"
            file = self.folder / f"assets/weapons/textures/{texture}.png"
            if not file.exists():
                file.parent.mkdir(parents=True, exist_ok=True)
                self.picture(effect, frame).save(file)
            textures = {"0": f"weapons:{texture}", "particle": f"weapons:{texture}"}
            if effect.kind == "beam":
                # the upright strip of a beam: the same picture with its top to the left
                side = file.with_name(f"{effect.texture}_{frame}_side.png")
                if not side.exists():
                    self.picture(effect, frame).transpose(Image.Transpose.ROTATE_90).save(side)
                textures["side"] = f"weapons:{texture}_side"
            model = f"vfx/{effect.texture}_{effect.kind}_{frame}"
            self._write(f"assets/weapons/models/{model}.json", {"parent": f"weapons:vfx/base/{effect.kind}", "textures": textures})
            entries.append({"type": "minecraft:model", "model": f"weapons:{model}"})
        shown: dict[str, Any] = entries[0]
        if len(entries) > 1:
            shown = {"type": "minecraft:range_dispatch", "property": "minecraft:custom_model_data", "index": 0, "fallback": entries[0],
                     "entries": [{"threshold": frame - 0.5, "model": entry} for frame, entry in enumerate(entries[1:], 1)]}
        self._write(f"assets/weapons/items/{effect.model.partition(':')[2]}.json", {"model": shown})

    def model(self, name: str):
        """Writes what a display showing the 3D model art/models/<name> needs (item weapons:thing/<name>)."""
        if f"weapons:thing/{name}" in self.written:
            return
        self.written.add(f"weapons:thing/{name}")
        self.thing(name, name, Image.open(MODELS / name / "texture.png").convert("RGBA"))

    def thing(self, name: str, shown: str, texture: Image.Image):
        """The item weapons:thing/<shown>: the frames of the model art/models/<name> with a
        texture (its own, or its greys in the colours of a palette); the frame is picked as
        for a sprite (custom model data)."""
        target = self.folder / f"assets/weapons/textures/item/thing/{shown}.png"
        target.parent.mkdir(parents=True, exist_ok=True)
        texture.save(target)
        entries = []
        for frame, model in enumerate(self.frames_of(name)):
            model["textures"] = {key: f"weapons:item/thing/{shown}" for key in model.get("textures", {})}
            file = f"thing/{shown}" if frame == 0 else f"thing/{shown}_{frame}"
            self._write(f"assets/weapons/models/{file}.json", model)
            entries.append({"type": "minecraft:model", "model": f"weapons:{file}"})
        picked: dict[str, Any] = entries[0]
        if len(entries) > 1:
            picked = {"type": "minecraft:range_dispatch", "property": "minecraft:custom_model_data", "index": 0, "fallback": entries[0],
                      "entries": [{"threshold": frame - 0.5, "model": entry} for frame, entry in enumerate(entries[1:], 1)]}
        self._write(f"assets/weapons/items/thing/{shown}.json", {"model": picked})

    def cracks(self, item: str, textures: tuple[str, ...]):
        """The item `item` (weapons:thing/...): a whole block with one of `textures` on each
        face, a frame for each, picked as for a sprite (custom model data). The textures are
        the game's own (the cracks of a block being mined): they are the pack's the player
        uses, and nothing is written for them."""
        if len(textures) > MAX_FRAMES:
            raise ValueError(f"item {item!r}: {len(textures)} frames, at most {MAX_FRAMES}")
        name = item.partition(":")[2]
        entries = []
        for frame, texture in enumerate(textures):
            file = name if frame == 0 else f"{name}_{frame}"
            faces = {face: _face("#0", _PLAIN) for face in ("north", "east", "south", "west", "up", "down")}
            self._write(f"assets/weapons/models/{file}.json", {"textures": {"0": texture, "particle": texture}, "elements": [{"from": [0, 0, 0], "to": [16, 16, 16], "faces": faces}]})
            entries.append({"type": "minecraft:model", "model": f"weapons:{file}"})
        picked = {"type": "minecraft:range_dispatch", "property": "minecraft:custom_model_data", "index": 0, "fallback": entries[0],
                  "entries": [{"threshold": frame - 0.5, "model": entry} for frame, entry in enumerate(entries[1:], 1)]}
        self._write(f"assets/weapons/items/{name}.json", {"model": picked})

    def particles(self):
        """The dust of the game (dust, dust_color_transition) as the dots of art/vfx/particles."""
        names = sorted(set(self.DUST))
        if not all((PARTICLES / f"{name}.png").exists() for name in names):
            self.missing.append("particles dot_0..dot_4")
            return
        for name in names:
            target = self.folder / f"assets/weapons/textures/particle/{name}.png"
            target.parent.mkdir(parents=True, exist_ok=True)
            shutil.copyfile(PARTICLES / f"{name}.png", target)
        for particle in ("dust", "dust_color_transition"):
            self._write(f"assets/minecraft/particles/{particle}.json", {"textures": [f"weapons:{name}" for name in self.DUST]})

    def _write(self, path: str, data: dict[str, Any]):
        file = self.folder / path
        file.parent.mkdir(parents=True, exist_ok=True)
        file.write_text(json.dumps(data, indent=2), encoding="utf-8")


def _placeholder(index: int) -> Image.Image:
    """A sprite that is not drawn yet: a loud square with the number of the frame as dots."""
    image = Image.new("RGBA", (16, 16), (255, 0, 255, 255))
    draw = ImageDraw.Draw(image)
    draw.rectangle((1, 1, 14, 14), outline=(0, 0, 0, 255))
    for dot in range(index + 1):
        draw.point((3 + 2 * dot, 3), fill=(255, 255, 255, 255))
    return image


def vfx_preview(assets: VfxAssets, effects: list[Effect]) -> Image.Image:
    """A sheet with every effect: its frames in its colours, enlarged, and what it is."""
    zoom, gap, label = 3, 8, 14
    rows = []
    for number, effect in enumerate(effects, 1):
        sprite = assets.sprite(effect)
        if effect.kind == "model":
            # the picture tools/build_thing_textures.py drew of it, at a third of its size (the sheet enlarges it again)
            drawn = MODELS / effect.sprite / "preview.png"
            frames = []
            if drawn.exists():
                picture = Image.open(drawn).convert("RGBA")
                frames = [picture.resize((max(1, picture.width // 6), max(1, picture.height // 6)), Image.NEAREST)]
            text = f"{number}  {effect.texture}  model  {effect.size:g} times its size  {effect.lifetime(sprite)} ticks"
            rows.append((text, frames or [_placeholder(0)]))
            continue
        frames = [assets.picture(effect, frame) for frame in range(len(sprite.frames))]
        text = f"{number}  {effect.texture}  {effect.kind}  {effect.size:g} blocks  {effect.lifetime(sprite)} ticks"
        rows.append((text, frames))
    width = max(max(sum(frame.width * zoom + gap for frame in frames) for _, frames in rows), 420) + gap
    height = sum(label + max(frame.height for frame in frames) * zoom + gap for _, frames in rows) + gap
    sheet = Image.new("RGBA", (width, height), (40, 44, 52, 255))
    draw = ImageDraw.Draw(sheet)
    top = gap
    for text, frames in rows:
        draw.text((gap, top), text, fill=(230, 230, 230, 255))
        left = gap
        for frame in frames:
            sheet.alpha_composite(frame.resize((frame.width * zoom, frame.height * zoom), Image.NEAREST), (left, top + label))
            left += frame.width * zoom + gap
        top += label + max(frame.height for frame in frames) * zoom + gap
    return sheet
