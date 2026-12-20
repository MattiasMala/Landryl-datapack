"""The nodes of the Saboteur style of the Telum tree, played on the model world
(tools/check_nodes.py). What each should do comes from its text in
definitions/tree_telum.bolt; the numbers the texts do not give are read from the
constants of src/data/weapons/module/nodes/telum_saboteur.bolt and of
src/data/weapons/function/ability/telum.mcfunction. The blast the cases set off is a
Blast Mine: the funnel the nodes hang on is the same for every explosion of the style."""
import re
from pathlib import Path

from check_abilities import PLAIN, WEAPON, named, numbers, play, things
from game.player import Game
from game.report import check, near
from game.world import Context, Entity, snbt

MODULE = Path(__file__).resolve().parents[2] / "src/data/weapons/module/nodes/telum_saboteur.bolt"
N = {name: float(value) if "." in value else int(value)
     for name, value in re.findall(r"^([A-Z][A-Z0-9_]*) = (-?\d+(?:\.\d+)?)\s*(?:#.*)?$", MODULE.read_text(encoding="utf-8"), re.M)}


def mine_game(nodes, where=(0.5, 64.0, 8.5)):
    """A game with Blast Mine and more nodes, the mine laid and moved to a known spot."""
    game = play("telum", "blast_mine", nodes)
    game.cast("blast_mine")
    game.tick(count=45)  # the throw, the flight (MINE_FLIGHT at most) and the laying
    mine = things(game, "weapons.blast_mine")[0]
    mine.pos = where
    return game, mine


def blow(game):
    """The mine armed, then the owner sneaks: every armed mine goes off this tick."""
    game.tick(count=numbers("telum")["MINE_ARM"] + 2)
    game.player.sneaking = True
    game.tick()
    game.player.sneaking = False


def amounts(game, name, start=0):
    return [amount for _, who, amount in named(game.hits())[start:] if who == name]


