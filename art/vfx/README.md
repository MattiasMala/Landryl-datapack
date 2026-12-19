# Effect sprites

The pictures of the abilities and of the special attacks (docs/combat): small pixel-art
sprites, shown in the world on flat item displays and animated frame by frame. The build
copies them into the resource pack and colours them (landryl/vfx.py).

## Style

Pixel art at low resolution, drawn pixel by pixel, flat shading with a few clear tones, hard
edges. About 12-16 pixels for a block of the world, so a pixel stays visible in game.

- No blur, no anti-aliasing, no soft glow, no smooth gradients. Fades are made by getting
  thinner, darker, and by breaking into dashes and dots.
- Transparency is all or nothing: alpha 0 or 255.
- Clear silhouettes that read at a glance on any background (grass, stone, night).

## Files

| Path | Content |
|---|---|
| `art/vfx/sprites/<name>_<frame>.png` | The frames of a sprite, numbered from 0. All frames of a sprite have the same size. What the build reads |
| `art/vfx/particles/<name>.png` | Textures for the particles of the game (white, coloured by the game) |
| `art/vfx/source/` | Pictures made by an image model (ChatGPT), as they came |
| `art/vfx/prompts.md` | For each picture of `source/`: the model and the prompt that made it |
| `landryl/sprites.py`, `tools/build_vfx.py` | Draw the sprites made by code and write them into `sprites/` and `particles/` |
| `landryl/pixel_art.py`, `tools/build_vfx_icons.py` | Turn the pictures of `source/` into sprites |
| `landryl/palette.py` | The palettes and `colourize` |
| `tools/texture_sheet.py` | A sheet of sprites enlarged, to look at them (`--palette` colours them) |

## Ramp sprites and coloured sprites

- **Ramp sprite:** drawn in greys only (R = G = B). It has no colour of its own: the build
  makes one copy for each palette an effect asks for (`landryl/palette.py`: steel, blood, gold,
  shadow, fire, arcane, wind, water, earth, frost, nature, storm). Grey 0 takes the shadow
  colour of the palette, 85 the edge, 170 the main colour, 255 the core (near white). Draw with
  these five greys: **56** shadow/outline, **108** edge, **170** main, **214** light, **255**
  core (the hottest part: use it sparingly, for the centre of a flash or the cutting edge).
- **Coloured sprite:** has its own colours and is used as it is (a wooden totem, a mine).
  At most 12 colours.

## Directions

- **Ground and cut sprites** (slash, spin, ring, circle, sigil, whirlpool, crack): seen from
  above. The caster is at the centre of the picture and looks at the **top** of the picture;
  the caster's right is the right of the picture.
- **Standing sprites** (pillar, flame, spikes, totem, ballista): the bottom edge is the ground.
- **Beam sprites** (thrust, beam, bolt): the bottom edge centre is where the beam starts, the
  top is where it goes.
- **Facing sprites** (burst, spark, orb, puff, heal, icons): always turned to the camera.
- Sprites that look to a side (skull, wolf, hawk, ballista, arrow) look to the **right**.

## Sprites drawn by code (landryl/sprites.py)

All ramp sprites.

