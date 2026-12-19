"""What the sub effects, the keystones and the passives of the skill trees do (landryl/nodes.py),
played on the model world (tools/game/world.py) without opening the game, as
tools/check_abilities.py does for the abilities: each case sets up a game with the node
bought, plays what the text of the node speaks of, and compares what happened with that text.

    uv run --project <beet monorepo> --with jpype1 python tools/check_nodes.py                  (or check.bat)
    ... tools/check_nodes.py acies_shadow telum_beastmaster      only those styles
    ... tools/check_nodes.py telum_beastmaster wild_call         only the cases of a style whose name has that word

Run it after a build. The cases of a style are in tools/nodes/<category>_<style>.py: a list
`CASES` of functions made of check() calls (tools/game/report.py), each named after the node
it checks. What is expected is worked out from the texts of the nodes
(definitions/tree_<category>.bolt), never copied from a run; the numbers a text does not give
are read from the sources (check_abilities.numbers, or the constants of the style's module).
A node also needs a case that shows nothing changes without it.
"""
import importlib
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from game.report import run  # noqa: E402

STYLES = sorted(file.stem for file in (Path(__file__).resolve().parent / "nodes").glob("*.py") if file.stem != "__init__")

if __name__ == "__main__":
    asked = sys.argv[1:]
    unknown = [word for word in asked if word not in STYLES and not any(word in case.__name__ for style in STYLES for case in importlib.import_module(f"nodes.{style}").CASES)]
    if unknown:
        raise SystemExit(f"neither a style nor part of the name of a case: {', '.join(unknown)} (styles: {', '.join(STYLES)})")
    styles = [word for word in asked if word in STYLES] or STYLES
    words = [word for word in asked if word not in STYLES]
    cases = []
    for style in styles:
        for case in importlib.import_module(f"nodes.{style}").CASES:
            if not words or any(word in case.__name__ for word in words):
                cases.append(case)
    run(*cases)
