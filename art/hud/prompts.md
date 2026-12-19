# HUD icon sheet prompts

Every sheet in `art/hud/source/` was generated with ChatGPT image generation
(built-in `image_gen` tool) driven through Codex CLI:

```
npx -y @openai/codex@latest exec --skip-git-repo-check -s workspace-write \
    -m gpt-5.6-luna -c model_reasoning_effort=low -C art/hud/source "<prompt>"
```

Model: `gpt-5.6-luna` (Codex agent) calling the built-in ChatGPT `image_gen` tool.
One run per sheet; all eight sheets were accepted on the first try. Twelve icons
whose cell held several small glyphs (a ring of blades, a row of arrows, a group
of figures) were later drawn again as one glyph each, by code: the `@hand_drawn`
functions of `tools/build_hud_icons.py` (Blade Flurry, Fan of Knives, Umbral Blades,
Killing Spree, Shadow Double, Arcane Missiles, Divine Storm, Army of the Dead,
Spearfield, Barrage, Blast Rain, Stampede). One icon was regenerated on review as a single image
(`single_snipe.png`, see the end of this file) because the sheet version of
`telum/snipe` read too much like `telum/piercing_shot`. `tools/build_hud_icons.py`
cuts the sheets into the final icons (cell order in each prompt = row-major cell
order in the manifest there); single images override their sheet cell.

All prompts share this preamble:

> Use your image generation tool to create ONE square image and save it in the
> current directory as `<file>.png`. Content: a 3x3 grid of 9 separate videogame
> ability icons on a PURE BLACK background, with wide empty black gutters between
> cells so each icon is clearly isolated. Style for ALL 9 icons, exactly like
> Destiny 2 ability icons: each icon is ONE bold, flat, solid PURE WHITE geometric
> glyph with sharp angular cuts and a clean silhouette. No circular frames, no
> borders, no background shapes, no text, no letters, no numbers, no gradients,
> no grey, no outlines - only solid white shapes on black. Consistent heavy
> stroke weight across all 9. The 9 icons in row-major order (left to right,
> top to bottom): ...

For the two ultimate sheets the preamble says "SUPER-ability icons", "exactly
like Destiny 2 super icons" and adds "slightly more elaborate and dramatic than
a basic ability icon but still readable when tiny".

## abilities_acies.png

1. a dagger plunging straight down into a small chevron weak-point marker (precision stab). — `puncture`
2. two crossed curved slash arcs with short motion lines (dashing through enemies). — `whirling_blades`
3. a dagger splitting a cracked diamond in half (finishing blow). — `eviscerate`
4. three parallel diagonal stab blades fanned slightly (rapid flurry of stabs). — `blade_flurry`
5. a blade deflecting off an angled parry chevron, with a small rebound arrow (parry and counter). — `riposte`
6. five thin knives radiating in a fan from one point at the bottom (fan of thrown knives). — `fan_of_knives`
7. an angular figure-arrow emerging behind a vertical slit between two shapes (teleport behind enemy). — `shadowstep`
8. two overlapping angular silhouettes, left one solid, right one made of solid broken segments (shadow decoy double). — `shadow_double`
9. a small solid dot circled by four short orbiting blades (orbiting shadow blades). — `umbral_blades`

## abilities_focus.png

1. a round fireball with an angular trailing flame tail (explosive fire projectile). — `fireball`
2. a wide wall made of three upright angular flames standing on a ground bar (wall of fire). — `flame_wall`
3. a cone of flame widening from a point at the lower left, with one dark inner cut (breath of flame). — `incinerate`
4. three small angular bolts converging toward one point, with short motion lines (seeking magic missiles). — `arcane_missiles`
5. two diamonds with a dashed jump arc between them, the left one hollow, the right one solid (teleport blink that leaves an image behind). — `blink`
6. a large orb with four chevrons around it all pointing inward at it (orb that pulls enemies in). — `arcane_orb`
7. a thick vertical pillar of light striking down onto a small ground base, with two short side rays (pillar of holy light). — `smite`
8. a protective dome over a small four-pointed star, with two small rays rising (sanctuary circle). — `sanctuary`
9. a thick horizontal beam firing to the right out of a radiant diamond (channelled beam of light). — `divine_ire`

