"""The nodes of the Beastmaster style of the Telum tree, played on the model world
(tools/check_nodes.py). What each should do comes from its text in
definitions/tree_telum.bolt; the numbers the texts do not give are read from the
constants of src/data/weapons/module/nodes/telum_beastmaster.bolt."""
import re
from pathlib import Path

from check_abilities import CRIT, PLAIN, WEAPON, icons, named, numbers, swing, taunts, things
from game.player import Game
from game.report import check
from game.world import Context, Entity, snbt
from landryl.combat import cooldown_ticks

MODULE = Path(__file__).resolve().parents[2] / "src/data/weapons/module/nodes/telum_beastmaster.bolt"
N = {name: float(value) if "." in value else int(value)
     for name, value in re.findall(r"^([A-Z][A-Z0-9_]*) = (-?\d+(?:\.\d+)?)\s*(?:#.*)?$", MODULE.read_text(encoding="utf-8"), re.M)}


def angers(game):
    return [(tick, getattr(entity, "name", entity.type.split(":")[1]), getattr(at, "name", at and at.type.split(":")[1]))
            for tick, what, entity, at in game.world.log if what == "anger"]


def dist(a, b):
    """The distance between two entities along the ground."""
    return ((a.pos[0] - b.pos[0]) ** 2 + (a.pos[2] - b.pos[2]) ** 2) ** 0.5


def stranger_arrow(game, enemy):
    """An arrow of another archer (pid 4242) hitting an enemy: the arrow hook run as the
    pack runs it, as the arrow where it hit, the enemy tagged weapons.target."""
    arrow = Entity("arrow", (enemy.pos[0], enemy.pos[1], enemy.pos[2] - 0.5))
    game.world.entities.append(arrow)
    enemy.tags.add("weapons.target")
    game.world.set_score("#p.owner", "weapons.calc", 4242)
    game.world.run("weapons:ability/arrow", Context(arrow, arrow.pos, (0.0, 0.0)))
    enemy.tags.discard("weapons.target")
    game.world.entities.remove(arrow)


def wolf_game(nodes):
    """A game with Call Wolf and more nodes, a prey 8 blocks ahead, the wolf called."""
    game = Game(WEAPON["telum"], nodes=["call_wolf", *nodes])
    prey = game.mob(0, 8, name="prey")
    game.cast("call_wolf")
    game.tick()
    return game, prey, things(game, "weapons.wolf")[0]


def bites_of(game, prey, start, ticks):
    """The virtual damage of the hits on the prey over some ticks."""
    game.tick(count=ticks)
    return [amount for _, who, amount in named(game.hits())[start:] if who == "prey"]


