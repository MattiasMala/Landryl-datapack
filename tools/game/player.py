"""A player holding a weapon of the pack in the model world (world.py): setting up, holding
the attack button tick by tick, and reading what happened.

    game = Game("test_gladius", nodes=["wide_arc"])
    enemy = game.mob(0, 2.5)                # 2.5 blocks ahead
    game.tick(hold=True, count=9)           # the button held for 9 ticks
    game.moves(), game.hits(enemy)
    game.cast("puncture")                   # an ability, as a command of the player between two ticks

The player stands at (0.5, 64, 0.5) on a flat floor and looks along +Z (yaw 0): their left
is +X. Only weapons:combat/tick runs each tick; a case calls check() when it changes the
held item, as weapons:tick would notice.
"""
import re

from .world import PACK, CompoundTag, Context, Entity, World, snbt

ORIGIN = Context(None, (0.0, 64.0, 0.0), (0.0, 0.0))
ELEMENTS = ["earth", "thunder", "water", "fire", "air", "elemental", "light", "darkness"]
# the weapons the cases use, one per category (definitions/)
CATEGORY = {"test_acies": "acies", "test_gladius": "gladius", "test_gravis": "gravis", "test_hasta": "hasta", "test_telum": "telum", "false_orb_of_dominance": "focus"}
USE_EVERY = 4  # ticks between two uses the game counts while the button is held


def give(player, weapon_id, uid, slot="hotbar.0"):
    """A copy as weapons:give/<id> makes it, without the static components (an old copy: the
    pack gives them again when the weapon is held, weapons:player/style)."""
    first = (PACK / f"data/weapons/function/give/{weapon_id}.mcfunction").read_text(encoding="utf-8").splitlines()[0]
    instance = snbt(re.fullmatch(r"data modify storage weapons:tmp instance set value (\{.*\})", first).group(1))
    instance.putInt("uid", uid)
    data = CompoundTag()
    data.put("weapon", instance)
    player.items[slot] = {"id": "minecraft:carrot_on_a_stick", "components": {"minecraft:custom_data": data}}


