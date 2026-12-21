# Combat

## Damage formula

**Decided**, *Implemented* in `weapons:combat/damage`, mirrored in `landryl/combat.py`
(`expected_hit`). For each damage type of the hit:

$$\text{hit} = (\text{base} + \sum \text{raw}) \times (1 + \sum \%) \times \text{crit} \times \text{type multiplier}$$

- **Base:** rolled between the copy's min and max.
- **Raw and %:** the Damage substats of the type (Elemental: of all five base elements together).
  Raw goes before the %, so the % and crit boost it too. Sharpness/Power are in the %, on the
  main attack only.
- **Crit:** chance from Critical Rate (at most 85%); on a crit, x1.5 plus Critical Damage Bonus.
- **Type multiplier:** final, after crit, per piece of that type worn, weapon included (see
  [elements](../elements/README.md#split-per-piece)): Elemental +2%, Light +3%, Darkness +4% per
  piece, only on damage of that type.
- **Element wheel:** at the hit, each base element part gets +2% per piece holding that element
  against an enemy of the element it beats. An enemy's element is the entity tag
  `weapons.element.<earth|thunder|water|fire|air|light|darkness>`; untagged enemies are neutral.
- **A hit of anything but the main attack** (an ability, an ultimate, what they leave in the
  world such as a ballista or a pet, a hit of a node such as Spiked Armour or Collateral) is a
  share of the weapon's damage per second, not of one hit (**Decided** by the designer, and so
  is which hits stay the main attack's, below; the numbers **Proposed**: `weapons:combat/pace`,
  `ability_pace` in `landryl/combat.py`): the hit × the weapon's hits per second / those of a
  Normal weapon. So 100% of an ability is the same for a slow weapon's big hit and a fast
  weapon's small one of the same DPS; a Normal weapon's abilities are as before. The weapon's
  own attack speed counts, not the Attack Speed sub effect, which stays a bonus of the main
  attack. The main attack's own hits stay one hit of the weapon, with Sharpness and Power: its
  moves, its projectiles, the stabs of a Shadow Double (they keep its pace), and what a node
  does at the pace of the attack, after a swing, a stab, a shot or a kill of it (the second
  blow of Daybreak, Choke Point, the crash of Collision or of Rubble after a push of the attack,
  the shards of Rubble, Ragdoll, Vault, the bounce of Refraction, Pin after an arrow of the
  attack). Otherwise a fast weapon's many hits would each set off a larger extra.

  | Attack speed | Super Slow | Very Slow | Slow | Normal | Fast | Very Fast | Super Fast |
  |---|---|---|---|---|---|---|---|
  | 100% of an ability, in hits of the weapon | 0.256 | 0.416 | 0.769 | 1 | 1.25 | 1.666 | 2 |

- **Skill points** are not in the formula (see
  [sub-effects](../sub-effects/README.md#skill-points)).

Shown numbers:

- **Tooltip DPS:** the expected value of one hit of the weapon alone against a neutral target
  x 20 / ticks between attacks.
- **Training dummy DPS:** total damage / (last hit − first hit + interval). The dummy can get an
  element (`weapons:dummy/element`, buttons in `weapons:list`) to test the wheel.
- **Attacking a training dummy:** the game gives a right click aimed at an armor stand to the
  armor stand, never to the item in the hand, so within reach a weapon would not attack it (and
  a dummy with arms took the weapon). A dummy has no arms, takes no item, and has a click box
  around it that counts the right click as an attack. The box covers the dummy: it is removed
  with `weapons:dummy/remove`, not by hand.

## Health

**Decided**, *Implemented* (`weapons:health/*`): health is virtual, on scoreboards (`weapons.hp`,
`weapons.max_hp`), with no ceiling.

- Max health: `(base + armour Health + Health substats) × (1 + 0.5% per Strength point)`; the
  base goes from 100 at level 1 to 1000 at the max level (see
  [progression](../progression/README.md#player-level)).
- Every vanilla hit on a player is blocked by Resistance V; the blocked amount becomes virtual
  damage: 1 vanilla HP = 25 virtual HP, then the armour's reductions and multipliers
  (see [armour](../armour/README.md#damage-taken)).
- The vanilla hearts track the share of health left (they still blink and shake on a hit), but
  their sprites are written fully transparent by the resource pack (**Proposed**: the
  designer's "remove above the hotbar, yes" is read as the health text and the hearts both;
  `HIDE_HEARTS` in `landryl/hud.py` brings them back): the health bar of the HUD is the
  health that is seen. The armour, the food, the air and the hearts of a mount stay drawn.
  A vanilla heal of 1 HP (natural regeneration, potions, food) heals 1/20 of the
  max health, more with Healing Efficiency and Light pieces.
- The action bar carries no health text; the training dummy's numbers use it while you look
  at one.
- At 0 the player dies; after the respawn health is full (a fresh start: no heal of a node,
  no Healing Efficiency).
- When the max health changes (an item taken in hand or put away, a level, a node), the
  health keeps its share of it (**Proposed**): what an item put away took, taking it again
  gives back. Absorption (a golden apple) and Health Boost are taken off: the bar of the pack
  is the whole health, and the hearts of the game only show its share.
- Mobs: their virtual health is their vanilla health × 25, so our weapons deal 1/25 of their
  damage in vanilla HP. The training dummy records the virtual numbers.

## Attacks

**Decided**, *Implemented*: every weapon attacks with **right click**; holding it keeps attacking
at the weapon's attack speed. Right click keeps the cooldowns and the hit area under our
control. Left click does nothing (the weapon's attack damage is 0), so the two can't be added
up. The base item is always a carrot on a stick.

**Decided** for the movesets, *Implemented* for every attack: **no VFX**. The weapon itself
shows the attack: an item display plays the move in front of the player, and the weapon in the
hand is not drawn meanwhile (see [the weapon on screen](#the-weapon-on-screen)). **Decided**
later, *Implemented*: the attacks that a count of hits brings are the exception and get
[effects](#effects), like the abilities.

| Category | Attack | The hit | Area (to tune) |
|---|---|---|---|
| Acies | a stab, with one hand and then the other | 2 ticks after the start | the first entity on the view line, 3 blocks |
| Gladius | a sweep, from the right and then from the left | 3 ticks after the start | cone of 90° in front, 3 blocks |
| Gravis | a heavy swing | 4 ticks after the start | cone of 120° in front, 3 blocks |
| Hasta | a thrust, from the hip and then over the shoulder | 3 ticks after the start | every entity on the view line, 4 blocks |
| Telum | an arrow that curves down like a real one; the bow is then drawn again | leaves at the start | 30 blocks |
| Focus | a bolt that flies straight | leaves at the start | 30 blocks |

- **The Gladius stays in the right hand.** The designer: the sword does not change hands
  ([the body of the player](#the-body-of-the-player)). For the display, **Proposed**,
  *Implemented*: after a sweep from the left the sword goes back by the right side, as after
  a sweep from the right. Before, it was left on the left, as if the other hand held it.
  The other weapons whose attacks have a side are as they were.
- Every target in the area takes the whole hit, rolled once for all of them (substats, crit
  and enchantments of that attack; the element wheel per target).
- **Melee areas** are lines from the eyes, checked every half block; a line stops at the first
  solid block. An entity is touched when it is within half a block of a line, so an area is
  a little longer and wider than its numbers. Armor stands count only when they are training
  dummies.
- **The time between two attacks** is the weapon's attack speed, from the start of one attack
  to the start of the next: the damage per second is the one of the tooltip. The ticks before
  the hit are the wind-up of the animation (**Proposed**, to tune: `MOVES` in `landryl/moves.py`).
- **Projectiles of the attacks** keep the particles they had (trail, critical hit, end of the
  flight); nothing was added. **Decided**, *Implemented*: a shot seems to leave the weapon,
  roughly. Its trail starts at the grip of the bow or at the head of the staff and joins the
  path of the projectile 8 blocks on (`LEAVES`, `TRAIL_JOIN`). The projectile itself still
  flies from the eyes along the view line, so what it hits does not depend on where the
  weapon is held. The projectiles of the abilities are drawn ([effects](#effects)).
- The attacks play vanilla sounds.
- **Later:** Hasta's reach could also use the vanilla `entity_interaction_range`.

### The weapon on screen

*Implemented* (`weapons:move/*`). The designer asked for the item display and for the hidden
weapon; how they are built is **Proposed**, and every number is to tune.

- **A move** is one attack: an animation of the weapon, and what happens at given ticks of it
  (the hit, a projectile). No other attack starts while a move still has something to do.
- **The display** is an item display at the player's eyes, turned with the view, holding a
  copy of the weapon. The game moves it smoothly from one pose of the animation to the next.
  It is placed where the player will be 2 ticks later (`LEAD_TICKS`), because a display
  reaches the screen a little late. It stays 4 ticks after the move (`LINGER_TICKS`), so an
  attack that follows goes on from the last pose; then the weapon is back in the hand.
- **The weapon in the hand** is hidden by a flag on the item: while it is set, the item
  definition of the weapon draws nothing in the hands. No texture is swapped, so every
  model works, and the icon in the hotbar stays. Changing weapon ends the move and shows
  the weapon again.
- **One animation for every weapon of a category:** the build measures each model (which way
  it points, where its handle is, how long it is) and holds it at the same point, at the
  length of its category. `previews/holds.png` shows the result for every weapon;
  `tools/preview_holds.py` tries a model before a weapon uses it.

  | Category | Length (blocks) | Held at (share of the length, from the handle end) |
  |---|---|---|
  | Acies | 0.8 | 14% |
  | Gladius | 1.45 | 12% |
  | Gravis | 1.95 | 16% |
  | Hasta | 2.3 | 28% |
  | Telum | 1.35 | the middle of the wood |
  | Focus | 1.5 | 30% |

- **While an ultimate is charged** (Shift held) the weapon is raised on its display, a pose
  for each category: [spells](../spells/README.md#ultimates).
- **Previews:** `previews/moves_<category>.png` has every move frame by frame, as the player
  sees it and from above with its hit area.
- **Where to tune the poses** (`landryl/moves.py`): `_animations()` has the poses of every move,
  `READY` the pose a weapon is left in after an attack, `SHIFT` moves every pose of a category
  as a whole. From the designer's tests in game: the Acies poses are 0.1 blocks lower, the
  Gladius and the Gravis lean about 10° further ahead (the point lower).
- **The bow** (**Decided**: the vanilla inclination) is held where and how the game holds a
  bow in first person, so the display takes the place of the bow in the hand: on the right,
  its flat side to the left, leaning 20° back. `tools/first_person.py` works that pose out for
  any weapon model. The game draws the hand with a field of view of 70 and a display with
  the player's own: at another field of view the two are not in the same place.
- **Limit:** the display follows the view about a tick late, so the weapon trails behind a
  fast turn of the camera.

### The body of the player

**Decided** by the designer, in three steps: a trial on the Gladius sweep, with a player
model of our own that takes after Fresh Animations: Player without being built on it; then,
having seen it in game, the sword does not change hands, and a swing is made with **both
hands on the weapon**; then the same for **every weapon and every move**, and for the Shadow
Double. *Implemented* (`landryl/body.py`) for 74 of the 75 animations of the moves: all but the
flight of a thrown spear. Only the first version of the sweep was seen in game. How it
works, and which hand holds what, is **Proposed**; every number is to tune.

- **What it is for:** the display is made for the eyes of the player who attacks. Seen from
  outside (by another player, or in the F5 view) the weapon moves in front of a body that
  keeps its arms down. With the animation the two hands hold the weapon, and the torso turns
  and leans with it.
- **Who sees it:** a client with the mods Entity Model Features and Entity Texture Features.
  Without them nothing changes. The pack Fresh Animations: Player cannot be used together
  with it: both bring the file of the player model.
- **Which moves:** every attack, every moveset change, every ability and ultimate that
  moves the weapon, and the weapon raised while Shift charges the ultimate. Not while a
  thrown spear flies: the weapon has left the hand, and the arms are the game's.
- **Which hand holds what** (blocks along the weapon from the grip; to tune):

  | Weapon | Right hand | Left hand |
  |---|---|---|
  | Acies | the grip | nothing. In the stab from the left, and the left stabs of Blade Flurry, the left hand holds the grip and the right one nothing |
  | Gladius | the grip | the end of the hilt, 0.15 behind the grip; in Guard Stance anywhere along the flat of the blade |
  | Gravis | the end of the haft, 0.26 behind the grip | anywhere up the haft, from next to the right hand to 0.8 ahead of the grip |
  | Hasta | 0.22 behind the grip | ahead of it, from 0.08 behind the grip to 0.6 ahead: it guides the shaft. Long Thrust, its charge and the throws that play it: both hands by the butt (the right one 0.52 behind the grip). The spear of Trident Throw is thrown and caught with the right hand alone |
  | Telum | the wood of the bow, at the grip | the string: it draws it as far back as the bow on the display is drawn. In the gestures of the abilities that shoot nothing (Sniper's Mark, Call Wolf, Hawk Strike and Kill Command, Ballista) no arrow is drawn: the bow is in the right hand alone and the left arm is the game's |
  | Focus | the grip | under the right hand, 0.12 to 0.40 behind the grip |

  A left hand that has a stretch of the weapon to hold slides along it, to the point nearest
  to its shoulder. No weapon changes hands: the right hand holds it through every move, as
  the game shows it once the display is gone (a dagger is in the left hand only for the
  time of a left stab).
- **Taking hold and letting go:** after an attack the display leaves the weapon by the
  right side, too far out for two arms. A move that starts from there has the second hand
  take hold little by little while the weapon is raised, and one that ends there has it let
  go little by little while the weapon is taken back; its arm then hangs as the game has it.
  In between the second hand holds, also where the weapon is out of its reach.
- **How the body follows:** no pose of the body is drawn by hand. The model works out where
  the display holds the weapon, from the same poses and ticks as the display, and every frame
  1. turns the torso to face the hold of the right hand (of the left one in a left stab), at
     most 50° to either side: two arms without elbows meet only in front of the chest. Where
     that hold is farther than the arm reaches from there, its shoulder goes towards it;
  2. leans the torso towards the weapon, at most 16°, by what the arms lack once they have
     slid 1 pixel out of the shoulders. It turns and leans about its hips, which stay over
     the legs, crouching too;
  3. points each arm that holds at its hold, slides it at most 3 pixels out of the shoulder
     or 2 into it, and makes it up to 30% longer for a hold that is still out of its reach.
     Where even that is not enough the hand is short of its hold;
  4. moves the head with the torso. The head keeps looking where the player looks;
  5. in the spins (the spin of the Gladius and its landing, Sweeping Edge, Bladestorm,
     Hundred Cuts, the spin of the Gravis) turns the whole body with the weapon, all the way
     round.

  A pose of a move changed in `landryl/moves.py` moves the body with it.
- **How the model knows:** the weapon in the hand says it. After the flag that hides it come
  one that turns over each time such a move starts, and the number of the animation. The
  model reads them and starts a clock of its own.
- **The Shadow Double** moves the same way, and so do the shadows of Echo of Night: the
  stab in its stabs, and in what it repeats the animation its owner casts it with (the
  stance of Riposte for as long as the stance stands). During a move an image gets what a
  player gets: a weapon display of its own at its eyes plays the animation, the weapon in
  its hand is hidden meanwhile with a player's flags, and the hands hold the weapon the
  display shows. The animation follows the pitch of the head, so the double is turned to
  what it fights as a player who looks at it is turned: the look goes from its eyes to the
  target's, never from its feet. When the move and its linger are over, the display goes
  and the weapon is back in its hand; when the image goes, its display goes with it.
- **In the first-person view** and in the inventory the model is the game's, untouched.
- **How far the hands are from the weapon** at worst, for a player who stands and looks
  level, from the second tick of an animation to its last pose (pixels of the model: an arm
  is 4 wide and 12 long; `tools/check_body.py` prints them for every animation). The second
  hand is counted while it holds. The animations that are not listed: 0.0 to 0.7.

  | Weapon | The first hand | The second hand |
  |---|---|---|
  | Acies | Puncture 1.2 | — |
  | Gladius | the blow from above (the third stroke, Mortal Strike) 3.3, Rising Cut 3.5 | the thrust (Sunder too) 2.2, the blow from above 1.7, Rising Cut 1.9 |
  | Gravis | Ground Pound 0.9, Overhead Smash 1.8, the cries (Intimidating Cry, Challenge, Berserk, Unbreakable) 1.5 | Ground Pound 2.2, Overhead Smash 3.2, the cries 2.1, Leap Slam 2.1 |
  | Hasta | Long Thrust 1.1, Scythe Arc 1.4 | Long Thrust 3.9, Spearfield 1.4, Riptide 1.2 |
  | Telum | Lob 0.9 | the string: the shot 2.8, the held draw 1.4, Lob 5.4 |
  | Focus | — | 0.5 at most |

  Over the head, and at the far end of a lunge, the weapon is farther than an arm reaches.
  The string of a bow is far out on the right for the left hand, which reaches for it across
  the chest. The sweeps of the Gladius for other ways of standing (each cell: the sweep from
  the right / the sweep from the left):

  | The player | Right hand to the grip | Left hand to the end of the hilt |
  |---|---|---|
  | standing, looking level | 0.0 / 0.0 | 0.0 / 0.0 |
  | looking 30° down, the head turned 20° to the left | 0.0 / 0.0 | 0.0 / 0.1 |
  | looking 35° down | 0.0 / 0.0 | 0.0 / 0.0 |
  | looking 60° down | 0.0 / 0.0 | 0.0 / 1.2 |
  | looking 35° up | 0.0 / 0.5 | 0.0 / 0.0 |
  | walking, the head turned 35° to the right | 0.3 / 0.3 | 0.0 / 0.0 |
  | crouching, looking level | 0.0 / 0.0 | 1.1 / 0.0 |
  | crouching, looking 15° up | 0.0 / 0.0 | 0.0 / 0.0 |
  | standing, looking level, the sweeps of Wide Arc | 0.0 / 0.0 | 0.0 / 0.2 |
- **Preview:** `previews/body_<category>.png` has every animation of a category, a row
  each, every 2 ticks, from the front and from above. The weapon is a line, the two holds
  red dots, the right hand a yellow dot and the left one a green dot, with the distance of
  each to its hold ("free": that hand holds nothing).
- **Where to tune** (`landryl/body.py`): `GRASPS` (for each category, where each hand holds)
  and `OTHER_GRASPS` (the animations that are held another way, or that spin), `NO_BODY`
  (the animations that leave the body alone), `HAND` (where on the arm the hand is), `TWIST`,
  `LEAN`, `SLIDE`, `STRETCH`, `EASY` (the limits above), `BLEND_IN` and `BLEND_OUT` (1 and 3
  ticks to get into a move and to leave it), `TURN_RATE` and `LEAN_RATE` (60° and 20° a
  tick: how fast the torso moves), `LEAD` (ticks the body is ahead of the weapon).
- **Only the game can tell:** whether the body keeps time with the weapon (`LEAD`); how the
  two hands on each weapon look, and how the second hand taking hold and letting go reads;
  whether the mods turn the whole body in a spin and make an arm longer as the animation
  asks (both are parts of the model the first version did not move); whether they animate
  the Shadow Double at all; how the body looks in armour.
- **Limits:** the arms have no elbows: each is straight from the shoulder to its hold. The
  bow is held in the right hand and drawn with the left: the game shows a held item in the
  right hand. A left-handed player holds a weapon as a right-handed one. From more than 20
  blocks the mod animates less often (its own setting), so the body can be late on the
  weapon there.

### Attacks changed by the skill trees

The moveset changes of the skill trees replace or add to these attacks: the list, with what
each one does in game, is in [spells](../spells/README.md#moveset-changes). Rules they share,
all **Proposed**, *Implemented*:

- **Sneaking, sprinting, in mid-air** are read when the attack starts.
- **"Every third", "every fourth":** counted on the attacks in a row. The count starts again
  after 3 s without attacking, and when the weapon changes.
- **Holding to charge** (Reckless Swing, Long Thrust, Full Draw, Charged Bolt): the press
  attacks at once, uncharged. While the button stays held, the next attack is a charged one:
  it starts when the cooldown ends and goes off when the button is released, or at the full
  charge. The damage grows evenly with the charge.
  - With such a node, holding no longer repeats plain attacks: tapping does. Against the
    decided rule that holding keeps attacking at the weapon's speed, so **to confirm**.
  - The release is noticed up to 4 ticks late: the game reports a held right click only
    every 4 ticks.
- **Two nodes that change the same attack** (a player can own both): the one whose style has
  its ultimate in use wins. Otherwise:
  - Gladius, the third sweep: Third Stroke; Flowing Blade's spin only with the Bladedancer
    ultimate in use.
  - Hasta, sneaking: Low Sweep; Trident Throw only with the Tidecaller ultimate in use.
  - Hasta, the attack: Scythe Arc; Three Prongs only with the Tidecaller ultimate in use.
  - Telum, sneaking: Whistling Arrow; Lob only with the Saboteur ultimate in use.
  - Focus: Wand Beam; the bolts of Charged Bolt and Flame Fan only with the Pyromancer
    ultimate in use, those of Halo and Mending Bolt only with the Luminary one.
- **Two counts that fall on the same attack:** the rarer attack is used (Gladius: Crusader
  Strike rather than the third sweep). What only adds to an attack stacks: Harvest on any
  Hasta attack but the throw, Halo on a Flame Fan, Double Nock with Scattershot, Pack Volley
  on any shot that deals damage (of a shot of several arrows, its first one).
- **Other players** are never hurt: a melee area skips them, a projectile stops on them.
  "Allies" are all the other players and the pets, summons and images of every player
  (`docs/spells`).

## Effects

**Decided:** the abilities, and the attacks that a count of hits brings, have VFX in pixel
art, made for this pack. *Implemented* (`weapons:vfx/*`); how they are made,
and which effect goes with what, is **Proposed**. The lists: [abilities](../spells/README.md#what-each-ability-does),
[counted attacks](../spells/README.md#what-the-counted-attacks-show).

- **An effect** is a sprite: a few frames of pixel art, shown in the world on a flat item
  display and animated frame by frame. Low resolution (12-16 pixels for a block), hard edges,
  a few flat tones, no blur and no half transparency. Every sprite is made for this pack:
  none is copied from another pack.
- **40 sprites** (`art/vfx/`, with the rules to draw more): 25 are drawn by code, 13 come
  from pictures made by an image model (ChatGPT) and cleaned up by code, 2 icons are drawn by
  hand. 39 are in use: the wolf is drawn, but Call Wolf is a wolf of the game.
- **Cracks are not always the same** (**Decided** by the designer): they are drawn three
  ways (seven lines, five long ones, nine short and long ones), and each time one is shown
  by chance, turned by a quarter turn or more by chance when it lies on the ground.
- **What flies too fast for the eye shows its way** (**Decided** by the designer for the
  arrow of Snipe and the spear of Skewer; how is **Proposed**): the arrow of Snipe (4 blocks
  a tick) leaves a copy of itself where it is every tick, which stays half a second, so its
  way is a line of golden arrows; the spear of Skewer, a spear of green light 5 blocks long,
  leaves a streak of green light behind it. Both show a ring of light where they leave and
  where they land.
- **Colours:** most sprites are drawn in greys and coloured by a palette when the pack is
  built, so one drawing serves every style: steel, blood, gold, shadow, fire, arcane, wind,
  water, earth, frost, nature, storm.
- **Every effect of an ability or an ultimate is in the colour of its style** (**Decided** by
  the designer: "Leap Slam is a red ability, so it should be red"): the palette of each style
  is in `STYLE_PALETTES` (`landryl/palette.py`). Assassin and Berserker blood; Outlaw, Crusader,
  Marksman and Luminary gold; Shadow and Reaper shadow; Vanguard, Saboteur and Pyromancer
  fire; Bladedancer wind; Juggernaut frost; Earthshaker earth; Lancer and Beastmaster nature;
  Tidecaller water; Arcanist arcane. Which palette each style takes is **Proposed**. Changed
  to follow the rule: Leap Slam (was earth), Fan of Knives (steel), Killing Spree (shadow and
  blood), Bladestorm and Hundred Cuts (steel), Challenge's mark (blood), Thunderclap (storm:
  its lightning is now yellow), Wildfire Trap (fire: its flames are now green), Storm Lance
  (storm), Skewer (steel), the dust of the Ballista when it goes (earth), Stampede (earth).
  The 3D things keep their own textures. Plain attacks and the moveset changes are not
  abilities: their colours are unchanged.
- **How a sprite lies:** flat on the ground or on the plane of a cut (crescents, rings,
  circles, cracks); upright and always turned to the camera (bursts, sparks, orbs, icons);
  upright on the ground (pillars, flames, spikes); across the view (shields); along a line
  (needles, beams, bolts of lightning).
- **What it can do:** grow, drift, spin, follow the player, ride an enemy, fly as a
  projectile, repeat for a time.
- **3D models** (**Decided** by the designer, thing by thing: the hammer of Judgment, the
  pillars and beams that fall from the sky, the shades, the scythe of Reap, the chain of Death
  Grip, the sea and the wave of Tidal Wave, the arrows, the hawk, the spectral beast, the
  arrow with its bomb, the ballista and its bolt, the fire of Flame Wall, the black hole of
  Arcane Orb, the dome of Sanctuary, the spear of Skewer, the spear tips; how each is drawn
  is **Proposed**, not yet seen in game). 24 models in `art/models/`, each on an item display:

  | Model | Used by | Moves |
  |---|---|---|
  | `hammer` | Judgment, the node Beacon | tumbles head over handle as it flies; stands where it landed with Beacon |
  | `sky_beam` | Smite, Divine Storm, Avenging Wrath, Crusader Strike, Divine Hymn, Sanctuary, Blast Rain, the nodes Beacon and Daybreak | a column of light stretched from the ground to the sky |
  | `dome` | Sanctuary | half a sphere of see-through gold over the circle, as wide as it and about half as tall; grows out of the ground; its shell is seen from outside and from inside |
  | `black_hole` | Arcane Orb | its ring of light turns |
  | `shade` | Army of the Dead | glides to its place, lunges to claw |
  | `soul_skull` | Soul Rend | its jaw opens and shuts |
  | `scythe` | Reap | sweeps the half circle in front of the player |
  | `chain` | Death Grip | 15 lengths: it shortens as the enemy comes |
  | `sea`, `wave` | Tidal Wave | the sea rises and sinks; the wave rolls ahead on it |
  | `lightning` | Storm Lance | flickers between three shapes |
  | `arrow` | Piercing Shot, Barrage, Snipe | — |
  | `arrow_bomb` | Explosive Arrow, Blast Rain | its fuse burns in two frames |
  | `hawk` | Hawk Strike | wings folded in the dive, beating while it circles |
  | `beast` | Stampede | four frames of a gallop |
  | `ballista`, `ballista_bolt` | Ballista | turns to its target; loaded, sprung, wound |
  | `fire` | Flame Wall, the crater of Meteor, the fire of a Wildfire Trap, the node Scorched Earth | four frames of a flicker |
  | `spear_tips` | Spearfield | — |
  | `spear` | Skewer | its light flickers in two frames |
  | `totem`, `trap`, `mine`, `meteor` | Ancestral Totem, Wildfire Trap, Blast Mine, Meteor | — |

  - **Colours:** a model drawn in greys takes the palette of the style that uses it, like a
    ramp sprite (the hammer, the beams of light and the dome of Sanctuary gold, the shades
    and the scythe shadow, the wave water, the beasts, the spear and the spear tips nature,
    the fire of each style its own); the hawk, the ballista, the arrow with its bomb, the
    black hole, the totem, the trap, the mine and the meteor have colours of their own.
  - **How they are made:** each is a short Python file of boxes (`tools/things/<name>.py`,
    with `tools/things/kit.py`), which writes the model, its texture and a picture to look
    at it (`art/models/<name>/preview.png`): see [datapack](../datapack/README.md#3d-models).
    The first four (totem, trap, mine, meteor) were made with Blockbench.
  - **The Ancestral Totem** (asked again by the designer, who found the first one ugly; this
    design is **Proposed**, not yet seen in game): three heads carved one on the other, about
    2 blocks tall. From the ground: a bear in dark wood, with its brow, its snout, its teeth
    and its ears; a warrior in light wood, with a painted brow, tusks and a sun on each side;
    a thunderbird, with its beak, its wings spread, two horns and a plume. Gold rings between
    them, eyes of amber, red and teal paint, a stone foot with runes. It is carved the same
    ahead and behind, as who plants it sees its back.
- **What falls from the sky comes from the sky** (**Decided** by the designer: taller, with
  the camera shaking and a sound). A pillar or a bolt of light is the model `sky_beam`,
  stretched from the ground up: 32 blocks tall, 48 for Smite, 40 when Avenging Wrath starts,
  24 over a Sanctuary (to tune); it strikes, widens, flashes and fades in five steps. Where
  it lands it has the [weight of a blow](#the-weight-of-a-blow) of light (`holy`): its sounds
  and the shake of the view. Blast Rain: each blast is told 2 blasts before by a beam of
  fire, down which an arrow with its bomb falls from 24 blocks.
- **The shades of Army of the Dead do not stand in one another** (**Decided** by the
  designer; the pattern is **Proposed**): each takes another enemy while there are enough;
  those on the same enemy have each a place in a ring around it, which turns; they claw one
  after the other, each lunging in from its place.
- **Hits of the plain attacks** (**Decided** by the designer: as the hits of the abilities, in
  grey): every enemy a plain attack hits, melee or shot, shows a grey spark; a critical hit a
  grey cross (palette `grey`). The hits of the abilities keep their own colours.
- **Marks on enemies** (sundered, judged, marked by a sniper, harried by the hawk,
  challenged, gripped, burning) are small icons over the enemy for as long as they last; a
  burning enemy also shows small flames on its body
  ([spells](../spells/README.md), Flame Wall).
- **Dots:** the dust particles of the game are redrawn as crisp squares, in the colours of
  the palettes: lines between two points (a chain of lightning, a pull) and the specks of the
  areas. This changes the dust of the game everywhere, redstone included.
- **Always lit:** an effect is as bright at night as by day.
- **They can be turned off** (**Decided** by the designer: the moves make many display
  entities, so an option in a score, on at first, that at 0 keeps them from appearing, to
  cut the lag; what it covers is **Proposed**). *Implemented*:
  `/scoreboard players set #displays weapons.option 0` turns them off for the whole world,
  `… 1` on again. Off, nothing is made only to be seen as a display entity: no effect of an
  attack, of an ability or of an ultimate (the sprites, what a fast projectile leaves along
  its way, the icons over the enemies, the charge of the ultimate, and the 3D models that
  are only shown: the beams from the sky, the dome of Sanctuary, the scythe of Reap, the
  sea under Tidal Wave, the bombs that fall in Blast Rain, the fire in the crater of
  Meteor) and no [heaved ground](#the-weight-of-a-blow), with its chipped blocks and its
  flying pieces. What stays: the sounds, the particles, the shake of the view; the weapon
  an attack shows in place of the held one; and what an ability leaves in the world to work
  with, in its own look: what flies (knives, arrows, the hammer, the orbs, the hawk, the
  beasts, the wave, the meteor), what stands (totem, trap, mine, ballista, spear tips, the
  fire of Flame Wall, the black hole, the chain of Death Grip) and the areas that last on
  the ground (the circles of Nightfall, Consecration, Spearfield, Whirlpool and Sanctuary).
  Every hit lands as before, on the same tick and for as much. Displays made before the
  option was turned off run to their end. One use of each attack, ability and ultimate
  among four enemies makes about 560 effect displays and 940 of heaved ground with the
  option on (`tools/check_abilities.py` counts them), none with it off.
- **The most at once** (**Decided** by the designer: a score, 300 at first; the oldest go,
  the heaved ground first among those of one age and by chance among them; only the look of
  the damage, since the other effects show where the abilities are).
  *Implemented*: `/scoreboard players set #display_limit weapons.option <n>`. What counts is
  the look of the damage: the [heaved ground](#the-weight-of-a-blow) (the copies of the
  blocks, the cracks drawn on the blocks, the flying pieces) and the cracks an attack or an
  ability draws where it strikes, on the ground or on a wall. The cracks that announce a hit
  to come (Cataclysm, the late slam of Tectonic Shift) are not counted, and nothing else is:
  the circles, the rings, the 3D models and the other effects always stay. At the end of a
  tick that made some, while there are more than the most, the oldest go: by the ticks since
  each was made, the heaved ground first among those of one age, and by chance among those of
  one age. A changed most applies from the next tick that makes some. The
  cracks of a block are a display in front of the block, and that display is also how a
  later blow knows the block has cracks (it makes them last longer instead of drawing new
  ones): when one goes, the block shows without cracks, and the next blow draws them again.
  One Meteor on stone makes about 170 of them (its crater is 10 blocks across).
- **Preview:** `previews/vfx.png` has every effect in use, frame by frame, in its colours.
- **Limits:** an effect that follows the player trails a tick behind a fast move, as the
  weapon on screen does. Nothing was seen in game yet: sizes, heights and timings of the
  effects are to tune by eye (`vfx(...)` in the files of the abilities and of the attacks).
  A model is lit like a block (the beams, the dome, the fire and the black hole are always
  bright); how each one reads at a distance and by night is to see in game.

## The weight of a blow

**Decided** by the designer: the abilities, and above all the ultimates, need more impact
when they are cast and where they land: sounds, the ground that gives way, the camera that
shakes. *Implemented* (`weapons:impact/*`, `landryl/impact.py`). How it is done, which blow gets
what, and every number are **Proposed**, to tune. The ground as it is now (heaved and
chipped, no block changed) is not yet seen in game.

- **A blow** has a kind (slam, blast, cut, thrust, thunder, magic, roar, wave, dark, holy,
  shot) and a power: 1 a blow that lands, 2 a heavy blow, 3 an ultimate. An ability asks for
  it where and when it lands, once for the blow, not once for each enemy.
- **Sounds:** one to four sounds of the game played together, deeper and louder with the
  power. A slam of an ultimate: the heavy smash of the mace, an explosion, the wither
  breaking a block, thunder. The sounds the abilities already had stay.
- **Particles** of the game around the blow: dust, sparks, smoke, an explosion; a flash at
  the highest power.
- **The ground heaves, and no block of the world is changed** (**Decided** by the designer,
  who saw the first version, where the blocks broke for real and came back: the blocks do
  not disappear; the ones at the level of the blow rise, shown as copies of themselves,
  turned and tilted; the ones above that level are chipped, like a block being mined; the
  level is that of the point where the blow lands, not of the player). Under slams,
  explosions and lightning, in a crater around the point that is struck, or in a trench
  along a line (Fissure: 10 blocks; Tidal Wave: 12; Overhead Smash: 4):

  | Blocks across half the crater | Power 1 | Power 2 | Power 3 |
  |---|---|---|---|
  | Slam | 1 | 3 | 5 |
  | Explosion | 1 | 3 | 5 |
  | Lightning | 1 | 2 | 3 |

  - An ability can ask for another size: Cataclysm 8 where it erupts (as far as it hits);
    the meteor 10, twice as far as it hits (**Decided** by the designer: a large radius, up
    to twice its own), with a flat middle of 3 where its crater burns on.
  - **The blocks of the ground rise.** Over each one a copy of it is drawn: an item display
    that holds the block's own item (read from the block with the loot of mining it with
    silk touch), on the top of the block, so that it is lit as the ground is. It comes out
    of its block in 3 ticks, lifted by up to 0.8 block and tilted by 10° to 40°, its far
    side up, as if the blow had pushed the ground down in the middle; it stays 2.5, 4 or 6
    seconds by the power of the blow, then sinks back in 12 ticks, a few blocks at a time.
    A small crater is a heap, highest in its middle; from 3 across half of it, a ring,
    highest past half way. All the blocks of a small crater rise; towards the rim of a large
    one fewer and fewer (3 across half: about 30 of 37; 5: about 60 of 89; 8: about 130 of
    221; the meteor: about 165).
  - **The level.** The ground a blow strikes is the first block under its point that is not
    free space, 3 blocks down at most: a blow higher in the air leaves the ground alone. In
    each column of the crater the top block rises when it is at that level, one or two
    blocks lower (a slope down), or one or two blocks higher (a step up, `HEAVE_UP` in
    `landryl/impact.py`; **Decided** by the designer: steps heave too). A trench follows the
    ground as the line of an ability does (up a step of 2 blocks, down a drop of 3:
    [Blocks and ground](../spells/README.md#casting-an-ability)), each block of it at its own
    level.
  - **Higher than a step, the blocks are chipped.** Where 3 whole blocks or more stand on the
    struck ground (a wall, a trunk), they get cracks, up to 3, each lighter than the one
    under it; under the top of a step of 2 that rises, the block of the step gets them when
    a side of it is free. The cracks are the game's own
    pictures of a block being mined (they follow the resource pack of the player), in 8
    weights (the game's stages 2 to 9): the nearer the blow, the heavier. They are drawn on
    a block a hair larger than the block, by an item display that stands in a free block
    next to it (over it, or at a side), so that they are lit as that side is; a block with
    no free side gets none. They stay as long as the heap. The real cracks of mining cannot
    be asked for: the game shows them only on a block that somebody is breaking.
  - **Pieces fly.** 3, 6 or 10 small pieces of the struck block (by the power) are thrown up
    and out, turning, and are gone where they land half a second later; crumbs of the block
    fall around.
  - **Not the same every time:** a crater, a trench and the pieces have 3 heaps each; a blow
    takes one by chance, a crater also turned by a quarter turn or more.
  - **Which blocks** (`landryl/ground_blocks.txt`, 398 blocks, written by `tools/build_ground.py`
    from the game's own list of blocks): the whole blocks a copy can stand in for. In every
    state the block fills its space, it is drawn by a block model, it holds nothing, it has
    an item of its own, and mining it with silk touch gives it back. So stone, dirt, grass,
    sand, planks, bricks, glass, ice, leaves, wool: what a player built heaves and is
    chipped like the rest, since nothing is changed.
  - **Blocks that are not whole rise too** (**Decided** by the designer): a slab, stairs,
    farmland, a dirt path, a carpet (`HEAVES` in `landryl/impact.py`), each as a copy that
    holds what mining it with silk touch gives: a slab, stairs and a carpet as themselves,
    farmland and a path as the dirt they give. A top slab and stairs at the top are drawn
    upside down, stairs turned the way they face (their corners are drawn straight), a
    double slab as two halves. They are never chipped: the cracks are drawn on a whole
    block, and next to a block that is not whole they would hang in the air. A fence, a
    chest, bedrock: a column with one of these on top is left alone.
  - **Left alone too:** the block a player stands on (nobody's view ends inside a block) and
    the block something an ability left lies on (a mine, a trap, the burning floor of the
    meteor's crater).
  - **A second blow on heaved ground** uses what is there: the copies jolt again from where
    they are, the cracks stay longer and get no lighter.
  - **A block that is mined meanwhile** loses its copy or its cracks at once: nothing is
    drawn for a block that is no longer there.
  - **A world from the version that broke blocks** may still hold blocks that were broken
    and not put back (it was closed within the 6 seconds): they are put back when their
    place is loaded (`weapons:impact/legacy`; to delete some day).
- **The view shakes** for the players near the blow. The server turns their view by a small
  angle every tick, back and forth, less each time, and leaves it exactly where the player
  holds it; the player keeps turning it freely meanwhile.

  | Power | The first turn | Within | Lasts |
  |---|---|---|---|
  | 1 | 0.35° | 5 blocks | 6 ticks |
  | 2 | 1° | 12 blocks | 10 ticks |
  | 3 | 2.2° | 24 blocks | 13 ticks |

  - In the nearest third of the reach the shake is whole, then 60%, then 30%.
  - Blows that repeat fast (the cuts of Bladestorm, each missile) do not shake.
  - **No shader:** the server cannot tell a shader of the pack when and where a blow lands
    (the ways around that are fragile), and the shader mods (Iris) replace the shaders of a
    pack. Turning the view works for everyone, with any mod.
- **The Gravis and the ultimates** (the other abilities: `impact(...)` in the files of the
  abilities). The attacks of the Gravis are blows too (**Decided** by the designer: its
  slams must be felt on the ground): the head of the weapon comes down where the ground
  heaves.

  | Ability | The blow |
  |---|---|
  | The swing of the Gravis | 2 blocks ahead: slam 1, crater 1, no shake; wound up by Reckless Swing: crater 2, 2.5 blocks ahead, then slam 2, crater 2, 3 blocks ahead |
  | Ground Pound | at the point looked at: slam 2, crater 3, shaking less (0.6°) |
  | Overhead Smash | slam 2, a trench of 4 blocks (6 when Tremor widens it), shaking less (0.6°) |
  | Leap Slam | the jump: slam 1, crater 1; the landing: slam 2, crater 3 |
  | Bloodthirst | the hit: cut 2 |
  | Intimidating Cry | roar 2 |
  | Bull Rush | the start: roar 1; the ram: slam 2, crater 1 |
  | Brace | a blocked hit: slam 1, the ground holds; the swing back: cut 2 |
  | Challenge | roar 2, shaking less (0.6°) |
  | Fissure | slam 2, a trench of 10 blocks |
  | Ancestral Totem | each pulse: slam 1, crater 1 around the totem |
  | Thunderclap | thunder 2, crater 2 |
  | Berserk | roar 3 |
  | Unbreakable | the stand: slam 3, crater 2; the burst at the end: roar 3 |
  | Cataclysm | each strike: slam 2, crater 3; the eruption: slam 3, crater 8 |
  | Death Sentence | the mark: dark 1; the fall: dark 3 |
  | Killing Spree | the start: dark 3; each stab: thrust 1 |
  | Nightfall | the fall: dark 3; each ambush: dark 1 |
  | Bladestorm, Hundred Cuts | the start: roar 3; each cut: cut 1 |
  | Avenging Wrath | the rise: holy 3; each volley of bolts: holy 1 |
  | Skewer | the throw: shot 3; each enemy run through: thrust 1; the wall: thrust 2 |
  | Army of the Dead | dark 3 |
  | Tidal Wave | wave 3, a trench of 12 blocks |
  | Snipe | the shot: shot 3; the enemy it hits: thrust 2 |
  | Stampede | the charge: roar 3; each trample: slam 1, crater 1 |
  | Blast Rain | the volley: shot 3; each of its 20 blasts: blast 2, crater 3, shaking little (0.3°) |
  | Meteor | the call: magic 2; the crash: blast 3, crater 10 with a flat middle of 3 |
  | Arcane Surge | magic 3 |
  | Divine Hymn | holy 3 |

- **Where to tune** (`landryl/impact.py`): `SOUNDS` and `PUFFS` (the sounds and the particles
  of each kind and power), `CRATER`, `_lift` and `_share_risen` (how high the ground rises
  and how much of a large crater does), `RISE_TICKS`, `HOLD`, `SINK_TICKS`, `CHIP_HIGH` and
  `CHIP_STEP`, `RUBBLE` (the pieces), `SHAKE`, `SHAKE_REACH`, `SHAKE_KEPT` (how fast a shake
  dies down).
- **Only the game can tell:** how loud the layers are together, how the heaps look on real
  terrain, whether the shake is too much (it moves the aim for a moment).
- **Limits:** a copy of a block is the item of the block: grass and leaves take the green of
  their item, not of the place; a log stands upright whatever way the block lies; a block
  with a state that changes its look (a lit lamp) is drawn as its item. The plants on a
  block that rises stay where they are, half in the copy. Each copy, each set of cracks and
  each piece is an entity for a few seconds: the meteor makes about 180 at once, Blast Rain
  up to about 200 over its 4 seconds; with [the option that turns the display entities
  off](#effects) the ground is not heaved at all, and the sounds, the particles and the
  shake stay. A shake turns the view of the server: on a slow connection it arrives late.

## Critical hits

- **Decided**, *Implemented.* The **Critical Rate** substat is the only crit chance, capped at
  85%. It can roll many times on one piece.
- **Decided**, *Implemented.* The base crit multiplier is **x1.5** plus Critical Damage Bonus.
  With raw boosted by the % and Critical Rate able to repeat, x2 would make crit damage explode.

## Attack speed

*Implemented.* Seven tiers in game ticks between attacks:

| Tier | Ticks | Hits/s |
|---|---|---|
| Super Slow | 39 | 0.51 |
| Very Slow | 24 | 0.83 |
| Slow | 13 | 1.54 |
| Normal | 10 | 2 |
| Fast | 8 | 2.5 |
| Very Fast | 6 | 3.33 |
| Super Fast | 5 | 4 |

The Attack Speed substat moves the weapon up whole tiers. Fast weapons and multi-hit spells are
where raw damage beats critical hits.

## Potion effects

**Decided**, *Implemented: removed.* Weapons no longer have potion effect slots, and Poison, Slow
Enemy and Weaken Enemy are no longer substats. They were going to be skill tree nodes; the
designer then decided to keep potion effects out of the skill trees, so where they go is
**Open** (see [spells](../spells/README.md)).

## Enchantments

**Decided: kept as they are.** Five enchantment slots per weapon. They are the same on every
weapon, so they are a common base that favours no damage type: unlike generic Damage %, they
do not take substat slots away from the element substats.

| Enchantment | Effect |
|---|---|
| Sharpness, Power | +5% per level on the main attack (they replace Main Attack Damage); one bonus: on one weapon the higher level counts |
| Smite, Bane of Arthropods, Impaling | +10% per level against their mobs |
| Fire Aspect | 4 s of fire per level; a fire that burns longer already is not shortened |
| Flame | 5 s of fire, the same |
| Knockback, Punch | a push |

A weapon takes only these: any other enchantment does nothing on it (the weapon carries no
real enchantment of the game), so the enchantment command refuses it and the admin panel does
not offer it. An armour piece takes the protections the pack reads
([armour](../armour/README.md)) and the game's enchantments that act where the piece is worn
(Thorns, Respiration on a helmet, Depth Strider on boots...), not Unbreaking and Mending: the
pieces never break (**Proposed**).

**Decided** by the designer, *Implemented* (`#main` in `weapons:combat/payload`): Sharpness and
Power apply to the main attack only, not to the abilities, as the Main Attack Damage they
replace did. The other enchantments of the weapon act on every hit, the abilities' too.
