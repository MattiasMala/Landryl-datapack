"""How the game reads a command: its parts as the game's own parser splits them, or the game's
error message. A quick check of a command while writing a function, without opening the game.

    uv run --project <beet monorepo> --with jpype1 python tools/parse_command.py "execute as @a at @s run tp @s ~ ~1 ~"
    uv run --project <beet monorepo> --with jpype1 python tools/parse_command.py < commands.txt     (one command a line)

The parser knows the vanilla registries only: an id of the pack's own registries (its damage
types) is unknown to it, as in tools/check_load.py. Functions, predicates, loot tables and item
modifiers a command names are not looked up: the game does that when the command runs.
Macro lines ($...) cannot be read before their arguments are filled in.
"""
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from game.world import SimError, parse  # noqa: E402

lines = sys.argv[1:] or [line.strip() for line in sys.stdin if line.strip() and not line.startswith("#")]
failed = 0
for line in lines:
    try:
        parts = parse(line.removeprefix("/"))
    except SimError as error:
        failed += 1
        print(error)
        continue
    print(line)
    for literal, name, text in parts:
        print(f"  {text}" if literal else f"  {name:<12} {text}")
sys.exit(1 if failed else 0)