class Game:
    """A world after /reload with one player holding `weapon_id`, the skill tree `nodes` bought
    and the ultimate of style `ultimate` (1-3) in use. Every damage type of the weapon deals
    exactly `base`, with no critical hits: a hit is the plain hit times the factors of the move."""

    def __init__(self, weapon_id, nodes=(), ultimate=0, base=1000, seed=1):
        self.world = world = World(seed=seed)
        world.stubs["weapons:combat/dummy/look"] = None  # the action bar of the training dummies
        world.run("weapons:load", ORIGIN)
        self.category = CATEGORY[weapon_id]
        self.player = player = Entity("player", (0.5, 64.0, 0.5))
        world.entities.append(player)
        give(player, weapon_id, 1)
        self.check()
        self.steady(base)
        for node in nodes:
            world.set_score(player, f"weapons.node.{self.category}.{node}", 1)
        if ultimate:
            world.set_score(player, f"weapons.ultimate.{self.category}", ultimate)
        self.pressed = None
        world.log.clear()

    def context(self):
        return Context(self.player, self.player.pos, self.player.rot)

    def check(self):
        """What weapons:tick does when the held item or the armour changed."""
        self.world.run("weapons:player/check", self.context())

    def recompute(self):
        """The player state computed again from the weapon, the armour and the skill tree, as
        the pack does after a change of any of them (the real damage and critical rate of
        the weapon come back: steady() sets the fixed ones again)."""
        self.world.set_score(self.player, "weapons.held_uid", -1)
        self.check()

    def steady(self, base=1000):
        """Every damage type of the held weapon deals exactly `base`, with no critical hits."""
        for element in ELEMENTS:
            if (self.world.score(self.player, f"weapons.damage.{element}.max") or 0) >= 1:
                self.world.set_score(self.player, f"weapons.damage.{element}.min", base)
                self.world.set_score(self.player, f"weapons.damage.{element}.max", base)
        self.world.set_score(self.player, "weapons.id.criticalRate", 0)

    # ------------------------------------------------------------ the world around
    def mob(self, right, ahead, health=1000000.0, name=None):
        """A zombie `right` blocks to the right of the player and `ahead` blocks in front."""
        entity = Entity("zombie", (self.player.pos[0] - right, self.player.pos[1], self.player.pos[2] + ahead), health=health)
        entity.name = name or f"mob({right:g},{ahead:g})"
        self.world.entities.append(entity)
        return entity

    def ally(self, right, ahead, max_hp=1000, hp=500):
        """Another player, with virtual health."""
        entity = Entity("player", (self.player.pos[0] - right, self.player.pos[1], self.player.pos[2] + ahead))
        self.world.entities.append(entity)
        scores = {"weapons.max_hp": max_hp, "weapons.hp": hp, "weapons.id.healingEfficiency": 0, "weapons.pieces.light": 0, "weapons.pid": 1000 + len(self.world.entities)}
        for objective, value in scores.items():
            self.world.set_score(entity, objective, value)
        return entity

    def dummy(self, right, ahead, old=False):
        """A training dummy as weapons:dummy/give places it; `old`: one placed before dummies
        lost their arms, which takes the item a player right clicks it with."""
        entity = Entity("armor_stand", (self.player.pos[0] - right, self.player.pos[1], self.player.pos[2] + ahead))
        entity.name = "dummy"
        entity.tags |= {"weapons.dummy"} if old else {"weapons.dummy", "weapons.dummy.bare"}
        self.world.entities.append(entity)
        return entity

    def boxes(self):
        """The click boxes of the training dummies."""
        return [e for e in self.world.entities if e.type == "minecraft:interaction"]

    # ------------------------------------------------------------ time
    def tick(self, hold=False, count=1, on=None):
        """`count` game ticks, with the attack button held or not. `on`: an interaction entity
        the crosshair is on, within reach: the game gives the right click to it, not to the
        held item (Interaction.interact)."""
        for _ in range(count):
            world = self.world
            world.tick += 1
            if hold:
                if self.pressed is None:
                    self.pressed = world.tick
                if (world.tick - self.pressed) % USE_EVERY == 0:
                    if on is None:
                        world.set_score(self.player, "weapons.use", (world.score(self.player, "weapons.use") or 0) + 1)
                    else:
                        on.target = self.player
                        on.nbt.put("interaction", snbt(f"{{timestamp: {world.tick}L}}"))
            else:
                self.pressed = None
            world.run("weapons:combat/tick", ORIGIN)

    def cast(self, key, test=False, wait=False):
        """Casts an ability or an ultimate of the held weapon's category as the player does with
        a command (between two ticks): weapons:ability/<category>/<key>, which needs the node, or
        its /test, which the test panel runs. Unless `wait`, a cooldown or a recast guard of an
        ability still running from an earlier cast of the case is over first, and the mana is
        full again (most cases look at what an ability does, not at what it costs)."""
        if not test and not wait:
            guard = f"weapons.rc.{self.category}.{key}"
            if guard in self.world.objectives:  # an ability that costs mana: its guard, never its cooldown score
                self.world.set_score(self.player, guard, 0)
            elif f"weapons.cd.{self.category}.{key}" in self.world.objectives:
                self.world.set_score(self.player, f"weapons.cd.{self.category}.{key}", 0)
            most = self.world.score(self.player, "weapons.mana_max")
            if most:
                self.world.set_score(self.player, "weapons.mana", most * 1000)  # full, in MANA_UNITths of a point
        return self.world.run(f"weapons:ability/{self.category}/{key}{'/test' if test else ''}", self.context())

    def hurt(self, attacker, tenths=40):
        """A vanilla hit of `tenths` tenths of a health point that Resistance blocked
        (weapons:health/hurt); returns the virtual health lost."""
        self.player.attacker = attacker
        self.world.set_score(self.player, "weapons.hurt", tenths)
        before = self.score("weapons.hp")
        self.world.run("weapons:health/hurt", self.context())
        return before - self.score("weapons.hp")

    # ------------------------------------------------------------ what happened
    def moves(self):
        """(tick, move) of every move started."""
        return [(tick, what) for tick, kind, _, what in self.world.log if kind == "move"]

    def hits(self, target=None):
        """(tick, entity, virtual damage) of every hit dealt."""
        return [(tick, entity, data[1]) for tick, kind, entity, data in self.world.log if kind == "damage" and (target is None or entity is target)]

    def summons(self, kind):
        """Ticks at which entities of a type were summoned."""
        return [tick for tick, what, entity, _ in self.world.log if what == "summon" and entity.type == f"minecraft:{kind}"]

    def displays(self):
        """The item displays that show a weapon during an attack (not the effects)."""
        return [e for e in self.world.entities if e.type == "minecraft:item_display" and "weapons.display" in e.tags]

    def markers(self):
        return [e for e in self.world.entities if e.type == "minecraft:marker"]

    def hidden(self):
        """Whether the held weapon is hidden in the hand."""
        held = self.player.items.get(self.player.slot("weapon.mainhand"))
        return held is not None and "minecraft:custom_model_data" in held["components"]

    def score(self, objective, holder=None):
        return self.world.score(holder or self.player, objective)

    @staticmethod
    def motion(entity):
        """The Motion a command gave an entity, None when none did."""
        if not entity.nbt.contains("Motion"):
            return None
        return tuple(float(value) for value in str(entity.nbt.get("Motion").toString()).strip("[]").replace("d", "").split(","))