| Name | Size | Frames | What it shows |
|---|---|---|---|
| `slash` | 64×64 | 5 | The cut of a blade, from above: a crescent on a circle of radius 30 px around the centre, going from the caster's right to the left through the front (angle 0 = up, positive = right). 0: thin arc from +75° to +35°, a bright head at the leading end. 1: +75° to -20°, thick. 2: the whole arc +75° to -75°, thickest (7 px) in the middle, pointed ends, core along the outer edge. 3: +30° to -75°, thinner, the tail broken into dashes. 4: a few wisps near -75°..-40° |
| `spin` | 64×64 | 5 | A cut all around. 0: arc of 120° starting ahead and going clockwise. 1: 240°. 2: the full ring (radius 29 px, up to 6 px thick) with a bright head. 3: the ring thinner, broken into 6-8 dashes. 4: sparse dots |
| `thrust` | 16×64 | 4 | A piercing needle (beam). 0: a short bright needle near the start. 1: almost the full length, 3-4 px at the base to 1 px at the tip, core line. 2: detached from the start, in the far two thirds, thinner. 3: faint dashes near the top |
| `ring` | 64×64 | 6 | A shock wave on the ground. Radius 8, 14, 20, 25, 29, 31 px; thickness 5, 5, 4, 3, 2, 1 px; a fainter ring at 60% of the radius in frames 1-3; the last two frames broken into dashes, darker and darker |
| `burst` | 32×32 | 5 | An impact. 0: a small four-point star (6 px). 1: an eight-point star, radius 10, white core. 2: the rays leave the centre (short strokes pointing out, radius 13), no core. 3: further (radius 15), thinner, darker. 4: a few dots at radius 15 |
| `spark` | 16×16 | 4 | A twinkle. 0: a cross of 3 px. 1: a four-point star of 7 px, white centre. 2: a thin star of 11 px. 3: four dots at the tips |
| `blades` | 64×64 | 2 | Three blades circling the caster, from above: three short tapered arcs on a circle of radius 27 px, 120° apart, each with a bright edge and a few trailing pixels. The two frames shimmer. A loop, turned in game |
| `knife` | 16×32 | 1 | A throwing knife pointing up: a leaf blade, a cross guard, a dark grip |
| `pillar` | 32×96 | 6 | A pillar of light falling. 0: a bright line 2 px wide, full height. 1: a column 8 px wide. 2: 16 px wide with a core of 6 px, and a flare on the ground (24 px wide, 6 px tall). 3: 12 px, its edges breaking into vertical streaks. 4: three or four thin streaks of different heights. 5: short streaks and dots, rising |
| `beam` | 16×64 | 5 | A beam of energy, the same along its whole length (it is stretched in game). 0: a line 2 px wide. 1: 8 px wide, core of 4 px, the edge slightly rippled. 2: 12 px wide, core of 6 px. 3: 6 px, rippled and broken. 4: a thin dashed line |
| `flame` | 32×48 | 6 | A flame, base at the bottom centre, about 20 px wide; tongues at the top that change every frame, hot core low in the centre, one or two sparks above in some frames. A loop |
| `orb` | 32×32 | 4 | A glowing ball: core of radius 6, body of radius 10, a darker rim of radius 12, and three or four specks around it that turn 90° a frame. A loop |
| `bolt` | 16×64 | 4 | A lightning bolt (beam) from the bottom centre to the top centre: a different zig-zag every frame, 2-3 px thick with a core of 1 px, one or two short branches; the last frame thinner and broken |
| `circle` | 64×64 | 4 | A magic circle on the ground. Whole (frame 3): outer ring radius 30 (2 px), inner ring radius 22 (1 px), twelve rune marks between them, a hexagram inside radius 20 in 1 px lines, a small ring of radius 4 at the centre; crossings in core white. 0: four arcs of the outer ring. 1: both rings. 2: rings and runes |
| `sigil` | 64×64 | 4 | A holy seal on the ground: outer ring radius 30 (2 px) with eight small rays pointing out, inner ring radius 18, a four-pointed star inside (arms 4 px wide, to radius 16) with a white core. Appears in four steps like `circle` |
| `whirlpool` | 64×64 | 4 | A vortex from above: three spiral arms from radius 30 to the centre, 3-4 px thick at the rim and thinner inside, lighter foam dashes along them, a dark eye of radius 3. Each frame turned 30° more. A loop |
| `crack` | 64×64 | 4 | Cracks in the ground from the centre: six or seven jagged lines of 12-30 px with a few branches, 1-2 px wide, in the dark tones with a lighter pixel rim on one side; a small crater ring (radius 6). 0: 40% of their length. 1: whole. 2: whole, with debris pixels. 3: only the main lines, darkest |
| `crack_b`, `crack_c` | 64×64 | 4 | The same cracks drawn two more ways, frame for frame: five long lines; nine short and long ones. `cracks()` of the module `weapons:vfx` shows one of the three by chance, so that two blows do not crack the ground alike |
| `spikes` | 32×32 | 4 | Three pointed shards rising from the bottom edge: the middle one 26 px tall, the side ones 16-18 px leaning out; left faces lighter, right faces darker, a white edge line. 0: the tips (6 px). 1: half height. 2: whole. 3: whole, cracked and crumbling |
| `puff` | 32×32 | 5 | A puff of smoke, no core (lightest grey 214). 0: dense, radius 6. 1: radius 10, four or five lobes. 2: radius 13, holes opening. 3: scattered lobes, radius 15. 4: five or six specks |
| `shield` | 32×32 | 4 | A magic shield from the front: the outline of a heater shield (24 px wide, 28 tall) with a rim of 2 px, a faint diamond pattern inside, a bright diagonal glint. 0: the rim only, thin. 1: whole, glint on the left. 2: whole, glint on the right. 3: the rim broken into six to eight pieces drifting out |
| `cross` | 32×32 | 4 | Two cuts crossing (an X): tapered streaks 28 px long, 3 px in the middle, white core. 0: the first cut only (top right to bottom left). 1: both, bright. 2: both, thinner and darker. 3: sparse dashes |
| `claw` | 32×32 | 4 | Three curved claw marks side by side, top right to bottom left, tapered, the middle one the longest. 0: the first two. 1: all three, bright. 2: thinner, darker. 3: dashes |
| `heal` | 32×32 | 5 | Healing motes: three plus signs (5, 3 and 3 px) and three or four dots, rising 3 px a frame and twinkling; low in frame 0, high, darker and fewer in frame 4 |