def scorched_earth():
    b, a = PLAIN["telum"], numbers("telum")
    # "Your explosions leave the ground burning for 4 s."
    game, mine = mine_game(["scorched_earth"])
    game.mob(0, 8, name="prey")
    blow(game)
    scorch = things(game, "weapons.scorch")
    check("scorched earth: the blast leaves burning ground, for the text's 4 s",
          (len(scorch), game.score("weapons.t.life", scorch[0])), (1, 4 * 20))
    near("scorched earth: the ground is at the blast's centre", scorch[0].pos, mine.pos, 0.6)
    start = len(game.hits())
    game.tick(count=2 * N["SCORCH_EVERY"] + 2)
    burns = amounts(game, "prey", start)
    check("scorched earth: an enemy on it burns every SCORCH_EVERY ticks for SCORCH_FACTOR",
          burns[:2], [b * N["SCORCH_FACTOR"] // 1000] * 2)
    game.tick(count=4 * 20 + 5)
    check("scorched earth: after 4 s the ground is gone", things(game, "weapons.scorch"), [])
    # without the node the same blast leaves nothing
    game, mine = mine_game([])
    game.mob(0, 8, name="prey")
    blow(game)
    check("scorched earth: without the node no ground burns", things(game, "weapons.scorch"), [])


def blast_wave():
    b, a = PLAIN["telum"], numbers("telum")
    # "Your explosions throw the enemies away from their centre. Thrown into a wall, they
    # take 60% damage more."
    game, mine = mine_game(["blast_wave"])
    free = game.mob(0, 10, name="free")       # 1.5 blocks beyond the mine, nothing behind it
    walled = game.mob(2, 8, name="walled")    # thrown towards -x, into the wall
    for spot in ((-3, 64, 8), (-3, 65, 8)):
        game.world.solid.add(spot)
    blow(game)
    mine_hit = b * a["MINE_FACTOR"] // 1000
    thrown = Game.motion(free)
    check("blast wave: an enemy is thrown away from the centre (here +z), and up",
          (thrown is not None and thrown[2] > 0 and thrown[1] > 0, abs(thrown[0]) < 1e-6), (True, True))
    into = Game.motion(walled)
    check("blast wave: the walled one is thrown towards its wall (-x)", into is not None and into[0] < 0, True)
    check("blast wave: in the open the blast's own hit and nothing more", amounts(game, "free"), [mine_hit])
    check("blast wave: thrown into a wall, 60% of the blast's damage more",
          amounts(game, "walled"), [mine_hit, b * (a["MINE_FACTOR"] * N["WAVE_MORE"] // 1000) // 1000])
    # without the node: nobody is thrown, no extra hit
    game, mine = mine_game([])
    free = game.mob(0, 10, name="free")
    walled = game.mob(2, 8, name="walled")
    for spot in ((-3, 64, 8), (-3, 65, 8)):
        game.world.solid.add(spot)
    blow(game)
    check("blast wave: without the node no throw and no extra hit",
          (Game.motion(free), Game.motion(walled), amounts(game, "walled")), (None, None, [mine_hit]))


def demolitionist():
    b, a = PLAIN["telum"], numbers("telum")
    # "Your explosions are 40% larger and hurt you too, for a quarter of their damage."
    game, mine = mine_game(["demolitionist"], where=(0.5, 64.0, 5.5))
    edge = game.mob(0, 10.3, name="edge")  # 5.3 blocks from the mine: only a 40% larger blast reaches it
    out = game.mob(0, 11.6, name="out")    # 6.1 blocks: beyond even the larger blast
    hp_before = game.score("weapons.hp")   # the player stands 5 blocks from the mine: inside the larger blast
    blow(game)
    mine_hit = b * a["MINE_FACTOR"] // 1000
    check("demolitionist: the blast is 40% larger (4 -> 5.6 blocks)", (amounts(game, "edge"), amounts(game, "out")), ([mine_hit], []))
    check("demolitionist: standing in it, the owner loses a quarter of the blast's damage",
          hp_before - game.score("weapons.hp"), mine_hit // N["DEMO_SHARE"])
    check("demolitionist: what it added to the reach is given back", game.score("weapons.range_more") or 0, 0)
    # without the node: the written 4 blocks, and the owner is never hurt
    game, mine = mine_game([], where=(0.5, 64.0, 3.5))
    edge = game.mob(0, 8.3, name="edge")   # 5.3 blocks from the mine
    hp_before = game.score("weapons.hp")   # the player stands 3 blocks from the mine: inside the blast
    blow(game)
    check("demolitionist: without the node the blast keeps its 4 blocks and spares its owner",
          (amounts(game, "edge"), hp_before - game.score("weapons.hp")), ([], 0))


def chain_reaction():
    b, a = PLAIN["telum"], numbers("telum")
    # "An explosion of yours sets off your other fuses and mines within its blast, and any TNT."
    game, mine = mine_game(["chain_reaction"])
    prey = game.mob(0, 9.5, name="prey")   # within every blast of the chain
    game.cast("blast_mine")
    game.tick(count=45)
    other = [m for m in things(game, "weapons.blast_mine") if m is not mine][0]
    other.pos = (0.5, 64.0, 11.5)          # 3 blocks from the first: within its blast
    game.world.set_score(other, "weapons.t.age", 0)  # too young to be armed: only the chain can set it off
    # a fuse (an Explosive Arrow bomb) 2 blocks from the first mine
    game.world.run("weapons:ability/telum/explosive_arrow/stick", Context(game.player, (0.5, 64.0, 10.5), (0.0, 0.0)))
    bomb = things(game, "weapons.bomb")[0]
    # a TNT block and a primed TNT near the first mine
    game.world.blocks[(0, 64, 9)] = "minecraft:tnt"
    primed = Entity("tnt", (0.5, 64.0, 7.5))
    primed.nbt.put("fuse", snbt("80s"))
    game.world.entities.append(primed)
    game.tick(count=numbers("telum")["MINE_ARM"] + 2)
    game.world.set_score(other, "weapons.t.age", 1)  # still unarmed when the owner sneaks
    game.player.sneaking = True
    game.tick()
    game.player.sneaking = False
    mine_hit = b * a["MINE_FACTOR"] // 1000
    check("chain reaction: the blast sets off the other, unarmed mine at once",
          (amounts(game, "prey")[:2], things(game, "weapons.blast_mine")), ([mine_hit, mine_hit], []))
    game.tick(count=2)
    check("chain reaction: the fuse of the bomb is set off too, a tick later",
          (amounts(game, "prey")[2:], things(game, "weapons.bomb")), ([b * a["BOMB_FACTOR"] // 1000], []))
    check("chain reaction: the TNT block is lit", game.world.blocks[(0, 64, 9)], "minecraft:air")
    lit = [e for e in game.world.entities if e.type == "minecraft:tnt" and e is not primed]
    check("chain reaction: a primed TNT stands in the block's place, its fuse short",
          [str(e.nbt.get("fuse")) for e in lit], [f"{N['CHAIN_FUSE']}s"])
    check("chain reaction: the primed TNT already there burns down to the short fuse", str(primed.nbt.get("fuse")), f"{N['CHAIN_FUSE']}s")
    # without the node nothing is set off
    game, mine = mine_game([])
    prey = game.mob(0, 9.5, name="prey")
    game.cast("blast_mine")
    game.tick(count=45)
    other = [m for m in things(game, "weapons.blast_mine") if m is not mine][0]
    other.pos = (0.5, 64.0, 11.5)
    game.world.blocks[(0, 64, 9)] = "minecraft:tnt"
    game.tick(count=numbers("telum")["MINE_ARM"] + 2)
    game.world.set_score(other, "weapons.t.age", 1)
    game.player.sneaking = True
    game.tick()
    game.player.sneaking = False
    check("chain reaction: without the node the other mine and the TNT stay",
          (amounts(game, "prey"), len(things(game, "weapons.blast_mine")), game.world.blocks[(0, 64, 9)]),
          ([mine_hit], 1, "minecraft:tnt"))


def salvage():
    a = numbers("telum")
    # "A ballista or a mine of yours that expires or is destroyed leaves its parts for 10 s:
    # pick them up and the next one is free."
    game = play("telum", "salvage", ["ballista", "blast_mine"])
    game.cast("ballista")
    game.tick(count=3)
    ballista = things(game, "weapons.ballista")[0]
    game.world.set_score(ballista, "weapons.t.age", a["BALLISTA_TICKS"] - 2)
    game.tick(count=4)
    parts = things(game, "weapons.salvage")
    check("salvage: an expired ballista leaves its parts, for the text's 10 s",
          (len(parts), game.score("weapons.t.life", parts[0]), things(game, "weapons.ballista")), (1, 10 * 20, []))
    check("salvage: not picked up from afar", game.score("weapons.a.salvage_ready") or 0, 0)
    game.player.pos = parts[0].pos
    game.tick()
    check("salvage: walking over the parts picks them up",
          (game.score("weapons.a.salvage_ready"), things(game, "weapons.salvage")), (1, []))
    game.cast("blast_mine")
    game.tick(count=16)
    check("salvage: the next mine starts with its cooldown over (it costs no mana: the cooldown is all there is)",
          (game.score("weapons.cd.telum.blast_mine"), game.score("weapons.a.salvage_ready")), (0, 0))
    # a mine that blows up is spent: no parts
    game.tick(count=45)
    game.tick(count=a["MINE_ARM"] + 2)
    game.player.sneaking = True
    game.tick()
    game.player.sneaking = False
    check("salvage: a mine that blew up leaves nothing", (things(game, "weapons.blast_mine"), things(game, "weapons.salvage")), ([], []))
    # a mine that expires leaves its parts; only the next one is free
    game.cast("blast_mine")
    game.tick(count=45)
    left = things(game, "weapons.blast_mine")[0]
    game.world.set_score(left, "weapons.t.age", a["MINE_TICKS"] - 2)
    game.tick(count=4)
    parts = things(game, "weapons.salvage")
    check("salvage: an expired mine leaves its parts too", len(parts), 1)
    game.cast("blast_mine")
    game.tick(count=16)
    check("salvage: without picked-up parts the cooldown stays", (game.score("weapons.cd.telum.blast_mine") or 0) > 0, True)
    # without the node nothing drops
    game = play("telum", "ballista")
    game.cast("ballista")
    game.tick(count=3)
    ballista = things(game, "weapons.ballista")[0]
    game.world.set_score(ballista, "weapons.t.age", a["BALLISTA_TICKS"] - 2)
    game.tick(count=4)
    check("salvage: without the node no parts drop", things(game, "weapons.salvage"), [])
    # a ballista torn down when one more than the most at a time is built is destroyed: its parts drop
    for nodes, dropped in ((["salvage"], 1), ([], 0)):
        game = play("telum", "ballista", nodes)
        for _ in range(a["BALLISTA_MOST"] + 1):
            game.world.set_score(game.player, "weapons.cd.telum.ballista", 0)
            game.cast("ballista")
            game.tick(count=20)
        check(f"salvage: {'with' if nodes else 'without'} the node, a ballista destroyed by one more than the {a['BALLISTA_MOST']} at a time {'leaves its parts' if nodes else 'leaves nothing'}",
              (len(things(game, "weapons.ballista")), len(things(game, "weapons.salvage"))), (a["BALLISTA_MOST"], dropped))


CASES = [scorched_earth, blast_wave, demolitionist, chain_reaction, salvage]