## abilities_gladius.png

1. a heavy broad sword chopping straight down, with two short impact flares at the tip (overhead mortal strike). — `mortal_strike`
2. a sword at the center of a full circular slash arc with two arrowheads on the arc (spinning 360-degree cut). — `sweeping_edge`
3. a sword blow splitting a shield into two cracked halves (guard breaker). — `sunder`
4. a warhammer flying sideways with three short rays of light behind its head (thrown hammer of judgment). — `judgment`
5. a flat wide ground arc with a cross in the middle and short rays rising from it (consecrated holy ground). — `consecration`
6. a radial burst of four blades around a bright four-pointed star center (nova of light and blades). — `divine_storm`
7. a crescent wind blade flying to the right with two speed lines (flying wind slash). — `wind_slash`
8. a blade fused with a double chevron pointing right (dash strike). — `dash_strike`
9. an upward curved slash with two small chevrons rising above it (rising cut that launches enemies into the air). — `rising_cut`

## abilities_gravis.png

1. a heavy wide arrow slamming down into a ground bar with two cracks (leap and slam). — `leap_slam`
2. an axe blade with one thick drop falling from its edge (strike that drinks blood). — `bloodthirst`
3. three expanding arcs radiating from an open angular jaw shape (intimidating war cry). — `intimidating_cry`
4. a bull head whose horns sweep forward into an arrow (unstoppable charge). — `bull_rush`
5. a tall tower shield held between two angled brace marks (braced block stance). — `brace`
6. a shield with four small arrows pointing into it from the four corners (challenge that draws every enemy). — `challenge`
7. a jagged zigzag crack running forward and splitting a ground bar (fissure in the earth). — `fissure`
8. a carved totem of three stacked angular segments with a slam shockwave arc at its base (ancestral totem). — `ancestral_totem`
9. a lightning bolt striking down onto a ground bar with one small spark jumping to the side (thunderclap that chains). — `thunderclap`

## abilities_hasta.png

1. a barbed harpoon flying right with a taut rope line curving behind it (harpoon and pull). — `harpoon`
2. an open jaw trap with sharp teeth and one angular flame rising inside it (fire trap). — `wildfire_trap`
3. three spear tips rising out of a ground bar (field of planted spears). — `spearfield`
4. a scythe blade in a wide crescent sweep with one small spark above it (reaping sweep that gathers souls). — `reap`
5. a skeletal clawed hand gripping a line that pulls to the left (death grip that drags an enemy to you). — `death_grip`
6. a horned skull flying right with two trailing wisps streaming behind it (seeking skull of souls). — `soul_rend`
7. a trident lunging forward over a small curling wave (riptide lunge). — `riptide`
8. a bold angular spiral with a dot at its center (whirlpool that drags enemies in). — `whirlpool`
9. a spear whose shaft is a lightning bolt, with two small sparks beside the tip (storm lance that chains between enemies). — `storm_lance`

## abilities_telum.png

1. a long arrow punching through two broken vertical bars (shot that pierces every enemy). — `piercing_shot`
2. an angular sniper reticle: four corner brackets around a center diamond (mark on a target). — `sniper_s_mark`
3. three arrows diving down in parallel onto one small point (arrow barrage). — `barrage`
4. an angular howling wolf head in profile (call a wolf). — `call_wolf`
5. a hawk diving steeply with swept-back wings (hawk strike from above). — `hawk_strike`
6. two curved fang-claw marks converging on a small target dot (command every beast to attack). — `kill_command`
7. an arrow whose tip is a four-pointed blast star (explosive arrow). — `explosive_arrow`
8. a mounted crossbow on a tripod stand, seen from the side (ballista turret). — `ballista`
9. a low half-dome mine with short spikes and a small blast crack above it (planted blast mine). — `blast_mine`