def kinship():
    b, a = PLAIN["telum"], numbers("telum")
    # "Your pets deal +8% of your damage per level."
    game, prey, wolf = wolf_game(["kinship"])
    game.world.set_score(game.player, "weapons.node.telum.kinship", 3)
    swing(game)
    wolf.pos = (prey.pos[0], prey.pos[1], prey.pos[2] - 1.5)
    start = len(game.hits())
    bites = bites_of(game, prey, start, a["WOLF_EVERY"] + 2)
    check("kinship: at level 3 the wolf's bite is 50% + 3 x 8% of the archer's damage",
          bites[:1], [b * (500 + 3 * N["KINSHIP_LEVEL"]) // 1000])
    game, prey, wolf = wolf_game([])
    swing(game)
    wolf.pos = (prey.pos[0], prey.pos[1], prey.pos[2] - 1.5)
    start = len(game.hits())
    bites = bites_of(game, prey, start, a["WOLF_EVERY"] + 2)
    check("kinship: without the node the bite is the plain 50%", bites[:1], [b * 500 // 1000])


def tracker():
    b, a = PLAIN["telum"], numbers("telum")
    # "...their first bite on them is a critical hit."
    game, prey, wolf = wolf_game(["tracker"])
    swing(game)
    check("tracker: an enemy an arrow hit is tracked, a claw over it",
          ((game.score("weapons.a.tracked", prey) or 0) > 0, icons(game, prey)), (True, ["tracked"]))
    wolf.pos = (prey.pos[0], prey.pos[1], prey.pos[2] - 1.5)
    start = len(game.hits())
    bites = bites_of(game, prey, start, 2 * a["WOLF_EVERY"] + 5)
    plain = b * 500 // 1000
    check("tracker: the first bite is a critical hit, the next is not", bites[:2], [plain * CRIT // 1000, plain])
    # "Your pets find the enemies your arrows have hit...": a wolf called after the arrow
    # goes for the already tracked enemy with no new arrow
    game = Game(WEAPON["telum"], nodes=["call_wolf", "tracker"])
    game.mob(0, 8, name="prey")
    swing(game)
    game.cast("call_wolf")
    game.tick(count=N["TRACK_EVERY"] + 2)
    check("tracker: a wolf called later finds the tracked enemy by itself",
          [(who, at) for _, who, at in angers(game)], [("wolf", "prey")])
    # without the node: nothing tracked, the late wolf stays idle
    game = Game(WEAPON["telum"], nodes=["call_wolf"])
    prey = game.mob(0, 8, name="prey")
    swing(game)
    game.cast("call_wolf")
    game.tick(count=N["TRACK_EVERY"] + 2)
    check("tracker: without the node no track and no find",
          (game.score("weapons.a.tracked", prey), angers(game)), (None, []))


def wild_call():
    b = PLAIN["telum"]
    ally_tags = {"weapons.pet", "weapons.companion", "weapons.wild_ally"}
    bite = b * N["WILD_FACTOR"] // 1000
    # "...the wolves, foxes and other wild animals within 12 blocks fight on your side for 20 s."
    game = Game(WEAPON["telum"], nodes=["call_wolf", "wild_call"])
    fox = Entity("fox", (2.5, 64.0, 1.5))
    fox.name = "fox"
    stray = Entity("wolf", (4.5, 64.0, 0.5))
    stray.name = "stray"
    far = Entity("fox", (0.5, 64.0, 20.5))
    far.name = "far"
    tame = Entity("wolf", (-2.5, 64.0, 0.5))
    tame.name = "tame"
    tame.nbt.put("Owner", snbt("[I;999,0,0,0]"))
    for animal in (fox, stray, far, tame):
        game.world.entities.append(animal)
    game.cast("call_wolf")
    game.tick()
    check("wild call: the wild animals within 12 blocks are the archer's pets and companions",
          [sorted(e.tags & ally_tags) for e in (fox, stray)], [sorted(ally_tags)] * 2)
    check("wild call: never one too far, never a tamed one", (far.tags & ally_tags, tame.tags & ally_tags), (set(), set()))
    check("wild call: an allied animal's own walk is stilled (a speed modifier; gravity and knockback stay)",
          [("minecraft:movement_speed", "weapons:wild_still") in e.modifiers for e in (fox, stray, far)], [True, True, False])
    # nothing hostile anywhere: they only keep to the archer's side
    game.tick(count=40)
    check("wild call: with nothing to fight they keep within WILD_NEAR of the archer",
          N["WILD_NEAR"] - N["WILD_SPEED"] - 0.01 <= dist(stray, game.player) <= N["WILD_NEAR"], True)
    game.tick(count=N["WILD_TICKS"])
    check("wild call: after 20 s they are wild again: no tag, no modifier left, unharmed",
          (fox.tags & ally_tags, sorted(fox.modifiers | stray.modifiers), fox.health == fox.max_health,
           game.hits(fox) + game.hits(stray)), (set(), [], True, []))
    # a hostile mob near an allied animal, no arrow shot: the nearest monster of the game is
    # hunted by the animal itself, bite after bite, then the next one; a cow is left alone
    game = Game(WEAPON["telum"], nodes=["call_wolf", "wild_call"])
    fox = Entity("fox", (2.5, 64.0, 1.5))
    fox.name = "fox"
    game.world.entities.append(fox)
    cow = Entity("cow", (2.5, 64.0, 3.5))  # 2 blocks from the fox: in its face
    cow.name = "cow"
    game.world.entities.append(cow)
    brute = game.mob(-2, 9, name="brute")  # a zombie 8 blocks from the fox
    second = game.mob(-2, 14, name="second")  # a zombie behind it
    game.cast("call_wolf")
    game.tick()
    game.tick(count=25)
    check("wild call: with no arrow the animal walks to the nearest hostile mob and bites it",
          (dist(fox, brute) <= N["WILD_REACH"] + 0.01, sorted(set(amount for _, who, amount in named(game.hits()) if who == "brute"))),
          (True, [bite]))
    check("wild call: the enemy it bites is turned on it to fight back",
          {(who, by) for _, who, by in taunts(game)} >= {("brute", "fox")}, True)
    check("wild call: a cow two blocks from it is left alone",
          (game.hits(cow), [t for t in taunts(game) if t[1] == "cow"], icons(game, cow), cow.pos), ([], [], [], (2.5, 64.0, 3.5)))
    brute.health = 0.5
    game.tick(count=N["WILD_EVERY"] + 2)
    check("wild call: the next bite kills the first hostile", brute.alive, False)
    game.tick(count=45)
    check("wild call: then it takes the next hostile by itself",
          (dist(fox, second) <= N["WILD_REACH"] + 0.01, bite in [amount for _, who, amount in named(game.hits()) if who == "second"]),
          (True, True))
    second.health = 0.5
    game.tick(count=N["WILD_EVERY"] + 2)
    game.tick(count=60)
    check("wild call: with nothing left to fight it comes back and stays near the archer",
          N["WILD_NEAR"] - N["WILD_SPEED"] - 0.01 <= dist(fox, game.player) <= N["WILD_NEAR"], True)
    # a mob of any kind that is after the archer is hunted too
    game = Game(WEAPON["telum"], nodes=["call_wolf", "wild_call"])
    fox = Entity("fox", (2.5, 64.0, 1.5))
    fox.name = "fox"
    game.world.entities.append(fox)
    mad = Entity("cow", (0.5, 64.0, 6.5))
    mad.name = "mad"
    mad.target = game.player
    game.world.entities.append(mad)
    game.cast("call_wolf")
    game.tick()
    game.tick(count=25)
    check("wild call: a mob that is after the archer is hunted, whatever it is",
          (dist(fox, mad) <= N["WILD_REACH"] + 0.01, sorted(set(amount for _, who, amount in named(game.hits()) if who == "mad"))),
          (True, [bite]))
    # the prey of the pack is the enemy the archer's arrow hit last, before any mob the
    # animals chose themselves, and they cross a step of one block on their way to it
    game = Game(WEAPON["telum"], nodes=["call_wolf", "wild_call"])
    fox = Entity("fox", (2.5, 64.0, 1.5))
    fox.name = "fox"
    game.world.entities.append(fox)
    near_one = game.mob(-3, 4, name="near")  # the enemy nearest to the fox
    prey = game.mob(0, 12, name="prey")  # farther away, on the arrow's line
    game.world.solid.add((1, 64, 6))  # a step of one block across the fox's way to the prey
    game.world.solid.add((2, 64, 6))
    game.world.solid.add((3, 64, 6))
    game.cast("call_wolf")
    game.tick()
    game.tick(count=12)
    check("wild call: before any arrow the animal fights the hostile it chose itself",
          bite in [amount for _, who, amount in named(game.hits()) if who == "near"], True)
    # another archer's arrow on the far enemy moves nobody
    stranger_arrow(game, prey)
    game.tick(count=5)
    check("wild call: another archer's arrow does not point the pack",
          (icons(game, prey), game.hits(prey), game.score("weapons.a.wild_quarry", prey)), ([], [], None))
    # the archer's own arrow does: the claw icon rides the prey, the pack leaves its own
    # choice and walks to it
    swing(game)
    check("wild call: the enemy the arrow hit is the prey, a claw icon over it",
          (icons(game, prey), (game.score("weapons.a.wild_quarry", prey) or 0) > 0), (["wild"], True))
    game.tick(count=80)
    heights = [data[1][1] for _, kind, who, data in game.world.log if kind == "tp" and who is fox]
    bites = [(tick, amount) for tick, who, amount in named(game.hits()) if who == "prey"]
    check("wild call: the pack leaves the enemy it chose for the one the arrow hit",
          (dist(fox, prey) <= N["WILD_REACH"] + 0.01, named(game.hits())[-1][1]), (True, "prey"))
    check("wild call: it climbed the one-block step on its way and came back to the ground",
          (max(heights) > 64.0, fox.pos[1]), (True, 64.0))
    # the first hit on the prey is the arrow itself; then the bites of the fox
    check("wild call: it bites for WILD_FACTOR every WILD_EVERY ticks",
          (sorted(set(amount for _, amount in bites[1:])), {later - earlier for (earlier, _), (later, _) in zip(bites[1:], bites[2:])}),
          ([bite], {N["WILD_EVERY"]}))
    check("wild call: the prey is turned on the animal to fight back",
          {(who, by) for _, who, by in taunts(game)} >= {("prey", "fox")}, True)
    # the prey dies: the pack goes on by itself to the hostile it had left
    prey.health = 0.5
    game.tick(count=N["WILD_EVERY"] + 2)
    check("wild call: the next bite kills the prey", prey.alive, False)
    before_back = len(game.hits(near_one))
    game.tick(count=50)
    check("wild call: with the prey dead it goes on by itself instead of walking back",
          (dist(fox, near_one) <= N["WILD_REACH"] + 0.01, len(game.hits(near_one)) > before_back), (True, True))
    # an arrow that kills at once leaves no prey: no claw, and the pack goes on by itself
    game = Game(WEAPON["telum"], nodes=["call_wolf", "wild_call"])
    fox = Entity("fox", (2.5, 64.0, 1.5))
    fox.name = "fox"
    game.world.entities.append(fox)
    first = game.mob(0, 8, name="first")  # on the arrow's line
    other = game.mob(-3, 8, name="other")  # the hostile nearest to the fox
    game.cast("call_wolf")
    game.tick()
    first.health = 0.05
    swing(game)
    check("wild call: an arrow that kills at once leaves no prey and no claw",
          (first.alive, icons(game, other), game.score("weapons.a.wild_quarry", first)), (False, [], None))
    game.tick(count=30)
    check("wild call: the pack goes on by itself after the killing arrow",
          (dist(fox, other) <= N["WILD_REACH"] + 0.01, bite in [amount for _, who, amount in named(game.hits()) if who == "other"]),
          (True, True))
    # Kill Command with only wild allies: each leaps on the target at once, at 250% of its
    # own share, and the target becomes the prey of the pack
    game = Game(WEAPON["telum"], nodes=["call_wolf", "wild_call", "kill_command"])
    fox = Entity("fox", (2.5, 64.0, 1.5))
    fox.name = "fox"
    game.world.entities.append(fox)
    prey = game.mob(0, 10, name="prey")
    game.cast("call_wolf")
    game.tick()
    game.world.entities.remove(things(game, "weapons.wolf")[0])  # only the wild ally is left
    start = len(game.hits())
    game.cast("kill_command")
    game.tick()
    leap = b * (N["WILD_FACTOR"] * N["COMMAND_SHARE"] // 1000) // 1000
    check("wild call: Kill Command with only wild allies leaps each on the target for 250% of its share",
          ([amount for _, _, amount in named(game.hits())[start:]], round(dist(fox, prey), 2)), ([leap], 1.2))
    check("wild call: the commanded target becomes the prey of the pack",
          (icons(game, prey), (game.score("weapons.a.wild_quarry", prey) or 0) > 0), (["wild"], True))
    # Kill Command with the wolf and a wild ally together: each leaps for its own share
    game = Game(WEAPON["telum"], nodes=["call_wolf", "wild_call", "kill_command"])
    fox = Entity("fox", (2.5, 64.0, 1.5))
    fox.name = "fox"
    game.world.entities.append(fox)
    prey = game.mob(0, 10, name="prey")
    game.cast("call_wolf")
    game.tick()
    a = numbers("telum")
    start = len(game.hits())
    game.cast("kill_command")
    game.tick()
    check("wild call: Kill Command leaps the wolf and the wild ally together, each for its share",
          sorted(amount for _, _, amount in named(game.hits())[start:]),
          sorted((leap, b * (a["WOLF_FACTOR"] * a["COMMAND_FACTOR"] // 1000) // 1000)))
    # Pack Volley with only wild allies: on the fourth shot the ally leaps on the enemy the
    # arrow hit, for its own share; the fox is penned behind blocks so no bite of its own
    # walk can land before the volley
    game = Game(WEAPON["telum"], nodes=["pack_volley", "call_wolf", "wild_call"])
    fox = Entity("fox", (6.5, 64.0, 0.5))
    fox.name = "fox"
    game.world.entities.append(fox)
    for pen_x, pen_z in ((5, -1), (5, 0), (5, 1), (6, -1), (6, 1), (7, -1), (7, 0), (7, 1)):
        game.world.solid.add((pen_x, 64, pen_z))
        game.world.solid.add((pen_x, 65, pen_z))
    prey = game.mob(0, 8, name="prey")
    game.cast("call_wolf")
    game.tick()
    game.world.entities.remove(things(game, "weapons.wolf")[0])
    cd = cooldown_ticks()[game.score("weapons.speed_tier")]
    game.tick(hold=True, count=3 * cd + 1)
    game.tick(count=6)
    arrows = [tick for tick, who, amount in named(game.hits()) if who == "prey" and amount == b]
    volley = sorted(amount for tick, who, amount in named(game.hits()) if who == "prey" and tick == arrows[3] and amount != b)
    check("wild call: Pack Volley with only wild allies leaps the ally on the fourth shot for its own share",
          (len(arrows), volley, round(dist(fox, prey), 2)), (4, [bite], 1.2))
    # Pack Volley with the wolf and a wild ally together: each leaps for its own damage
    game = Game(WEAPON["telum"], nodes=["pack_volley", "call_wolf", "wild_call"])
    fox = Entity("fox", (6.5, 64.0, 0.5))
    fox.name = "fox"
    game.world.entities.append(fox)
    for pen_x, pen_z in ((5, -1), (5, 0), (5, 1), (6, -1), (6, 1), (7, -1), (7, 0), (7, 1)):
        game.world.solid.add((pen_x, 64, pen_z))
        game.world.solid.add((pen_x, 65, pen_z))
    prey = game.mob(0, 8, name="prey")
    game.cast("call_wolf")
    game.tick()
    game.tick(hold=True, count=3 * cd + 1)
    game.tick(count=6)
    arrows = [tick for tick, who, amount in named(game.hits()) if who == "prey" and amount == b]
    volley = sorted(amount for tick, who, amount in named(game.hits()) if who == "prey" and tick == arrows[3] and amount != b)
    check("wild call: Pack Volley leaps the wolf and the wild ally together, each for its own damage",
          volley, sorted((bite, b * a["WOLF_FACTOR"] // 1000)))
    # the archer's own arrow flies through an allied animal and never hurts it
    game = Game(WEAPON["telum"], nodes=["call_wolf", "wild_call"])
    ally = Entity("fox", (0.5, 64.0, 4.5))
    ally.name = "ally"
    game.world.entities.append(ally)
    game.mob(0, 8, name="prey")
    game.cast("call_wolf")
    game.tick()
    swing(game)
    check("wild call: an arrow flies through an allied animal, which is never hurt",
          (b in [amount for _, who, amount in named(game.hits()) if who == "prey"], game.hits(ally)), (True, []))
    # without the node the call recruits nobody
    game = Game(WEAPON["telum"], nodes=["call_wolf"])
    alone = Entity("fox", (2.5, 64.0, 1.5))
    alone.name = "alone"
    game.world.entities.append(alone)
    game.cast("call_wolf")
    game.tick(count=20)
    check("wild call: without the node the wild stay wild, unmoved and untouched",
          (alone.tags & ally_tags, alone.modifiers, alone.pos), (set(), set(), (2.5, 64.0, 1.5)))


def companion_of(game, right, ahead, kind="cow", owner=4242):
    """A wild ally of Wild Call standing in the world, as the join leaves it (the three tags,
    the owner's number in weapons.t.owner): by default another archer's, who is not even here."""
    animal = Entity(kind, (game.player.pos[0] - right, game.player.pos[1], game.player.pos[2] + ahead))
    animal.name = "ally"
    animal.tags |= {"weapons.wild_ally", "weapons.pet", "weapons.companion"}
    game.world.entities.append(animal)
    game.world.set_score(animal, "weapons.t.owner", owner)
    return animal


def fire_ticks(entity):
    """The Fire ticks a command set on an entity."""
    if not entity.nbt.contains("Fire"):
        return 0
    return int(str(entity.nbt.get("Fire")).rstrip("sbL"))


def never_target():
    """A companion of the players is never a target of a player or of what belongs to a
    player: it takes no hit, is never picked, marked, burned, pulled or taunted, and a view
    line, a projectile and a melee ray go past it to the enemy behind (the designer's rule
    for the wild animals of Wild Call, applied to every weapons.companion)."""
    b = PLAIN["telum"]
    a = numbers("telum")
    # an arrow shot through an ally hits the enemy behind it
    game = Game(WEAPON["telum"])
    blocker = companion_of(game, 0, 4)
    enemy = game.mob(0, 8, name="enemy")
    swing(game)
    check("never target: an arrow flies through an ally and hits the enemy behind",
          (named(game.hits(enemy))[:1], game.hits(blocker), game.motion(blocker)),
          ([(game.hits(enemy)[0][0] if game.hits(enemy) else 0, "enemy", b)], [], None))
    # an ability that looks: the ally in front of the enemy never stops the view
    game = Game(WEAPON["telum"], nodes=["sniper_s_mark"])
    blocker = companion_of(game, 0, 4)
    enemy = game.mob(0, 8, name="enemy")
    game.cast("sniper_s_mark")
    game.tick(count=10)
    check("never target: the view of Sniper's Mark goes past the ally to the enemy behind",
          ((game.score("weapons.a.sniped", enemy) or 0) > 0, icons(game, enemy)), (True, ["sniper"]))
    check("never target: the ally in front is not marked",
          (game.score("weapons.a.sniped", blocker), icons(game, blocker)), (None, []))
    # Kill Command with an ally on the view line: the enemy behind it is the prey
    game = Game(WEAPON["telum"], nodes=["call_wolf", "wild_call", "kill_command"])
    packmate = Entity("fox", (2.5, 64.0, 1.5))
    packmate.name = "packmate"
    game.world.entities.append(packmate)
    blocker = companion_of(game, 0, 4)
    enemy = game.mob(0, 8, name="enemy")
    game.cast("call_wolf")
    game.tick()
    game.world.entities.remove(things(game, "weapons.wolf")[0])  # only the wild ally leaps
    leap = b * (N["WILD_FACTOR"] * N["COMMAND_SHARE"] // 1000) // 1000
    game.cast("kill_command")
    game.tick()
    check("never target: Kill Command looks past the ally: the enemy behind is the prey",
          (leap in [amount for _, who, amount in named(game.hits()) if who == "enemy"],
           icons(game, enemy), (game.score("weapons.a.wild_quarry", enemy) or 0) > 0),
          (True, ["wild"], True))
    check("never target: the ally in front of the prey is not hit, taunted or claimed",
          (game.hits(blocker), [t for t in taunts(game) if t[1] == "ally"],
           game.score("weapons.a.wild_quarry", blocker), icons(game, blocker)),
          ([], [], None, []))
    # Kill Command with the ally alone: nothing is sent, the cooldown is given back
    game = Game(WEAPON["telum"], nodes=["call_wolf", "wild_call", "kill_command"])
    packmate = Entity("fox", (2.5, 64.0, 1.5))
    packmate.name = "packmate"
    game.world.entities.append(packmate)
    blocker = companion_of(game, 0, 4)
    game.cast("call_wolf")
    game.tick()
    game.world.entities.remove(things(game, "weapons.wolf")[0])
    game.cast("kill_command")
    game.tick(count=3)
    check("never target: Kill Command on an ally alone finds nothing and gives its cooldown back",
          (game.hits(blocker), [t for t in taunts(game) if t[1] == "ally"],
           game.score("weapons.a.wild_quarry", blocker), game.score("weapons.cd.telum.kill_command")),
          ([], [], None, 0))
    # a thing of the archer that hits around: the ally inside the blast is not hurt
    game = Game(WEAPON["telum"], nodes=["explosive_arrow"])
    carrier = game.mob(0, 6, name="carrier")
    ally = companion_of(game, 1.5, 5.5, kind="fox")
    before = (ally.pos, game.motion(ally))
    game.cast("explosive_arrow")
    game.tick(count=a["BOMB_FUSE"] + 15)
    check("never target: the bomb on the enemy spares the ally inside its blast",
          (b * a["BOMB_FACTOR"] // 1000 in [amount for _, _, amount in game.hits(carrier)],
           game.hits(ally), ally.pos, game.motion(ally)),
          (True, [], before[0], before[1]))
    # a trap of another archer: an ally alone does not set it off, and does not burn
    ah = numbers("hasta")
    game = Game(WEAPON["hasta"], nodes=["wildfire_trap"])
    ally = companion_of(game, 0, 30, kind="fox")
    game.cast("wildfire_trap")
    game.tick(count=int(ah["TRAP_FLIGHT"]) + int(ah["TRAP_ARM"]) + 4)
    trap = things(game, "weapons.thing")[0]
    ally.pos = (trap.pos[0] + 1.0, trap.pos[1], trap.pos[2])
    game.tick(count=12)
    check("never target: an ally alone does not set a trap off", (trap.alive, fire_ticks(ally)), (True, 0))
    enemy = game.mob(0, 2, name="enemy")
    enemy.pos = (trap.pos[0] - 1.0, trap.pos[1], trap.pos[2])
    game.tick(count=14)
    check("never target: the enemy sets the trap off and burns, the ally beside it does not",
          (fire_ticks(enemy) > 0, len(game.hits(enemy)) > 0, fire_ticks(ally), game.hits(ally)),
          (True, True, 0, []))
    # a drag that goes on (Arcane Orb) never moves an ally
    af = numbers("focus")
    game = Game(WEAPON["focus"], nodes=["arcane_orb"])
    ally = companion_of(game, 0.5, 3.5, kind="fox")
    enemy = game.mob(-1.0, 4, name="enemy")
    game.cast("arcane_orb")
    game.tick(count=int(4 / af["ORB_SPEED"]) + 4)
    check("never target: the orb drags the enemy and never the ally",
          (game.motion(enemy) is not None, game.motion(ally), game.hits(ally)), (True, None, []))
    # a melee attack: the single-target ray goes past the ally to the enemy behind
    game = Game(WEAPON["acies"])
    blocker = companion_of(game, 0, 1.5)
    enemy = game.mob(0, 2.8, name="enemy")
    swing(game)
    check("never target: a stab goes past the ally in front and hits the enemy behind",
          (len(game.hits(enemy)) > 0, game.hits(blocker), game.motion(blocker)), (True, [], None))


def thick_fur():
    # "+10% health of your pets per level."
    game, _, wolf = wolf_game(["thick_fur"])
    game.world.set_score(game.player, "weapons.node.telum.thick_fur", 2)
    game.cast("call_wolf")
    game.tick()
    wolf = things(game, "weapons.wolf")[0]
    check("thick fur: at level 2 the wolf's health grows by a fifth of its own",
          ("minecraft:max_health", "weapons:thick_fur_2") in wolf.modifiers, True)
    game, _, wolf = wolf_game([])
    check("thick fur: without the node the wolf keeps its health",
          [m for m in wolf.modifiers if "thick_fur" in m[1]], [])
    # a wild ally wears the fur only while it is allied
    game = Game(WEAPON["telum"], nodes=["call_wolf", "wild_call", "thick_fur"])
    fox = Entity("fox", (2.5, 64.0, 1.5))
    fox.name = "fox"
    game.world.entities.append(fox)
    game.cast("call_wolf")
    game.tick()
    check("thick fur: a wild ally gets it while it fights",
          ("minecraft:max_health", "weapons:thick_fur_1") in fox.modifiers, True)
    game.tick(count=N["WILD_TICKS"])
    check("thick fur: and sheds it when it goes free",
          [m for m in fox.modifiers if "thick_fur" in m[1]], [])


def pack_leader():
    b, a = PLAIN["telum"], numbers("telum")
    # "A second wolf answers your call. Your own arrows deal 25% less damage."
    game = Game(WEAPON["telum"], nodes=["call_wolf", "pack_leader"])
    prey = game.mob(0, 8, name="prey")
    game.cast("call_wolf")
    game.tick()
    wolves = things(game, "weapons.wolf")
    check("pack leader: two wolves answer, each exactly like the one wolf of today",
          [(e.type, str(e.nbt.get("Owner")), e.attributes.get("minecraft:attack_damage")) for e in wolves],
          [("minecraft:wolf", f"[I;{game.player.number},0,0,0]", 0.0)] * 2)
    game.cast("call_wolf")
    game.tick()
    pair = things(game, "weapons.wolf")
    check("pack leader: a new call replaces the pair",
          (len(pair), any(old in pair for old in wolves)), (2, False))
    start = len(game.hits())
    swing(game)
    arrow = [amount for _, who, amount in named(game.hits())[start:] if who == "prey"]
    check("pack leader: the archer's own arrow deals 25% less", arrow[:1], [b * N["PACK_LESS"] // 1000])
    check("pack leader: the arrow sends both wolves on what it hit",
          [(who, at) for _, who, at in angers(game)], [("wolf", "prey")] * 2)
    pair[0].pos = (prey.pos[0] - 1.0, prey.pos[1], prey.pos[2] - 1.5)
    pair[1].pos = (prey.pos[0] + 1.0, prey.pos[1], prey.pos[2] - 1.5)
    start = len(game.hits())
    game.tick(count=a["WOLF_EVERY"] + 2)
    bites = [amount for _, who, amount in named(game.hits())[start:] if who == "prey"]
    check("pack leader: each wolf bites for the 50% of today", sorted(bites[:2]), [b * 500 // 1000] * 2)
    # Kill Command speaks of pets: it leaps both wolves
    game = Game(WEAPON["telum"], nodes=["call_wolf", "pack_leader", "kill_command"])
    game.mob(0, 10, name="prey")
    game.cast("call_wolf")
    game.tick()
    start = len(game.hits())
    game.cast("kill_command")
    game.tick()
    check("pack leader: Kill Command leaps both wolves, each for 250% of its damage",
          [amount for _, _, amount in named(game.hits())[start:]], [b * 1250 // 1000] * 2)
    # the arrows of the abilities are the archer's own; what a ballista shoots is not
    game = Game(WEAPON["telum"], nodes=["pack_leader", "piercing_shot"])
    game.mob(0, 6, name="prey")
    game.cast("piercing_shot")
    game.tick(count=10)
    check("pack leader: an ability's arrow loses the quarter too",
          [amount for _, _, amount in named(game.hits())], [b * 1500 // 1000 * N["PACK_LESS"] // 1000])
    game = Game(WEAPON["telum"], nodes=["pack_leader", "ballista"])
    game.mob(0, 10, name="prey")
    game.cast("ballista")
    game.tick(count=25)
    check("pack leader: what a ballista shoots is not the archer's own arrow",
          [amount for _, _, amount in named(game.hits())][:1], [b])
    # without the keystone: one wolf, whole arrows
    game = Game(WEAPON["telum"], nodes=["call_wolf"])
    game.mob(0, 8, name="prey")
    game.cast("call_wolf")
    game.tick()
    swing(game)
    check("pack leader: without it one wolf answers and the arrow is whole",
          (len(things(game, "weapons.wolf")), [amount for _, _, amount in named(game.hits())][:1]), (1, [b]))


def feeding_frenzy():
    b, a = PLAIN["telum"], numbers("telum")
    # "When an enemy dies next to your pets they feed: they are healed in full, and a
    #  summoned one stays 5 s longer."
    game = Game(WEAPON["telum"], nodes=["call_wolf", "feeding_frenzy"])
    victim = game.mob(0, 8, name="victim", health=1.0)
    game.cast("call_wolf")
    game.tick()
    wolf = things(game, "weapons.wolf")[0]
    wolf.pos = (victim.pos[0] + 2.0, victim.pos[1], victim.pos[2])
    wolf.health = 5.0
    swing(game)
    check("feeding frenzy: a kill next to the wolf heals it in full and it stays 5 s longer",
          (wolf.health, game.score("weapons.t.life", wolf)), (wolf.max_health, a["WOLF_TICKS"] + N["FEED_EXTEND"]))
    game = Game(WEAPON["telum"], nodes=["call_wolf"])
    victim = game.mob(0, 8, name="victim", health=1.0)
    game.cast("call_wolf")
    game.tick()
    wolf = things(game, "weapons.wolf")[0]
    wolf.pos = (victim.pos[0] + 2.0, victim.pos[1], victim.pos[2])
    wolf.health = 5.0
    swing(game)
    check("feeding frenzy: without the node a kill feeds nobody",
          (wolf.health, game.score("weapons.t.life", wolf)), (5.0, a["WOLF_TICKS"]))


def pounce():
    b, a = PLAIN["telum"], numbers("telum")
    # "Your pets jump down on the enemies from above: +10% damage for each block of height,
    #  up to 100%."
    game, prey, wolf = wolf_game(["pounce"])
    swing(game)
    wolf.pos = (prey.pos[0], prey.pos[1] + 2.0, prey.pos[2] - 1.0)
    start = len(game.hits())
    bites = bites_of(game, prey, start, a["WOLF_EVERY"] + 2)
    plain = b * 500 // 1000
    check("pounce: a bite from 2 blocks above deals +20%",
          bites[:1], [plain * (1000 + 2 * N["POUNCE_BLOCK"]) // 1000])
    game, prey, wolf = wolf_game(["pounce"])
    swing(game)
    wolf.pos = (prey.pos[0], prey.pos[1], prey.pos[2] - 1.5)
    start = len(game.hits())
    bites = bites_of(game, prey, start, a["WOLF_EVERY"] + 2)
    check("pounce: on the level ground nothing changes", bites[:1], [plain])
    game, prey, wolf = wolf_game([])
    swing(game)
    wolf.pos = (prey.pos[0], prey.pos[1] + 2.0, prey.pos[2] - 1.0)
    start = len(game.hits())
    bites = bites_of(game, prey, start, a["WOLF_EVERY"] + 2)
    check("pounce: without the node height weighs nothing", bites[:1], [plain])


CASES = [kinship, tracker, wild_call, never_target, thick_fur, pack_leader, feeding_frenzy, pounce]