Particle textures (16×16, pure white on transparent, centred; the game colours them):

| Name | What it shows |
|---|---|
| `dot_0` … `dot_4` | A blob getting smaller: 6×6 with rounded corners, 5×5, 4×4, 2×2, 1×1 |
| `star_0` … `star_3` | A four-point star getting smaller: 7 px, 5 px, 3 px (a plus), 1 px |

## Sprites made from generated pictures (tools/build_vfx_icons.py)

| Name | Size | Frames | Kind | What it shows |
|---|---|---|---|---|
| `skull` | 32×32 | 1 | ramp | A spectral skull seen from the side, looking right, with a short trail of flame behind |
| `hammer` | 32×32 | 1 | ramp | A war hammer of light, diagonal (head top right, handle bottom left), short rays around the head |
| `wolf` | 48×32 | 2 | ramp | A spectral wolf running to the right. 0: legs stretched out. 1: legs gathered |
| `hawk` | 48×32 | 2 | ramp | A spectral hawk flying to the right. 0: wings up. 1: wings down |
| `totem` | 24×48 | 1 | coloured | A carved wooden totem pole with a stern face and glowing amber eyes, standing on the bottom edge; browns and moss green |
| `ballista` | 48×40 | 1 | coloured | A wooden ballista (a great crossbow on a stand) from the side, aimed right, a bolt loaded |
| `trap` | 32×32 | 2 | coloured | A round metal trap seen from above at an angle, a rune in the middle. 0: the rune dim. 1: the rune glowing orange |
| `mine` | 24×24 | 2 | coloured | A round spiked mine with a small lamp. 0: lamp off. 1: lamp bright red |
| `arrow_bomb` | 32×16 | 2 | coloured | An arrow pointing right with a powder charge tied behind the head and a lit fuse; the spark of the fuse differs between the two frames |
| `mark_sunder` | 16×16 | 1 | ramp | Icon: a cracked shield |
| `mark_sniper` | 16×16 | 1 | ramp | Icon: a crosshair |
| `mark_harried` | 16×16 | 1 | ramp | Icon: a talon |
| `mark_challenged` | 16×16 | 1 | ramp | Icon: an angry exclamation mark in a spiky burst |

Two icons are drawn pixel by pixel in `landryl/pixel_art.py`, as the generated pictures of them
did not read at 16×16; `tools/build_vfx_icons.py` writes them too:

| Name | Size | Frames | Kind | What it shows |
|---|---|---|---|---|
| `mark_judged` | 16×16 | 1 | ramp | Icon: a small hammer under a halo |
| `mark_grip` | 16×16 | 1 | ramp | Icon: a small skull seen from the front |