## ultimates_1.png

1. an hourglass pierced straight through by a vertical dagger (a death mark that detonates when time runs out). — `acies/death_sentence`
2. three daggers around a triangle of dashed blink trails, each dagger striking a small diamond (teleporting killing spree). — `acies/killing_spree`
3. a large crescent moon sinking into a horizon bar, with short dark rays below (field of night). — `acies/nightfall`
4. a massive meteor with two angular flame trails falling toward an impact burst at the bottom (meteor strike). — `focus/meteor`
5. a diamond core erupting jagged energy bolts in all directions (surge of arcane power). — `focus/arcane_surge`
6. a radiant half sun with a wing-like arc on each side above a small upward chevron (healing battle hymn). — `focus/divine_hymn`
7. a spiral tornado made of three blades (walking storm of blades). — `gladius/bladestorm`
8. an upright sword with two large angular wings spread from its guard (avenging winged wrath). — `gladius/avenging_wrath`
9. a dense starburst of eight thin slashes crossing one point (a hundred cuts in a heartbeat). — `gladius/hundred_cuts`

## ultimates_2.png

1. a roaring horned helmet with three jagged rage marks radiating above it (berserk fury). — `gravis/berserk`
2. a massive tower shield standing in front of a wall of blocks, with a burst flaring behind it (unbreakable wall). — `gravis/unbreakable`
3. the ground splitting into a radial pattern of cracks with an erupting burst in the middle (cataclysmic eruption). — `gravis/cataclysm`
4. a great spear hurled to the right through two pierced rings, its tip nailed into a vertical wall bar (spear that skewers everything in its path). — `hasta/skewer`
5. three horned skulls rising from a ground bar with short wisps rising above them (army of the risen dead). — `hasta/army_of_the_dead`
6. a huge curling tidal wave rolling to the right, with one sharp foam cut inside the crest (tidal wave). — `hasta/tidal_wave`
7. a very long precision arrow flying right through a gap cut in two vertical wall bars, with a small reticle diamond on the arrow (sniper shot through walls). — `telum/snipe`
8. two angular horned beast heads charging to the right with speed lines (spectral stampede). — `telum/stampede`
9. three arrows raining down with a four-pointed blast star where the middle one lands (rain of explosive arrows). — `telum/blast_rain`

## single_snipe.png (overrides ultimates_2 cell 7, `telum/snipe`)

> Use your image generation tool to create ONE square image and save it in the
> current directory as single_snipe.png. Content: ONE single videogame
> SUPER-ability icon centered on a PURE BLACK background. Style, exactly like a
> Destiny 2 super icon: one bold, flat, solid PURE WHITE geometric glyph with
> sharp angular cuts and a clean silhouette, dramatic but readable when tiny. No
> circular frames around the icon, no borders, no text, no letters, no numbers,
> no gradients, no grey, no outlines - only solid white shapes on black. The
> icon: a very long, heavy sniper arrow flying horizontally to the right, passing
> through the middle of a large open scope ring with four short crosshair ticks,
> the arrow's tip erupting in a small four-ray burst just right of the ring (a
> charged sniper shot of extreme power).

## Hand-drawn icons

Twelve icons are now drawn in code (`HAND_DRAWN` in `tools/build_hud_icons.py`)
instead of being cut from the sheets, because their generated cells were made
of several small separate glyphs (three daggers, five knives, three skulls...)
that read as a cluster of icons instead of one at the 12 px skill-tree size.
Each was redrawn as one bold glyph: `acies/blade_flurry`, `acies/fan_of_knives`,
`acies/umbral_blades`, `acies/killing_spree`, `acies/shadow_double`,
`focus/arcane_missiles`, `gladius/divine_storm`, `hasta/army_of_the_dead`,
`hasta/spearfield`, `telum/barrage`, `telum/blast_rain`, `telum/stampede`.
