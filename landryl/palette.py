"""Colours of the effect sprites (art/vfx, docs/combat).

A sprite drawn in greys (a "ramp" sprite) has no colour of its own: the build colours it with
a palette, so one drawing serves every style of the skill trees. A palette is four colours,
for the greys 0, 85, 170 and 255; the greys between take the colours between.

    0 shadow (outline, the darkest)   85 edge   170 main   255 core (the hottest, mostly white)

`colourize` is what the build does (landryl/vfx.py) and what the art tools use for their sheets.

Every effect of an ability or an ultimate is in the palette of its style (STYLE_PALETTES), the
colour its node has in the skill tree: a Berserker ability is red, an Earthshaker one yellow.
The charge of an ultimate takes it too (module weapons:abilities), and the checks hold every
ability to it (tools/check_abilities.py palettes).
"""

from PIL import Image

__all__ = ["PALETTES", "STYLE_PALETTES", "TONES", "colourize", "dust_colour", "is_ramp"]

# the greys an artist draws with (any grey works; these give five clear steps)
TONES = {"shadow": 56, "edge": 108, "main": 170, "light": 214, "core": 255}

PALETTES = {
    "steel": ("#3A4250", "#8A94A6", "#D4DBE6", "#FFFFFF"),  # plain weapon cuts
    "blood": ("#4A0E14", "#A81E2A", "#E0485C", "#FFD9D2"),  # Assassin, Berserker
    "gold": ("#6B4A12", "#C89B3C", "#F2D46A", "#FFFBE0"),  # Crusader, Luminary, Outlaw, Marksman
    "shadow": ("#1E1030", "#5A3C9A", "#A070F0", "#EBDDFF"),  # Shadow, Reaper
    "fire": ("#5A1408", "#D03A20", "#F7941D", "#FFF0A0"),  # Pyromancer, Saboteur, Vanguard
    "arcane": ("#2A1A5E", "#6E48D8", "#B48CF8", "#F2E8FF"),  # Arcanist
    "wind": ("#0E4A4A", "#2FA898", "#56D6C2", "#E6FFF9"),  # Bladedancer
    "water": ("#0C2A5A", "#2A6FD0", "#4AA8F0", "#E0F4FF"),  # Tidecaller
    "earth": ("#3A2A12", "#8A6A2C", "#D2B24C", "#FFF3C4"),  # Earthshaker
    "frost": ("#1E3350", "#5C86B8", "#8CB8E8", "#F0F8FF"),  # Juggernaut
    "nature": ("#143A1C", "#3E9A4A", "#7CCB5A", "#EFFFE0"),  # Lancer, Beastmaster
    "storm": ("#1A2A6E", "#5C8CFF", "#BFD8FF", "#FFFFFF"),  # lightning
    "grey": ("#2C2C2C", "#767676", "#C2C2C2", "#FFFFFF"),  # the hits of the plain attacks
}

# the palette of each style of the skill trees (definitions/tree_<category>.bolt)
STYLE_PALETTES = {
    "Assassin": "blood", "Outlaw": "gold", "Shadow": "shadow",  # Acies
    "Vanguard": "fire", "Crusader": "gold", "Bladedancer": "wind",  # Gladius
    "Berserker": "blood", "Juggernaut": "frost", "Earthshaker": "earth",  # Gravis
    "Lancer": "nature", "Reaper": "shadow", "Tidecaller": "water",  # Hasta
    "Marksman": "gold", "Beastmaster": "nature", "Saboteur": "fire",  # Telum
    "Pyromancer": "fire", "Arcanist": "arcane", "Luminary": "gold",  # Focus
}


def _rgb(colour: str) -> tuple[int, int, int]:
    return (int(colour[1:3], 16), int(colour[3:5], 16), int(colour[5:7], 16))


def _ramp(palette: str) -> list[tuple[int, int, int]]:
    """The colour of each grey 0-255."""
    keys = [_rgb(colour) for colour in PALETTES[palette]]
    ramp = []
    for grey in range(256):
        place = grey / 85
        index = min(int(place), 2)
        share = place - index
        ramp.append(tuple(round(a + (b - a) * share) for a, b in zip(keys[index], keys[index + 1])))
    return ramp


def dust_colour(palette: str) -> list[float]:
    """The main colour of a palette as the red, green and blue (0-1) of a dust particle."""
    return [round(value / 255, 3) for value in _rgb(PALETTES[palette][2])]


def is_ramp(image: Image.Image) -> bool:
    """Whether a sprite is drawn in greys only (then a palette colours it)."""
    return all(r == g == b for r, g, b, a in image.convert("RGBA").getdata() if a)


def colourize(image: Image.Image, palette: str) -> Image.Image:
    """A ramp sprite in the colours of a palette; the transparency is kept."""
    ramp = _ramp(palette)
    source = image.convert("RGBA")
    result = Image.new("RGBA", source.size)
    result.putdata([(*ramp[r], a) if a else (0, 0, 0, 0) for r, g, b, a in source.getdata()])
    return result
