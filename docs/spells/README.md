# Spells and skill trees

| Idea | Status |
|---|---|
| Players make their own spells by combining the effects on their gear (e.g. a staff with 3 effects: Health Boost and Instant Health). Liked, but probably too clunky and hard to balance. | Dropped, **Leaning** |
| A skill tree for each weapon category instead. | **Decided**: see [the trees](#skill-trees) |
| Spells tied to the weapon type, not to a class: the class comes from the build. Skill tree points come from that weapon's mastery (see [progression](../progression/README.md#weapon-mastery)). | **Leaning** |
| Potion effects stay out of the skill trees. | **Decided** |
| Poison, Slow Enemy and Weaken Enemy, removed as substats, were decided to become skill tree nodes. They are potion effects, so the line above is read as taking them out of the trees too. | To confirm; where they go is **Open** |
| Stealing, Reflection and Exploding, removed as substats, become skill tree nodes or Apex passives. | **Decided**; the proposed trees have nodes that reflect and nodes that explode, none that steals |
| Spells as a moveset, so the designer does not invent every spell or attack. | **Open** (mentioned); the trees have moveset change nodes, and those are [in the game](#moveset-changes) |

The spell substats boost the abilities: Spell Cost, Cooldown, Range, Duration, Homing and
Efficiency act (what each changes:
[sub-effects](../sub-effects/README.md#how-the-spell-and-health-sub-effects-act)). There is
no Spell Damage substat: abilities use the element damage substats.

*Abilities and ultimates: implemented*, all 54 abilities and all 18 ultimates, with their
effects (see [abilities](#abilities) and [ultimates](#ultimates)); so are their cooldowns,
[the mana](#mana) that 23 of them cost, the super that an ultimate spends, the
[loadout and the keys](#casting-an-ability) that cast them and the [HUD](#the-hud) that
shows them.

## Skill trees

*Implemented:* the screen, the skill points, the six trees with every node, its cost and its
rules; what the [moveset changes](#moveset-changes) and the [abilities](#abilities) do; the
[ultimates](#ultimates); the [passives](#passives) that are a plain bonus to a sub effect;
the [sub effects, the keystones and the other passives](#sub-effects-keystones-and-the-other-passives).
Every node of every tree is in the game: none says "Not in the game yet" any more.

### From the designer

**Decided**, *Implemented* unless noted:

- **One tree for each weapon category**, and each tree splits into **three styles**. The
  styles take after World of Warcraft specialisations.
- **A style has** three abilities, sub effects, moveset changes and one ultimate. The kinds of
  ability take after Path of Exile.
- **Ultimates are the first nodes** a player activates. A player can own several ultimates and
  uses one, chosen by clicking it.
- **Sub effects** are not abilities: they change how abilities and attacks act on what is
  around, as in Borderlands and Path of Exile 2. They are not the substats that the other
  documents call [sub effects](../sub-effects/README.md).
- **No potion effects** in the trees.
- **Moveset changes get no VFX:** an item display shows the weapon doing the attack, and the
  weapon in the hand is hidden meanwhile (see
  [combat](../combat/README.md#the-weapon-on-screen)).
- **Except the moveset changes that act on a count of hits** ("every third", "after three
  stabs in a row", "for each hit blocked"): they get VFX too, so that what the count brings is
  understood by eye (see [what the counted attacks show](#what-the-counted-attacks-show)).
- **Abilities have VFX in pixel art**, made for this pack (see
  [combat](../combat/README.md#effects)).
- **Keys:** the left click, Q, F and Shift cast what the loadout (G) holds: see
  [casting an ability](#casting-an-ability).
- **Sizes and shapes:** ultimates are the largest nodes, the nine abilities a little smaller,
  every other node a little smaller again; each kind has its own shape.
- **Every tree has its own shape**, and reaches down to just above the buttons.
- **100 skill points for each tree**, not shared between trees. Nodes have different costs.
- **A player cannot buy a whole tree:** the points pay for one whole style and three quarters
  of another, or for one whole style and 1.5 quarters of each of the other two.
- **Kinds of node rule:** some nodes need two or more other nodes unlocked; some have levels,
  bought one at a time.
- **The title** of the screen shows the skill points left, next to the name of the tree.
- **The whole tree is on one screen**, taking for granted GUI scale 2. No pages.
- **The Quick Actions key (G)** does not open the skill trees: it is kept for something else.

### Chosen to build them

None of these comes from the designer: all **Proposed**, *Implemented*.

| Choice | Value |
|---|---|
| The styles, and every node: name, text, numbers in the text | see [the six trees](#the-six-trees) and `definitions/tree_<category>.bolt` |
| Two more kinds of node, to carry the levels and the "needs two or more": **passive** (2 or 3 levels) and **keystone** (needs 2 or 3 linked nodes; it changes a rule of the style, at a price) | — |
| Nodes of a style | 1 ultimate, 3 abilities, 2 moveset changes, 4 sub effects, 4 passives, 1 keystone: 15 nodes |
| Costs | ultimate 5; abilities 4, 5 and 6; moveset change 4; sub effect 2 to 4; passive 1 or 2 a level; keystone 5 |
| Cost of a style | 57 skill points; a tree 171. With 100 points: one style and 75% of another, or one style and 38% of each of the other two |
| Where the 100 points come from | 100 mastery levels, 1 point each (see [progression](../progression/README.md#weapon-mastery)) |
| When a node opens | when one of the nodes linked to it is unlocked; a keystone when 2 of them are (3 in the Gravis tree). A node with levels counts as unlocked from its first level |
| The ultimate in use | the last one bought, until the player clicks another one he owns |
| Reset | locks every node of the tree again and gives its points back: free, at any time |
| Shapes | Acies three daggers, Gladius a sword between two chains, Gravis three maces, Hasta a spearhead, Telum a bow and its volley, Focus orbits around the three ultimates |
| Ability kinds shown in the hover text | Path of Exile tags: Strike, Slam, Projectile, Area, Channelling, Movement, Blink, Mark, Guard, Retaliation, Warcry, Totem, Trap, Mine, Minion, Aura, Orb, Chaining, Duration |

**Open:**

- What each node does exactly, and every number in its text.
- Whether some nodes should sit between two styles and need a node of each (the build accepts
  them, as `shared`; no tree has one).
- Whether Reset stays free.
- Which attack wins when two moveset changes change the same one, and whether a charge node
  may replace the plain attacks of a held button (the rules built are in
  [combat](../combat/README.md#attacks-changed-by-the-skill-trees)).

### The screen

Made of Minecraft dialogs (the data-driven screens added in 1.21.6).

- **Open it:** `/trigger weapons.tree`, the `[open]` button of `/function weapons:list`, or the
  Skill Trees button of the pause menu. That button appears once the world has been opened
  again after the first build: `/reload` is not enough for it.
- **List of trees**, then the tree. Its title ends with `Skill points:` and the points left.
- **Nodes:** hover one for its name, style, kind, text, cost and what a click does. A click buys
  the node, or its next level. A click on an ultimate already owned puts it in use.
- **Buttons:** Reset (asks to confirm) and Back to the list, side by side at the bottom. Esc
  goes back one step.

| Kind | Shape | Size |
|---|---|---|
| Ultimate | eight-pointed star, its icon inside (the HUD's); with a dark diamond in it when in use | 30 px |
| Ability | hexagon, its icon inside | 24 px |
| Moveset change | square with cut corners | 18 px |
| Sub effect | diamond | 18 px |
| Passive | circle; shows the level bought | 18 px |
| Keystone | four lobes | 18 px |

| Look | Meaning |
|---|---|
| dark, hollow | locked: not enough linked nodes unlocked |
| light gray, hollow | open, not enough skill points |
| white, with a spark | a click buys it |
| colour of its style | unlocked; darker while a passive has levels left, or an ultimate is not the one in use |
| lit line | it joins two unlocked nodes |

A tree can have up to 22 rows: what fits at GUI scale 2 in a maximised window on a 1080p
monitor, with one row to spare. A taller dialog would scroll, and jump back to the top at
every click on a node.

Each click on a node or a button prints "Triggered [Skill Tree]" in the chat: the click runs
`/trigger`, the only command a player may run from a dialog without a confirmation screen.
`/gamerule send_command_feedback false` hides those lines (and the feedback of every other
command).

How it is built: [datapack](../datapack/README.md#skill-trees).

### The six trees

**Proposed**: styles, ultimates and abilities as written in the definitions. Each style also
has 2 moveset changes, 4 sub effects, 4 passives and 1 keystone, listed in
`definitions/tree_<category>.bolt` and shown in game by the hover texts.

| Tree | Style | Takes after | Ultimate | Abilities |
|---|---|---|---|---|
| Acies | Assassin | Assassination Rogue | Death Sentence (mark) | Puncture (strike), Whirling Blades (movement), Eviscerate (strike) |
| | Outlaw | Outlaw Rogue | Killing Spree (blink) | Blade Flurry (channelling), Riposte (guard), Fan of Knives (projectile) |
| | Shadow | Subtlety Rogue | Nightfall (area) | Shadowstep (blink), Shadow Double (minion), Umbral Blades (area) |
| Gladius | Vanguard | Arms Warrior | Bladestorm (channelling) | Mortal Strike (strike), Sweeping Edge (area), Sunder (strike) |
| | Crusader | Retribution Paladin | Avenging Wrath (aura) | Judgment (projectile, mark), Consecration (area), Divine Storm (nova) |
| | Bladedancer | Havoc Demon Hunter, Windwalker Monk | Hundred Cuts (area) | Wind Slash (projectile), Dash Strike (movement), Rising Cut (area) |
| Gravis | Berserker | Fury Warrior | Berserk (stance) | Leap Slam (slam), Bloodthirst (strike), Intimidating Cry (warcry) |
| | Juggernaut | Protection Warrior | Unbreakable (guard) | Bull Rush (movement), Brace (guard), Challenge (warcry) |
| | Earthshaker | Enhancement Shaman | Cataclysm (slam) | Fissure (slam), Ancestral Totem (totem), Thunderclap (slam, chaining) |
| Hasta | Lancer | Survival Hunter | Skewer (projectile) | Harpoon (projectile, movement), Wildfire Trap (trap), Spearfield (area) |
| | Reaper | Unholy Death Knight | Army of the Dead (minion) | Reap (area), Death Grip (movement), Soul Rend (projectile) |
| | Tidecaller | Elemental Shaman | Tidal Wave (area) | Riptide (movement), Whirlpool (area), Storm Lance (chaining) |
| Telum | Marksman | Marksmanship Hunter | Snipe (channelling) | Piercing Shot (projectile), Sniper's Mark (mark), Barrage (projectile) |
| | Beastmaster | Beast Mastery Hunter | Stampede (minion) | Call Wolf (minion), Hawk Strike (minion), Kill Command (minion) |
| | Saboteur | Path of Exile's Saboteur | Blast Rain (area) | Explosive Arrow (projectile), Ballista (totem), Blast Mine (mine) |
| Focus | Pyromancer | Fire Mage | Meteor (area) | Fireball (projectile), Flame Wall (duration), Incinerate (channelling) |
| | Arcanist | Arcane Mage | Arcane Surge (duration) | Arcane Missiles (channelling), Blink (blink), Arcane Orb (orb) |
| | Luminary | Holy Priest | Divine Hymn (aura) | Smite (area), Sanctuary (area), Divine Ire (channelling) |

The Saboteur takes after a Path of Exile class because World of Warcraft has no explosives
specialisation for bows.

### Moveset changes

*Implemented:* the 36 moveset changes (`weapons:move/<category>/attack`). The texts of the
nodes are **Proposed**; where a text leaves room, the reading below was chosen to build it
and is **Proposed** too. Every number is to tune. The rules they share are in
[combat](../combat/README.md#attacks-changed-by-the-skill-trees).

| Tree | Style | Node | In game |
|---|---|---|---|
| Acies | Assassin | Twin Fangs | every third stab is two stabs, 2 ticks apart, each a whole hit |
| | | Coup de Grace | sneaking: a stab that lands after 5 ticks for 250%, with twice the cooldown; a sure critical hit on an enemy below half health |
| | Outlaw | Finishing Flourish | after three stabs in a row on one enemy, the next attack is a slash: a cone of 90°, 3 blocks |
| | | Slide Cut | sprinting, with an enemy in reach on the view line: the player is moved 1.5 blocks past it, turned to it, and stabs; with no free way for a body to that spot (the way of a teleport, above) the player stays and the stab lands from where they are |
| | Shadow | Vanishing Strike | after three stabs in a row on one enemy, the next attack starts behind it, when it is within 8 blocks and a body could go there in a straight line (the way of a teleport, above); with no free way the player stays and the stab is a plain one from here |
| | | Long Shadow | the stabs and the Finishing Flourish reach 5 blocks; no wave is drawn |
| Gladius | Vanguard | Third Stroke | every third sweep is a thrust: a line 5 blocks long, 150% |
| | | Wide Arc | the sweeps cover 150° |
| | Crusader | Crusader Strike | every fourth sweep is a blow from above for 180%; it heals 4% of the max health when it hits an enemy |
| | | Guard Stance | sneaking with the button held: no attack, the sword is held across, whatever the cooldown. Hits from the front deal 60% less (a fall is not a hit). When the guard goes down, the next sweep deals 30% more for each hit blocked, up to three |
| | Bladedancer | Aerial Combo | attacking in mid-air: the point down until the landing, then a hit 3 blocks all around. The fall itself is not changed |
| | | Flowing Blade | each sweep moves the player 1 block forward, when there is room; every third sweep is a spin that hits 3 blocks all around |
| Gravis | Berserker | Reckless Swing | a charge of up to 2 s, up to 250%; the swing reaches 4 blocks from half the charge, 5 at the full charge |
| | | Backswing | the swing, the Ground Pound and the Overhead Smash are followed 5 or 6 ticks later by a backhand swing for 40% |
| | Juggernaut | Shoulder Check | sprinting: 2 blocks forward, then 90% in the cone of the swing, with a strong push (3 levels of Knockback) |
| | | Planted Feet | sneaking: the swing hits 3 blocks all around, with 1.5 times the cooldown; while sneaking with a Gravis weapon nothing pushes the player |
| | Earthshaker | Ground Pound | the attack hits 3 blocks around the point looked at, 4 blocks away at most (nearer when a block is in the way) |
| | | Overhead Smash | every third attack: 200% in a line 4 blocks long |
| Hasta | Lancer | Long Thrust | a charge of up to 1.5 s, up to 200%; from half a second of charge the thrust reaches 7 blocks |
| | | Low Sweep | sneaking: a cone of 120°, 4 blocks, with a push (1 level of Knockback) |
| | Reaper | Scythe Arc | the attack is a swing: a cone of 150°, 4 blocks |
| | | Harvest | every fourth attack (not a throw) pulls the enemies it hits about 2 blocks towards the player |
| | Tidecaller | Trident Throw | sneaking: the weapon flies 20 blocks at most, hits the first enemy for a whole hit and comes back; no attack until it is back |
| | | Three Prongs | the thrust is 3 blocks wide |
| Telum | Marksman | Full Draw | a charge of up to 1.5 s, up to 200%; at the full draw the arrow drops a third as fast |
| | | Double Nock | every third shot looses a second arrow 2 ticks later |
| | Beastmaster | Pack Volley | every fourth shot (a lobbed one too): where its arrow hits an enemy, the archer's pets (the wolf and the hawk) are on that enemy at once and each deals its own damage (50% of the archer's hit), as with [Kill Command](#abilities). Of a shot of several arrows only the first calls them. Nothing without a pet. The wolf is made angry at the enemy (it is not hit by it any more) |
| | | Whistling Arrow | sneaking: an arrow that deals nothing. Where it stops, on an enemy or on a block, an unseen lure stays for 5 s: the enemies within 6 blocks and the archer's wolf turn on it, and a hawk that circles goes to circle over it, then back to its prey. One lure at a time. Not a shot for the counts of Double Nock and Pack Volley |
| | Saboteur | Lob | sneaking: the arrow leaves 35° above the view, comes down steeply and deals its damage within 2 blocks of where it lands |
| | | Scattershot | the shot is 3 arrows 12° apart, 45% each |
| Focus | Pyromancer | Charged Bolt | a charge of up to 2 s, up to 250%; from half a second of charge the bolt bursts within 2 blocks |
| | | Flame Fan | every third bolt is 3 bolts 12° apart, each a whole hit |
| | Arcanist | Arcane Barrage | each bolt gives a charge, 4 at most (the beam: one every 3 hits). Sneaking with charges: one bolt a tick for each, 60% each, along the view line |
| | | Wand Beam | the attack hits every enemy on the view line, 20 blocks long, every 4 ticks; each hit is the share of the weapon's hit that keeps the damage per second the same. No beam is drawn |
| | Luminary | Halo | every fifth bolt deals 80% within 4 blocks of where it lands |
| | | Mending Bolt | the bolts fly through other players and heal each of them 2% of their max health |

#### What the counted attacks show

**Decided:** the moveset changes that act on a count of hits get VFX. *Implemented*; which
effect each one gets is **Proposed**. The sprites are the ones of the abilities
([combat](../combat/README.md#effects)).

| Node | Seen |
|---|---|
| Twin Fangs | a red needle for each of the two stabs, and a red cross on the enemy at the second |
| Finishing Flourish | after the third stab in a row, a gold spark over the enemy: the next attack is the slash. The slash is a gold crescent as wide as its cone, with a burst on each enemy hit |
| Vanishing Strike | after the third stab in a row, a dark spark over the enemy (the gold one when the player also owns Finishing Flourish). Smoke where the player leaves and where they arrive |
| Third Stroke | a needle of fire along the 5 blocks of the thrust |
| Crusader Strike | a cut of light from above, a pillar of light on each enemy hit, healing motes on the player when the blow heals |
| Flowing Blade | a ring of wind around the player on the spin |
| Guard Stance | a shield that breaks in front of the player at each hit blocked, and a small shield over their head for each hit that counts for the next sweep (3 at most). A gold burst when the sweep uses them |
| Overhead Smash | a cut from above, the ground cracked and thrown up along the line, a burst on each enemy hit |
| Harvest | a dark hook in front of the player (the crescent, drawn the other way), claw marks on the enemies pulled |
| Double Nock | a cross of light at the bow for each of the two arrows |
| Pack Volley | claw marks at the bow when the arrow leaves, then on the enemy when the beasts land |
| Flame Fan | three flames from the staff, one along each bolt |
| Arcane Barrage | a small orb over the player for each charge |
| Halo | a circle of light at the staff when the bolt leaves, a ring of light 4 blocks around where it lands |

The other moveset changes still have nothing to see but the weapon's move and the hit itself
(Long Shadow draws no wave, Wand Beam no beam; the lure of a Whistling Arrow is marked by a
note of the game, and heard). Whether they should get something is **Open**.

### Abilities

*Implemented:* the 54 abilities of the six trees (`weapons:ability/<category>`), each with its
effects. The texts of the nodes are **Proposed**; where a text leaves room, the reading below
was chosen to build it and is **Proposed** too. Every number a text does not give is to tune:
they are the constants at the top of `src/data/weapons/function/ability/<category>.mcfunction`.
23 of them cost [mana](#mana) instead of a cooldown: an ability has one price or the other, never both.

#### Casting an ability

**Decided** (the designer): G opens the choice of the abilities and of the ultimate (the
loadout), for each of the six weapon categories; three abilities of any of the three styles
can be chosen, when unlocked; an ability put into a slot starts with no energy. The first
ability is cast with the left click, the second with Q, the third with F; the ultimate by
holding Shift for more than a second. The loadout of a category has its four slots on top
(empty boxes, the tiles of the skill tree), and under them a column for each style with its
ultimate on top and its abilities: a click on an ability then on a slot puts it there, and a
slot then an ability the same; an ability that is in a slot already only changes slot; two
slots clicked one after the other swap what they hold, each with its energy, empty or not.
What starts anew: every ability of a weapon when a weapon of another category is taken in
hand (their whole cooldowns); the ability put into a slot; the super when the ultimate in use
changes (empty). An ability that costs [mana](#mana) has no cooldown to start and is ready at
once in all of these: the mana is the player's, not the weapon's. An ability bought in the
skill tree goes by itself into the first empty
slot, as an ultimate bought becomes the one in use. In creative the abilities and the
ultimate wait for nothing, neither their cooldown, nor the mana, nor the super: all three
are still shown and spent.

| Key | What it does |
|---|---|
| G | The Quick Actions key of the game, laid out as the list of skill trees: a button for each of the six categories, then Equipped weapon (the weapon in the hand) and Skill tree (the list of trees). The game opens G's dialog by itself without telling the server, so it cannot show what the slots hold; each button opens the loadout of its category, which can be changed with any weapon in the hand. On top the four slots, Left click, Q, F and Shift: each an empty socket or the tile of what it holds with its icon, the key under it and the name of what it holds. Under them a column for each style with its name on top, as in the skill tree: its ultimate, then its abilities, each its tile with its icon and its name under it. Grey: not bought (buy it in the skill tree); dim colour: bought; bright, name underlined: in a slot (the ultimate in use); white: chosen by a first click. Hover a piece for its text and what a click does. Under them, Empty (the slot chosen, or the slot of the ability chosen, holds nothing), Weapons (back to G) and Skill tree. Only the abilities and the ultimates bought in the skill tree can be chosen |
| Left click | Casts the ability of slot 1. The weapon no longer hits or breaks blocks with the left click (it was already a right-click weapon) |
| Q | Casts the ability of slot 2; the weapon is not dropped (it comes back into its slot the next tick) |
| F | Casts the ability of slot 3; the weapon stays in the hand (the second tooltip page is gone) |
| Shift, held 21 ticks | Casts the ultimate in use, once per press, with the attack button not held (the moveset changes that need Shift and the attack button are not disturbed). While it is held with that ultimate ready, [its charge](#ultimates) is shown around the player |

Chosen to build it, **Proposed**: an ability moved from another slot changes place with what
the slot it goes to held, and keeps its energy (only a new one starts with none); a second
click on what was chosen lets it go; the ultimate goes only into the Shift slot, an ability
only into the other three; the first ultimate put in use (none before) keeps the super, only
a change empties it — what it keeps was filled while the player held a weapon of another
category whose ultimate was in use, or it is empty, since the super fills under no other
condition; "another category" is the category of the last weapon held, so a
weapon of the same category, or an item that is not a weapon in between, starts nothing
anew; the first weapon a player ever holds starts nothing anew; an ability bought starts with
no energy like any other put into a slot; a reset of the skill tree empties the slots of its
category. With Q or F from the inventory screen the weapon comes back too, and an ability is
cast only when it came from the selected hotbar slot. The messages of a cast that cannot
happen (not ready, not enough mana, empty slot, super not full) are on the action bar.

For testing, also (**Proposed**):

| Command | Use |
|---|---|
| `/function weapons:ability/list` | The test panel: the abilities of the category of the weapon in the hand, style by style. Hover one for the text of its node; a click casts it, also when the node is not bought. Also the `[test panel]` button of `/function weapons:list` |
| `/function weapons:ability/<category>/<key>` | Casts an ability as a key does: it needs the node, and a weapon of the category in the hand. The key is the name of the node in lower case with `_` between words: `weapons:ability/focus/fireball`, `weapons:ability/telum/sniper_s_mark` |
| `/function weapons:ability/<category>/<key>/test` | The same without the node (what the panel runs) |
| `/trigger weapons.loadout set 1` | The loadout of the held weapon's category, as G then "Equipped weapon" |

Rules shared by the abilities, all **Proposed**:

- **Cooldowns** (the designer asked for them; the values are **Proposed**, to tune): by the
  cost of the node, 4 → 8 s, 5 → 12 s, 6 → 16 s (`COOLDOWN_BY_COST` in `landryl/abilities.py`).
  Only an ability that costs no [mana](#mana) has one: one price or the other, never both
  (**Decided**). Cast with its node while it cools down, an ability says so in red and does
  nothing. The test panel (`/test`) does not wait for it but starts it. An ability that finds
  nothing to act on (Shadowstep, Smite, Death Grip, Sniper's Mark, Hawk Strike, Kill Command
  with no enemy) gives its cooldown or its mana back. The cooldown of the weapon does not
  start with an ability.
- **The way of a teleport** (**Decided** by the designer: nothing is passed through, fences
  included; the shape of the test is **Proposed**): an ability that teleports the player (the
  step behind an enemy of Shadowstep, Killing Spree, Vanishing Strike and Slide Cut; Blink;
  the double's own step and the blinks of its spree) moves them only when a body two blocks
  tall could go in a straight line from where they stand to the landing spot, at any height
  (`weapons:move/way`): half a block at a time straight towards the spot, with room for the
  feet and the head at every step, up one block where stepped ground rises by a block that is
  not a fence, a fence gate, a wall, a pane or bars (`#weapons:barrier`: the way never goes
  onto one, and it only steps up standing on ground), over any drop (a gap is crossed: the
  body is in the air). The body is given a width at the height of its head (0.2 of a block to
  each side, `ROOM` in `weapons:move/way`), so a wall of full blocks built on the diagonal,
  corner to corner, stops it too (**Proposed**: at the feet the way stays a line, so stairs
  and slopes still pass). The landing spot itself needs room too; a landing aimed into open air
  hangs there, and the player falls from it. Entities are never in the way. What each ability
  does when the way is not free is in its row. The dashes of Flowing Blade and Shoulder Check
  walk the same steps, level (a dash climbs a one-block rise, as a sprinting player does:
  **Proposed**); the view line of `look()` is unchanged.
- **Blocks and ground** (**Decided** by the designer: what falls from the sky falls until it
  meets a block or an enemy; a line on the ground climbs a step of 2 blocks at most, goes
  down a drop of 3 at most and stops at a higher one; nothing goes through a wall, a gap lets
  it through; what is cast in the air lies on the ground. How each test is made is
  **Proposed**; the numbers, to tune, are in `landryl/terrain.py`, module `weapons:terrain`):
  - *A space* (predicate `weapons:free`) is a block things go through: air, water, plants,
    rails, plates, buttons, levers, signs, banners, wire (`#weapons:passable`), and a gate, a
    door or a trapdoor that is open (`#weapons:openable` with `open=true`). Anything else
    stops what the abilities send: a whole block, a slab, a fence, a wall, a pane, a closed
    gate. Between two fences the block is a space: a shot, an area or a line goes through
    the gap. Projectiles, the rays of the attacks, the views of `look()` and the ways of the
    teleports use the same test.
  - *What an area reaches* (every hit, pull, mark and burn on the enemies around a point: a
    sweep, a burst, a crater, a drag, the enemy a homing shot or a double picks): an enemy
    within the distance that a straight line from the point reaches. The line leaves from one
    block over the point (the middle of a body standing there; from the point itself when
    that block is not a space), goes half a block at a time to the eyes of the enemy, then
    again to its feet, and stops at the first block that is not a space (`SIGHT_MOST` steps
    at most): an enemy behind a wall is spared, one behind a low wall with its eyes over it
    is not. Heals and the other help for allies around a point go through a thin wall, not a
    thick one (**Decided** by the designer): the same line, which may cross 1.5 blocks of what
    is not a space in a row (`THIN_WALL`, **Decided** too): a wall one block thick, also met
    aslant. Kept apart by their texts: Snipe goes through walls up to 2 blocks thick,
    Clear Line lets the archer's shots through leaves, vines, fences and bars, the bounce of
    Refraction sees through glass, ice and water, the wall Battering Ram shakes hits the
    enemies on both of its sides, the shades of Army of the Dead glide through blocks (each
    picks an enemy it sees).
  - *What lies on the ground* (an area left in the world, a totem, a trap, the cracks of a
    blow, and whatever is cast in the air): on the ground under the point, 6 blocks down at
    most (`SETTLE_DEPTH`), on the top of what is there when it is not a whole block: a slab,
    stairs, a path, farmland, a carpet, a bed, a chest, snow (`SURFACES`, `SNOW_LAYERS`). Cast
    from inside a block that is not whole, it goes onto its top.
  - *A line on the ground* (Fissure, the trench of Earthsplitter, Tidal Wave, the beasts of
    Stampede, the body of Ragdoll) goes on the ground a block at a time: up a step of 1 or 2
    blocks (`CLIMB`), down a drop of 1 to 3 (`DROP`), onto the top of a block that is not
    whole (a slab counts as a step); at a higher step or a deeper drop it stops there.
  - *What falls from the sky* (Meteor, the blasts of Blast Rain) comes down over the ground
    under the point aimed at (32 blocks down at most, `FALL_DEPTH`) from its own height, when
    that place is free, and stops on the first block it meets (a roof, a tree) or on that
    ground. Under a block that reaches that high (the ceiling of a cave, a cliff) it comes from under
    the first block over that ground. Meteor crashes on the first enemy it meets on the way
    down. Each blast of Blast Rain finds the ground of its own point, 8 blocks up or down from
    the middle at most (`RAIN_GROUND`), falls onto what stands over it there, and its arrow
    and its beam of fire fit under what is over where it falls (`RAIN_SKIES`).
- **`[ready everything]`** at the top of the test panel (`/function weapons:ability/ready`):
  every cooldown over, the super and the mana full, to try things.
- **An ability starts on the tick after it is asked for.** Asked for during an attack, it
  waits for the attack to end, half a second at most (`CAST_BUFFER`), then it is dropped.
- **Abilities to hold** (Blade Flurry, Brace, Incinerate, Arcane Missiles, Divine Ire,
  Bladestorm, Snipe, Divine Hymn). The game tells the server when a key is pressed, never
  that it is still down: a held left click is one press, a held Q or F repeats like a typed
  letter, only Shift is known to be held. So (**Proposed**):
  - cast with **the left click**, the ability goes on by itself up to its limit; a second
    left click lets it go before;
  - cast with **Q or F**, the same; when the key is kept down (its repeats arrive every few
    ticks) the ability goes on for as long as it is, and letting the key go lets the
    ability go (5 ticks later, `CHANNEL_RELEASE`); a single short press leaves it going,
    and the next press of the key lets it go;
  - cast with **Shift** (the ultimates Bladestorm, Snipe, Divine Hymn), it goes on while
    Shift is held and is let go with it;
  - from the test panel or a command it goes on by itself up to its limit.
  A press within 4 ticks of the cast is the same press (`CHANNEL_DEBOUNCE`). Bladestorm
  spins for its whole 4 s, whatever the key does. No other ability is cast meanwhile, and
  the attack button no longer keeps an ability up. Before, an ability let itself go after
  0.6 s unless the attack button was held: Arcane Missiles fired 3 missiles instead of 25.
- **A hit of an ability** is the % of the text of a share of the weapon's damage per second:
  a hit of the weapon in the hand × the pace of its attack speed (1 for a Normal weapon, 2 for
  a Super Fast one, 0.256 for a Super Slow one: [combat](../combat/README.md#damage-formula)),
  with the same roll, critical hit, element wheel and enchantments as an attack but Sharpness
  and Power, which are the main attack's.
- **Enemies** are everything but the players, what the abilities leave in the world, and the
  companions of the players; other players are never hurt. Armor stands count only when they
  are training dummies. A companion (tag `weapons.companion`) is never a target of a player
  or of what belongs to a player: it takes no hit and nothing that comes with one, no pick,
  mark, burn, push, drag or lure of the pack lands on it, and a view line, a projectile and
  a melee ray go past it as if it were not there: the enemy behind it is the one taken
  (**Decided** by the designer for the wild animals of Wild Call; **Proposed** for the other
  companions, which the pack already spared in most places). What the pack cannot stop is
  the game's own: a blow of the bare hand or of an item that is not of the pack (on a wild
  ally or a called wolf it deals no damage through their Resistance, but it still knocks
  them back), and the blast of real TNT (Chain Reaction lights the map's own TNT blocks).
- **Allies** are the other players and the pets, summons and copies of any player: the wolf of
  Call Wolf, the doubles of Shadow Double, the images of Blink (tag `weapons.companion`;
  **Decided** by the designer). One of them heals a share of its own max health. The hawk and
  the things left on the ground (totem, ballista...) have no health and are not allies; the
  invisible decoys (the lure of Whistling Arrow, the shadow of Nightfall) are not either. The
  player who casts is not one: Divine Storm, Smite, Sanctuary and Divine Ire do not heal their
  caster (`SELF_IS_ALLY` in `landryl/abilities.py` changes it). **To confirm.**
- **"N blocks wide"** is read as a diameter, "within N blocks" as a radius.
- **"Your next hit", "your next swings":** used up by the next attack that hits an enemy, not
  by one that misses.
- **What an ability leaves in the world** (the wolf, a totem, a trap, a mine, a wall, an
  image of the player…) goes when its time is over, when its owner leaves the game, and when
  they change the item in their hand. So do the abilities being held and the effects around
  the player.
- **Enemies made to turn on something** (Challenge, the images of Shadow Double and Blink,
  the wolf sent on a prey, the lure of a Whistling Arrow) take a hit of no damage from it:
  the mobs of the game that fight back turn on who hit them. An image is a mannequin with the
  skin and the weapon of the player.
- **Dashes and leaps** push the player through an enchantment of the pack on the weapon (see
  [datapack](../datapack/README.md#abilities)). A dash, a charge and a leap go the distance
  of their text on flat ground, whatever the pitch of the view: on the first tick a small lift
  takes the player off the ground, on the next one the push comes, sized for a player in the
  air (the game slows a player on the ground almost twice as much on the first tick, so the
  pushes before went about 70% of the way: 4.2 blocks for 6, 5.3 for 8). Walls, slopes, keys
  held and Speed change it, as in the game. "Up to N blocks" (Leap Slam) is the point looked
  at, N at most.

#### Mana

**Decided** (the designer): an ability has a cooldown or a mana cost, never both. An
ultimate costs no mana: only its super, which is what the designer calls its cooldown. Which
abilities cost mana was left to choose; the rule chosen (**Proposed**): magic costs mana, a
technique of the weapon does not. An ability costs mana when what it does is conjured
(light, shadow, souls, water, lightning, fire, the arcane, a totem); a blow, a cut, a shot,
a throw, a dash or a guard made with the weapon and the body, a gadget (a trap, a mine, a
ballista), a shout and an order to an animal wait for their cooldown instead. 23 of the 54
abilities cost mana (`MANA_ABILITIES`, `landryl/abilities.py`); every number below is in
that file, never typed twice.

- **The pool** (`weapons.mana`, thousandths of a point; the most of it: `weapons.mana_max`,
  points): the base mana of the player level, 100 at level 1 to 200 at the highest level,
  linear (**Decided**, as the base health), plus the sub effect Max Mana. A player starts
  full; when the most goes down the pool is cut to it (`weapons:player/passives`).
- **Regen** (**Decided** by the designer: the pace takes the numbers of other games as its
  example; the number is **Proposed**, to tune): 12 mana every 5 s plus the sub effect Mana
  Regen (never below nothing in all), × (100% + the Intelligence passive of the armour:
  +0.5% a point, +50% at most), given a little every tick so the mana bar of the HUD rises
  smoothly (`weapons:ability/mana/regen`). The examples looked at: Path of Exile gives back
  1.8% of the pool a second and Path of Exile 2 gives 4%; here 2.4 a second is 2.4% of the
  base pool of 100 and 1.2% of the 200 of the highest level.
- **Mana Steal** ("/3s"): once every 3 s, a hit of the player that hurts an enemy gives that
  much mana, built as Life Steal is (`weapons:ability/mana/steal`).
- **Spell Cost** (%): the cost × (100 + it)%, never less than 30% of what is written: the
  −70% cap (`weapons:ability/mana/cost`).
- **Costs** (**Proposed**, to tune): 20, 30 or 40 mana by the cost of the node (4, 5, 6),
  and no cooldown at all (`MANA_BY_COST`; `ability_cooldown` returns 0 and the cooldown
  score is never set). The regen of 12 per 5 s is the pace at which one spell cast again
  and again comes back about as often as the technique of the same node cost does (20 mana
  in 8.3 s against a cooldown of 8 s, 30 in 12.5 s against 12, 40 in 16.7 s against 16):
  under "a cooldown or mana, never both" a point of regen is worth one cooldown. A
  fighter's three techniques come back side by side, a caster's three spells share one
  regen: in a long fight a caster who puts nothing into mana casts about a third of what a
  fighter does, and has the pool instead (100 to 200 mana: 42 to 83 s of regen) to spend
  at once, on the spell and at the moment they choose. Mana Regen, Mana Steal, the
  Intelligence passive, the Flow passives and Leyline are how a caster closes the gap:
  against this regen each weighs about twice what it would against 25 per 5 s.
- **The guard** (`RECAST`, 20 ticks, **Proposed**, to tune): a held Q or F repeats like a
  typed letter (an event every tick or two after a wait of about half a second), and with no
  cooldown a key held a moment too long would cast until the mana is gone. So an ability
  that costs mana does nothing, silently (no message, no sound, nothing spent), when it is
  asked for again within `RECAST` ticks of its own last start; then it can be cast again,
  also by a key still held: one cast a second. It has its own score
  (`weapons.rc.<category>.<key>`), which is not a cooldown: nothing shows it, the sub effect
  Spell Cooldown does not touch it, and an ability that found nothing to act on and gave its
  mana back still waits for it. It holds in creative too (a held key repeats there the
  same); the test panel has no guard: it casts at every click.
- **Casting:** an ability that costs mana is cast only with that much mana, as one with a
  cooldown is cast only with it over; else the action bar says "Not enough mana" in red, the
  way the other says it is not ready (with Blood Pact: "Not enough health"). The mana is
  spent when the ability starts, and an ability that found nothing to act on gives it back
  (not the guard). An ability to hold pays when it starts. The test panel needs no mana; in
  creative nothing waits for it, and what there is is still spent and shown, as the cooldown
  and the super are.
- **What the player reads:** the hover text of an ability in the skill tree, in the loadout
  and in the test panel says its one price: "Mana: 30" for one that costs mana, "Cooldown:
  12 s" for one that waits, never both.
- **The HUD** reads `weapons.mana`, `weapons.mana_max` and `weapons.mana_short.<1-3>`: 1
  while the ability in that slot, for the weapon in the hand, costs more than the player can
  pay, after everything that changes its cost; 0 when it can be paid, costs none, or the
  slot is empty.

The 23 that cost mana, beside the ones that wait for a cooldown:

| Tree | Costs mana (no cooldown) | Has a cooldown (no mana) |
|---|---|---|
| Acies | Shadowstep (20 mana), Shadow Double (30 mana), Umbral Blades (40 mana) | Puncture (8 s), Whirling Blades (12 s), Eviscerate (16 s), Blade Flurry (8 s), Riposte (12 s), Fan of Knives (16 s) |
| Gladius | Judgment (20 mana), Consecration (30 mana), Divine Storm (40 mana), Wind Slash (20 mana) | Mortal Strike (8 s), Sweeping Edge (12 s), Sunder (16 s), Dash Strike (12 s), Rising Cut (16 s) |
| Gravis | Ancestral Totem (30 mana), Thunderclap (40 mana) | Leap Slam (8 s), Bloodthirst (12 s), Intimidating Cry (16 s), Bull Rush (8 s), Brace (12 s), Challenge (16 s), Fissure (8 s) |
| Hasta | Reap (20 mana), Death Grip (30 mana), Soul Rend (40 mana), Whirlpool (30 mana), Storm Lance (40 mana) | Harpoon (8 s), Wildfire Trap (12 s), Spearfield (16 s), Riptide (8 s) |
| Telum | — | Piercing Shot (8 s), Sniper's Mark (12 s), Barrage (16 s), Call Wolf (8 s), Hawk Strike (12 s), Kill Command (16 s), Explosive Arrow (8 s), Ballista (12 s), Blast Mine (16 s) |
| Focus | Fireball (20 mana), Flame Wall (30 mana), Incinerate (40 mana), Arcane Missiles (20 mana), Blink (30 mana), Arcane Orb (40 mana), Smite (20 mana), Sanctuary (30 mana), Divine Ire (40 mana) | — |

To confirm:

- Which abilities cost mana (the rule "magic costs mana" and the list above), and the
  numbers: 20/30/40 with no cooldown, the regen of 12 per 5 s, the guard of a second.
- `weapons.mana_short` with Blood Pact: the slot is marked when the health cannot pay,
  though no mana is asked for.
- What only the game can tell: whether 12 per 5 s starves a caster who spends the pool
  early in a long fight, whether one cast a second is the right pace for a held key, and
  whether the regen bar rises smoothly enough on the HUD.

#### What each ability does

"Seen" is the effect made for it ([combat](../combat/README.md#effects)); every ability also
plays sounds of the game. Where an ability lands it also has a weight: more sounds, ground
that breaks, the view that shakes ([combat](../combat/README.md#the-weight-of-a-blow)).

| Tree | Style | Ability | In game | Seen |
|---|---|---|---|---|
| Acies | Assassin | Puncture | a stab at the first enemy on the view line, 3 blocks: 180%, always a critical hit | a red needle, a burst on the enemy |
| | | Whirling Blades | a dash of 6 blocks (on flat ground) where the player looks, level; each enemy that comes within 2 blocks of the player on the way takes 120%, once | a ring of red blades around the player, a cross on each enemy cut |
| | | Eviscerate | a stab, 3 blocks: 150% on an enemy at full health, growing evenly with the health it has lost, up to 450% | a large red cross and a burst on the enemy |
| | Outlaw | Blade Flurry | to hold, 3 s at most: stabs of 100%, the wait between two going from 6 ticks down to 3. Let go: one hit on the enemy in front, 50% for each stab made | gold needles; at the end a burst and a cross |
| | | Riposte | for 1.5 s the next hit from the front deals nothing, and who dealt it, when within 4 blocks, takes 250% as a critical hit | a gold shield in front of the player; it breaks, with a burst, when it parries |
| | | Fan of Knives | 5 knives 12° apart that fly 20 blocks: each deals 80% to the first enemy it meets | the knives |
| | Shadow | Shadowstep | behind the enemy looked at within 10 blocks, turned to it, when a body could go in a straight line from the player to the spot behind it (the way of a teleport, above); with no free way the step is refused: the sound of a refusal, and the mana is given back (not the guard). The next attack that hits within 5 s deals 150% | smoke where the player leaves and arrives; a dark cross on the enemy of that attack |
| | | Shadow Double | an image of the player for 6 s, an ally that fights (**Decided** by the designer: it acts like an ally, and casts what the player casts; how is **Proposed**). The enemies within 8 blocks turn on it. It walks to the nearest enemy within 8 blocks and stabs it by itself at the rhythm of the weapon; it also repeats each stab of the player; every stab of it is 40% of a hit of its owner. With nobody to fight it follows its owner (within 3 blocks; put back at their side when left more than 16 behind). When its owner casts an ability or an ultimate of the Acies tree, it casts it too from where it stands, every time: turned to the enemy nearest to it as a player who looks at it would be (the look goes from its eyes to the enemy's), or, with none, the way its owner looks, its hits then finding nothing, for 40% ([what each of the twelve becomes](nodes/acies_shadow.md#shadow-double)). One at a time | smoke when it comes and goes; a dark needle for each stab; what it repeats shows exactly what the player's own cast shows — the same sprites, sizes and ticks, at the same height of the body — only in the shadow palette |
| | | Umbral Blades | for 6 s (longer with Spell Duration), twice a second, the enemies within 2 blocks of the player take 30% | three blades of shadow circling the player, a spark on each enemy cut |
| Gladius | Vanguard | Mortal Strike | 220% to every enemy in the sweep of the weapon (150° wide with Wide Arc) | a cut of fire from above, a burst on each enemy |
| | | Sweeping Edge | 150% to every enemy within 4 blocks, pushed away (2 levels of Knockback) | a ring of fire around the player, a cross on each enemy |
| | | Sunder | 200% to the first enemy on the view line, 3 blocks; for 6 s it takes 25% more damage from every source (more with Spell Efficiency): the hits of the pack, and any other loss of its health (the fire, a fall, a mob, another mod) | a crack and a burst at the hit; a cracked shield over the enemy for the 6 s |
| | Crusader | Judgment | a hammer of light flies 15 blocks: 150% to the first enemy, judged for 8 s. The hits on it of who threw the hammer heal them 3% of the damage dealt | the hammer (a 3D model) tumbling as it flies, a burst where it hits, an icon over the judged enemy, healing motes on the player |
| | | Consecration | the ground within 4 blocks of where the player stands, for 8 s: the enemies on it take 40% each second, and its owner takes 15% less damage while on it | a seal of light on the ground, gold dots, a spark on each enemy it hurts |
| | | Divine Storm | 200% within 5 blocks; the allies within 5 blocks heal 10% of their max health | a ring and a seal of light, a beam of light from the sky on each enemy (a 3D model, with the sound and the shake of a blow of light), motes on the allies healed |
| | Bladedancer | Wind Slash | a blade of wind flies 12 blocks: 130% to every enemy it passes through | the crescent, flying |
| | | Dash Strike | a dash of 7 blocks, then a sweep for 160%. For 3 s a circle at the feet says the second dash is to be had: it does not wait for the cooldown | wind behind the dash, the circle at the feet, a crescent and a cross at the sweep |
| | | Rising Cut | 170% to every enemy in the sweep, thrown up. While they are in the air, 2 s at most, the hits they take are critical hits | a crescent upwards, a pillar of wind under each enemy |
| Gravis | Berserker | Leap Slam | a leap to the point looked at, up to 8 blocks (the nearest leap of 2 to 8 blocks; 8 when nothing is looked at); where they land, 150% within 3 blocks | a ring where the player leaves; a crack, a ring and bursts where they land |
| | | Bloodthirst | 200% to every enemy in the swing; heals 15% of the damage dealt, 30% while the player is below half health | a red crescent, claw marks on the enemies, red motes on the player |
| | | Intimidating Cry | the enemies within 8 blocks are thrown back; the next 2 swings that hit deal double damage | a red ring 8 blocks around; a seal at the feet while swings are left; a burst at each of them |
| | Juggernaut | Bull Rush | a charge of 8 blocks: the enemies in the way take 130%, once, and are carried in front of the player to its end | a shield of frost ahead of the player, a burst on each enemy caught |
| | | Brace | to hold, 3 s at most: the hits from the front deal nothing and are added up. Let go: a swing for 100% plus the damage blocked, as it is, to each enemy in it | a shield of frost in front, a burst at each hit blocked; a crescent at the swing |
| | | Challenge | every enemy within 10 blocks turns on the player; for 6 s the player takes 5% less damage for each of them still alive (counted each second), 40% at most | a ring 10 blocks around, an icon over each enemy challenged |
| | Earthshaker | Fissure | 140% along a line 10 blocks long on the ground in front (up a step of 2 blocks, down a drop of 3, stopped by a higher one; cast in the air, it opens on the ground under the player); the enemies hit are thrown up | cracks along the line, spikes of rock |
| | | Ancestral Totem | a totem 1.5 blocks in front for 12 s: every 2 s, 80% within 4 blocks. No limit to how many stand | the totem (a 3D model); at each slam a ring, a crack and bursts; dust when it goes |
| | | Thunderclap | 180% within 6 blocks; from each enemy hit the lightning jumps once, to the nearest enemy within 4 blocks that it has not touched yet, for the same 180% | a bolt on each enemy, sparks, a line of dots for each jump |
| Hasta | Lancer | Harpoon | a hooked spear flies 15 blocks: 100% to the first enemy, and the player is thrown to it. Sneaking: the enemy is thrown to the player | the spear, a line of dots between the two |
| | | Wildfire Trap | a trap is thrown. On the ground, after half a second, it goes off when an enemy comes within 1.5 blocks: 180% within 4 blocks, and for 5 s the enemies there are set on fire (the fire of the game). Gone after 30 s when nobody walks on it | the trap (a 3D model) on the ground; a burst and a ring of fire, then flames on the ground |
| | | Spearfield | a field 4 blocks wide, 2.5 blocks in front, for 8 s: an enemy in it takes 50% for each block it walks | the green circle on the ground and spear tips in its greens (3D models), a spike at each hit |
| | Reaper | Reap | 160% to every enemy in half a circle in front, 5 blocks wide. Each enemy hit gives a soul, 5 at most (the text gives no limit) | a scythe of darkness (a 3D model) that sweeps the half circle in front of the player, a dark crescent; a small orb over the player for each soul |
| | | Death Grip | the enemy looked at within 15 blocks takes 100% and is thrown to the player; their next hit on it, within 10 s, is a critical hit | a dark chain (a 3D model) from the chest of the player to the chest of the enemy, shorter as the enemy comes, claw marks, a skull over the enemy until that hit |
| | | Soul Rend | a skull flies at the enemy looked at (24 blocks at most) and turns to follow it: 100% plus 60% for each soul, all spent. A third of the damage dealt heals the player | the skull (a 3D model, its jaw moving) flies to the chest of the enemy, a burst, dark motes on the player |
| | Tidecaller | Riptide | the player is thrown 10 blocks where they look, 20 in water or under the rain (in the open). The enemies within 2 blocks of the way take 120%, once | a whirl of water in front of the player, a cross on each enemy, a ring where it ends |
| | | Whirlpool | where the player looks, 16 blocks away at most, 5 blocks wide, for 6 s: the enemies in it are dragged to its centre and take 50% each second | the whirlpool turning on the ground without a jerk (one picture that turns, and a smaller one in its eye that turns twice as fast), a spark on each enemy |
| | | Storm Lance | a bolt of lightning: 150% to the first enemy. Then up to 4 jumps, each to the nearest enemy within 5 blocks of the last that it has not touched, each for 80% of the hit before it | the bolt (a jagged 3D model that flickers), a burst, lines of dots and sparks for the jumps |
| Telum | Marksman | Piercing Shot | an arrow that flies straight through every enemy in its path: 150% each | a golden arrow (a 3D model), flying |
| | | Sniper's Mark | the enemy looked at within 40 blocks is marked for 10 s: an arrow of the archer that hits it also hits up to 3 enemies behind it (the nearest within 5 blocks of a point 4 blocks further on) for 60% of its damage | the bow held out at arm's length, pointing at the enemy, a short hold; a circle closing on the enemy, a crosshair over it; lines of dots and sparks to the enemies behind |
| | | Barrage | 5 arrows, one every 2 ticks, all at the point looked at when it starts: 70% each | golden arrows (3D models), a burst where each lands |
| | Beastmaster | Call Wolf | a tamed wolf of the game for 30 s: it cannot be hurt and its own bite deals nothing. It attacks what the arrows of the archer hit (made angry at it: it is never hit to send it); while its prey is within 2.5 blocks it deals 50% of the archer's hit, once a second. One at a time | the bow raised high, then brought down: a call; smoke when the wolf comes and goes, claw marks at each bite |
| | | Hawk Strike | a hawk dives from over the archer on the enemy looked at within 30 blocks: 180%. Then it circles over it for 8 s (longer with Spell Duration), and the arrows of the archer deal 20% more to it (more with Spell Efficiency). One at a time | the bow swung up, then forward at the enemy: the hawk is sent; the hawk (a 3D model: wings folded in the dive, beating while it circles), claw marks at the dive, a talon over the enemy |
| | | Kill Command | with an enemy looked at within 40 blocks: every pet of the archer (the wolf, the hawk) is on it at once, each for 250% of its damage. The wolf's is 50% of the archer's hit; the texts give the hawk none, so the same is taken. A companion of a player never stops the look and is never the one pointed: the enemy behind it on the view line is the prey, and with none the ability finds nothing and gives its cooldown back | the same swing up and sharp cut down and forward as Hawk Strike; a green burst on the enemy, claw marks for each pet |
| | Saboteur | Explosive Arrow | an arrow that deals nothing and sticks to the enemy or the block it hits. 1.5 s later: 160% within 3 blocks, plus 30% for each more arrow stuck meanwhile on the same enemy, or within 1.5 blocks on a block | the arrow and its fuse (a 3D model once stuck), sparks; a burst and a ring of fire |
| | | Ballista | a ballista 2 blocks in front for 15 s: once a second it shoots an arrow with the hit of the archer's weapon at the nearest enemy within 20 blocks. 2 at most: one more takes the place of the oldest, which is destroyed (Salvage) | the bow brought down in front, as when setting something on the ground; the ballista (a 3D model) turns to its target; at each shot its arms spring forward, its bolt (a 3D model) flies, then it is wound and loaded again; dust when it goes |
| | | Blast Mine | a mine is thrown and stays where it lands. When the archer sneaks, each of their mines, armed half a second after it landed, deals 200% within 4 blocks. 4 at most: one more takes the place of the oldest, which is destroyed (Salvage). Gone after 2 minutes | the mine (a 3D model on the ground); a burst and a ring of fire |
| Focus | Pyromancer | Fireball | a ball of fire: where it hits, 140% within 3 blocks | the ball; a burst and a ring of fire |
| | | Flame Wall | a wall 7 blocks wide, 3 blocks in front, for 6 s. An enemy that touches it burns for 3 s, 60% each second (hits of the pack, not the fire of the game), and again when it still touches it after that. A projectile of its owner that flies through it deals 30% more | a row of fires (3D models, every other one turned a quarter and a step ahead in its flicker); a flame over a burning enemy and small flames on its body; flames on a projectile that caught fire |
| | | Incinerate | to hold, 5 s at most: a cone 6 blocks long, 4 hits a second, from 50% up to 100% after 3 s | flames from the staff, a spark on each enemy |
| | Arcanist | Arcane Missiles | to hold, 5 s at most: 5 missiles a second for 35%, each turning to the enemy that was looked at when it left (straight ahead without one) | small orbs |
| | | Blink | the player lands at the end of the way of a teleport (above) towards the point their view stops at, 10 blocks at most: at the last place of the way where the body has room. When that is less than a block away nothing happens and the ability is refunded. An image of them stays for 3 s where they were, and the enemies within 16 blocks turn on it | smoke at both ends |
| | | Arcane Orb | an orb flies 20 blocks in 4 s, through everything but walls: the enemies within 4 blocks are dragged to it and take 40% twice a second | a small black hole (a 3D model: a dark ball in a ring of light that turns), rings around it, a spark on each enemy, a burst at its end |
| | Luminary | Smite | on the enemy looked at within 20 blocks: 160%. The ally nearest to that enemy, within 8 blocks, heals 5% of their max health | a beam of light 48 blocks tall from the sky (a 3D model) on a seal, with the sound and the shake of a blow of light, motes on the ally |
| | | Sanctuary | a circle 5 blocks wide where the player stands, for 8 s: the allies in it heal 3% of their max health each second, and a projectile of the game that no player shot is removed when it comes within 3 blocks of its centre | a circle of light and, over it, a dome of see-through gold as wide as the circle (a 3D model, half a sphere about half as tall as wide: the ground and whoever is inside stay visible from outside, and from inside one sees out through the shell; **Decided** by the designer, how it is drawn **Proposed**), growing out of the ground when it is blessed with a beam from the sky; golden specks drift around it; gold dots; a spark and a golden arrow of light stuck for 3 s (to tune) where a projectile is stopped, pointing the way it flew; motes on the allies |
| | | Divine Ire | to hold, 3 s at most. Let go: a beam 25 blocks long. The enemies in it take 450% times the share of the 3 s it was held, 100% at least; the allies in it heal 30% of their max health times that share | an orb of light growing over the player; the beam, a burst on each enemy, motes on the allies |

Where the texts leave the most room, **to confirm**:

- **Blade Flurry:** a stab of the flurry is a whole stab (100%), and the stabs that "land
  again" are one hit of their sum; the text gives no number.
- **Sunder, "from every source":** every hit of the pack takes its 25% more at once; any
  other loss of the enemy's health (the fire, a fall, a mob, another mod) is seen on the next
  tick and the enemy loses 25% of it more, as damage that nothing softens (the damage type
  `weapons:exposed`).
- **Dash Strike, "within 3 s you can dash once more":** the second dash within 3 s of the
  first one's sweep does not wait for the cooldown; a third does.
- **Brace, "plus the damage you blocked":** the blocked damage is added to the swing as a
  flat amount for each enemy in it.
- **Reap and Soul Rend:** 5 souls at most.
- **Death Grip and Shadowstep, "your next hit":** kept for 10 s and 5 s.
- **Storm Lance, "20% weaker at each jump":** each jump deals 80% of the one before.
- **Shadow Double:** the pack moves the image itself, a quarter of a block a tick through
  free space: it steps up one block and comes down to the ground, but it does not find its
  way around a wall, and it picks nothing but the nearest enemy it sees. It cannot be hurt, so its
  repeated Riposte answers the first enemy that comes within reach while its stance stands.
- **Kill Command, Pack Volley:** the hawk's damage as a pet is the wolf's 50%. The texts of
  the Beastmaster nodes that do not summon say "pets" (pets come later); the ones that summon
  (Call Wolf, Hawk Strike, Wild Call, Pack Leader, Stampede) keep their beast. What Kinship,
  Thick Fur, Pack Leader, Wild Call and the other nodes about the pets do:
  [Beastmaster](nodes/telum_beastmaster.md).
- **Call Wolf** is a real wolf of the game, so it moves and picks its way like one. It could
  be a drawn beast moved by the pack instead, like the hawk.
- **The gestures of the five Telum abilities that shoot nothing** (Sniper's Mark, Call Wolf,
  Hawk Strike, Kill Command, Ballista; the texts say nothing of the weapon): each begins a
  move of the bow, undrawn, in the right hand alone, about as long as a shot
  (**Proposed**, `landryl/moves.py`); Hawk Strike and Kill Command share one. The ability still
  acts on the tick it is cast, and the gesture plays also when it finds nothing and refunds,
  as Death Sentence and Death Grip do. How each reads is to see in game.
- **Wild Call, "fight on your side":** an allied wild animal hunts the enemy the archer's
  arrow hit last before anything else, and with none it picks the nearest hostile mob around
  it by itself and the next when that dies. Hostile is the game's own word: a monster of the
  game's entity registry (the entity type tag weapons:monster), or any mob that is after the
  archer or one of their companions; never a cow, a player, a training dummy or a thing of
  an ability. The wild allies also leap with the other pets on Kill Command and Pack Volley,
  and the commanded target becomes the prey of the pack
  ([Beastmaster](nodes/telum_beastmaster.md), Wild Call).
- **Wildfire Trap** sets the enemies on fire with the fire of the game, Flame Wall with hits
  of the pack: the two "burn" differently.
- **A burning enemy shows it on its body** (**Decided** by the designer: an effect around
  its body, not in the way, that tells it is in flames; the game draws its own flames only on
  what burns with its own fire). How (**Proposed**, every number to tune; `FLICKER_*` in
  `landryl/abilities.py`): while it bears the burning mark (Flame Wall, and the Wildfire of
  the Pyromancer), small flames stand on its body one at a time, a new one every 3 ticks,
  each just outside its box on a side of its own and at a height of its own between its feet
  and its head, flaring and thinning as it rises for 12 ticks (four at once); none is made in
  the last 12 ticks of the burn, so they go out with it. The pack asks the game how far the
  box of the enemy reaches from its middle and how tall it is, so a wolf and a cow get them
  on their own body, larger on a wider one. What only the game can tell: whether four small
  flames read as "on fire" at a distance and over a crowd.
- **Divine Ire:** the damage follows the time held, 450% at the 3 s and never under 100%;
  the heal of the allies, which the text does not size, the same way up to 30% of their max
  health.
- **Sanctuary, "enemy projectiles":** the arrows, fireballs and the like of the game that no
  player shot.
- **Whistling Arrow, "turn to that point":** a lure the enemies fight for 5 s; and its
  clash with Lob (both while sneaking) follows the rule of the other pairs.

### Ultimates

*Implemented:* the 18 ultimates (`weapons:ability/<category>`, after the abilities). The texts
are **Proposed**, and so is every reading below; the numbers a text does not give are to tune
(the constants of the section of each ultimate in the same file).

**Casting**, all **Proposed**: holding Shift (or `/function weapons:ability/<category>/<key>`)
casts an ultimate with its node only when it is the ultimate in use (chosen with G, or the last
one bought, or the one clicked in the tree; a change of the ultimate in use empties the super)
and the super is full (not in creative); it empties the super when it starts. The test panel lists
each style's ultimate in gold after its abilities; its `/test` needs neither and spends
nothing. An ultimate that finds nothing to act on (Death Sentence, Killing Spree, Army of the
Dead) gives the super back.

**The charge.** **Decided** by the designer: while Shift is held an animation shows that the
ultimate is charging, made of display entities for now. *Implemented*
(`weapons:ability/charge/*`), not yet seen in game; what it is made of is **Proposed**, to
tune (`CHARGE_*` in `landryl/abilities.py`).

- **When:** from the first tick of the hold until the ultimate is cast, and only when it
  could be cast: it is the one in use and the super is full. Otherwise holding Shift shows
  nothing, and the message comes at the end of the hold as before.
- **What:** effects that follow the player ([combat](../combat/README.md#effects); not
  shown when the display entities are turned off, and then the weapon and the sounds say it):
  - a circle drawn on the ground under the player, turning and growing to 4.5 blocks across:
    it is whole when the ultimate is cast;
  - an orb that grows over their head;
  - three rings that close in on them along the ground, at ticks 1, 8 and 15 of the hold;
  - sparks that rise around them, more and more often.
- **The weapon** (**Decided** by the designer: the display of the weapon plays an animation
  too; its poses and times are **Proposed**, to tune: `<category>_ultimate` in
  `landryl/moves.py`). *Implemented*, not yet seen in game. From the first tick of the hold the
  weapon leaves the hand for [its display](../combat/README.md#the-weapon-on-screen), as in
  an attack. It is raised in 8 ticks (`GATHER_RAISE`), then it moves every 2 ticks
  (`GATHER_STEP`) until the ultimate is cast, a little higher each time:

  | Category | The weapon while the ultimate is charged |
  |---|---|
  | Acies | the dagger raised before the body, point up, turning about itself |
  | Gladius | the sword raised before the body as in a salute, its point a little ahead, trembling more and more |
  | Gravis | the weapon held up, its head high and ahead, trembling the most |
  | Hasta | the spear raised, its point up and ahead, trembling |
  | Telum | the bow raised a little and drawn slowly to the full draw, then pulled past it, trembling |
  | Focus | the staff raised, its head up and ahead, going round as if stirring the air |

  It asks nothing of the player: it does not delay the ultimate, and an ability can still be
  cast during the hold (its own animation plays, then the weapon is raised again). An attack
  or an ability still at work when the hold starts ends first. The
  [body](../combat/README.md#the-body-of-the-player) the others see holds the weapon as it
  is raised, as in every other move, and lets go of the pose when Shift is let go.
  *Implemented*, not yet seen in game.
- **Heard:** a beacon starting; with each ring the charge of a respawn anchor, higher each
  time.
- **In the colours of the ultimate's style**, as every effect of it ([combat](../combat/README.md#effects)):

  | Palette | Ultimates |
  |---|---|
  | blood | Death Sentence, Berserk |
  | gold | Killing Spree, Avenging Wrath, Snipe, Divine Hymn |
  | shadow | Nightfall, Army of the Dead |
  | fire | Bladestorm, Blast Rain, Meteor |
  | wind | Hundred Cuts |
  | nature | Skewer, Stampede |
  | frost | Unbreakable |
  | earth | Cataclysm |
  | water | Tidal Wave |
  | arcane | Arcane Surge |

- **It ends** when the ultimate is cast: the blow of the ultimate takes over, and its
  animation starts from where the weapon is. Shift let go too soon, or the attack button
  pressed: it goes at once, with the sound of a beacon going out. Let go, the weapon comes
  back down in 3 ticks (`LOWER_TICKS`) and is in the hand again as after an attack; the
  attack takes it from where it is. The weapon changed during the hold: it goes, and the
  hold counts again from the start for the new weapon (before, the count went on across the
  change).

**The super** (**Decided** by the designer: it is the only price of an ultimate, it fills
slowly, and it does not charge when there is nothing to fill; the values and the reading of
"nothing" are **Proposed**, to tune): one per player, kept across weapons and deaths;
`SUPER_FULL` 100000 points. It fills only while the player holds a weapon of the pack whose
category has an ultimate in use (`weapons:ability/super/filling`); with no weapon of the
pack in the hand, or with a weapon whose category has none in use, it keeps what it holds
and does not move. While it fills, it fills by itself (`SUPER_PER_TICK` 21 a tick: full in
about 4 minutes) and with the damage dealt: every hit of the pack that hurts an enemy (a
training dummy too) gives 0.6% of it for each 100% of the weapon's hit (`SUPER_PER_HIT`, by
the factor of the hit, read on what the player holds when the hit lands: a hit of a trap or
a pet left in the world fills nothing while its owner holds something else). In a steady
fight against one enemy with a weapon of normal speed it is full in about a minute.
`[ready everything]` of the test panel still fills it with nothing in use.

| Tree | Ultimate | In game | Seen |
|---|---|---|---|
| Acies | Death Sentence | the enemy looked at within 20 blocks is marked for 8 s; when the mark ends it takes, as one hit, 40% of what its sentencer's hits dealt it meanwhile | a cross and a skull over the enemy; a skull and a burst at the end |
| | Killing Spree | for 3 s, every 6 ticks: behind the nearest enemy within 8 blocks of the player not stabbed this round, and a stab for 100%. An enemy with no free way for a body to the spot behind it (the way of a teleport, above) is not chosen for that blink: another one that can be reached is, and with none reachable the blink finds nothing. When all were stabbed a new round starts, never with the one stabbed last | smoke where the player leaves and arrives, a cross on each enemy |
| | Nightfall | darkness 8 blocks around where the player stands, for 8 s. Twice a second the enemies in it that are after the player turn on the dark (a hidden mannequin at its centre); the first hit of the player on each enemy in it is a critical hit | a circle of shadow on the ground, smoke, a dark cross at each critical hit |
| Gladius | Bladestorm | to hold, 4 s at most: 60% to every enemy within 4 blocks three times a second; the player walks as they like | a spinning blade around the player, sparks on the enemies |
| | Avenging Wrath | for 10 s each sweep that hits calls a bolt of light on every enemy it hit: 60% more, and 2% of the max health healed for each bolt | a seal at the feet for the 10 s, a beam of light from the sky on each enemy (a 3D model, with the sound and the shake of a blow of light), motes on the player |
| | Hundred Cuts | for 2 s, every 5 ticks (8 times) 50% to every enemy within 6 blocks; nothing hurts the player meanwhile | a wide spin of blades, sweeps, a cross on each enemy |
| Gravis | Berserk | for 10 s the swings deal 40% more, each enemy a swing hits heals 3% of the max health, and the player takes 20% more | red flames on the player, a ring; motes at each heal |
| | Unbreakable | for 8 s nothing pushes the player (Knockback Resistance) and they take 60% less; at its end half of what it spared bursts out, as one hit, to the enemies within 5 blocks | a shield of frost in front for the 8 s; a ring and a burst at the end |
| | Cataclysm | the ground cracks 8 blocks around; 2 s later it erupts for 400% on the enemies within 8 blocks that stand on the ground | the crack spreading, then spikes of rock, a ring, a burst |
| Hasta | Skewer | a spear flies 30 blocks through every enemy for 300%; when it stops in a wall the last enemy it went through is nailed there for 4 s | a spear of green light 5 blocks long (a 3D model) with a streak of green light behind it, a burst and a ring of light where it leaves; a spark and a ring on each enemy it runs through; a burst at the wall, and the spear stuck in it while it holds the enemy |
| | Army of the Dead | up to 6 of the enemies killed by hits of the pack within 12 blocks in the last 10 s rise as shades for 12 s; each claws an enemy within 16 blocks for 30% every second. Each shade takes another enemy while there are enough of them; the shades on one enemy stand in a ring 1.7 blocks around it, each in a place of its own (6 places), the ring turning slowly; they do not claw together: each has its own beat within the second (3 ticks after the one before), and lunges at the enemy for its claw | the shades (3D models: a hooded ghost with claws, in the palette of the style), gliding to their places and lunging; soul flames; claw marks at each hit |
| | Tidal Wave | a wave 9 blocks wide rolls 20 blocks ahead in 1 s on the ground (up a step of 2 blocks, down a drop of 3, stopped by a higher one): 250% once to every enemy it reaches, carried along to its end | a sea rises under the way of the wave (two sheets of water, 3D models, that sink again), and on it the wave (a 3D model with its crest of foam) rolls ahead; splashes, a burst on each enemy |
| Telum | Snipe | to hold, 3 s at most, then let go: one arrow, straight, twice as fast as the others, 100% held for no time up to 600% at the end; it goes through walls up to 2 blocks thick and flies 80 blocks | a light at the tip while held (gold at the full draw); a golden arrow (a 3D model) that leaves a copy of itself every 4 blocks of its way, for half a second: the way of the shot is a line of arrows; a burst and a ring of light at the bow, and where it lands |
| | Stampede | three spectral beasts (lanes 2.4 blocks apart) run 25 blocks ahead in 1 s on the ground (up a step of 2 blocks, down a drop of 3; a higher one stops a beast): 300% once to every enemy in their way, thrown ahead and up | the beasts (3D models: a spectral green bison with horns, its legs in a gallop), dust; claw marks on the enemies |
| | Blast Rain | on the ground under the point looked at within 30 blocks, for 4 s (longer with Spell Duration: the blasts go on, the points coming round again), every 4 ticks a blast at another point within 6 blocks of it, on the ground there or on the roof or the tree over it (20 blasts, spread evenly): 60% within 2.5 blocks | a circle of fire on the ground; each blast is told 2 blasts before by a beam of fire from the sky (a 3D model) down which an arrow with a bomb (a 3D model) falls from 24 blocks (from less under the ceiling of a cave); a burst at each blast, which heaves the ground 3 blocks around it and chips what stands there (nothing is broken) |
| Focus | Meteor | on the ground under the point looked at within 30 blocks a meteor falls in 1.5 s, from 18 blocks (from under the ceiling of a cave or a cliff that reaches that high; it crashes sooner on a roof or a tree over that ground, or on an enemy it meets on the way): 500% within 5 blocks; the crater burns 8 s, 40% each second within 4 blocks | the meteor (a 3D model) falling and burning, a circle where it will land; a burst, a ring, the ground heaved 10 blocks around (twice as far as it hits) and what stands there chipped, flames on the crater |
| | Arcane Surge | for 8 s the spells of the player cost no mana | a seal of arcane light at the feet |
| | Divine Hymn | to hold, 6 s at most: every second the player and the allies within 10 blocks heal 6% of their max health, and the enemies within 10 blocks take 80% | a seal of light at the feet, a ring and a beam of light from the sky on each enemy at each verse (a 3D model), notes |

Where the texts leave the most room, **to confirm**:

- **Army of the Dead, "every enemy that died":** only the ones a hit of the pack killed (the
  pack does not see other deaths).
- **Arcane Surge, "your spells cost no mana":** read as every ability of the player that
  costs mana while the surge lasts, whatever weapon is in the hand.
- **Nightfall, "lose track of you":** the enemies after the player turn on the dark instead.
- **Unbreakable** ends early with no burst when the item in the hand changes.

### The HUD

*Implemented* (look **Decided** by the designer, after a Destiny 2 HUD bottom left, from a
mockup): the super is a thick line (3 px) from the right corner of a diamond, filling from
left to right in the colour of the style of the ultimate in use; the diamond is see-through
with a white frame, the icon of the ultimate dim inside it, and when the super is full it
takes that colour too, the icon bright. Under the line the abilities of the three slots of
the loadout (left click, Q, F): a square in the colour of the ability's style with its white
icon when it can be cast; while it cools down (or is not unlocked) see-through, the icon dim,
its colour rising inside it as the cooldown goes (a newly equipped one starts empty). An
empty slot is a faint square; with no ultimate in use the line is gold and the diamond stays
see-through.

**Decided** by the designer: the HUD is always visible, also with no weapon in the hand. How
(**Proposed**): every player sees it, whatever they hold and whatever their game mode; with
no weapon of the pack in the hand the line shows the diamond empty, the super's line gold at
the level the super holds, the two bars and three empty slots. The health and the mana are
the player's, not the weapon's.

**Decided** by the designer (after a capture of Destiny 2's HUD): health and mana are two
bars beside the abilities, one over the other, together exactly as tall as an ability's
square, about twice as long as the abilities (the length left to work out), and the super's
line is longer. How (**Proposed**, every number to tune): the bars sit right of the third
square after the same 3 px gap the squares keep, health over mana, each 8 px tall with 2 px
between them (8 + 2 + 8 = 18). They are 80 px long: on the capture the panel right of the
three ability squares is 99 px against their 74, 4/3, and 4/3 of the 60 px the squares cover
with their gaps is 80 (`BAR_LENGTH`, `landryl/hud.py`). The super's line reaches the bars'
right end, so the whole HUD ends on one vertical line.

**Decided** by the designer: the bars carry no icons and no numbers, and their look is plain,
so that it does not break with the rest of the HUD. The look (**Proposed**, to tune;
`landryl/hud.py`): a bar is drawn as a square is. Where it is empty it is see-through and
dark, with a little of its own colour (`BAR_TINT`), so which bar is which is seen when both
are empty. Its colour fills it from the left end, one HUD pixel a step over its 80 px (81
levels; `weapons.hp` / `weapons.max_hp` and `weapons.mana` / `weapons.mana_max`): `#C01828`
for health, a dark blood red deeper than the reds and the oranges of the styles, and
`#2850E0` for mana, deeper than their blues; a little lighter at the top and darker at the
bottom (`BAR_LIGHT`, 12%; at 0 the colour is flat, as a square's). A thin light line stands
where the colour ends when the bar is neither empty nor full, and the thin light frame of a
ready square lies over colour and empty part alike. A bar whose scores are unset or 0 is
empty, one whose score is above its most is full, and a living player's health is never
drawn empty: at 1 health point of any pool the colour is still one pixel. The textures hold
2 texels a HUD pixel, so the frame is half a HUD pixel, as a square's. A slot whose ability
costs more mana than the player has (`weapons.mana_short.<slot>` at 1) carries a thin edge
in the mana's blue on its square, its icon dim: off cooldown the square is see-through
with its colour risen to the top, so it looks neither ready nor cooling down, and over a
cooldown the edge lies on the rising colour, so both are seen.

**Decided** by the designer: the super has a frame, as the abilities and the bars have. How
(**Proposed**, to tune; `landryl/hud.py`): the thin light frame of a ready square (half a HUD
pixel, white at 140 of 255) lies on the super's line, over its colour and its empty part
alike, and closes its right end; the line comes out from under the right corner of the
diamond, so it has no left edge. The empty part of the line is see-through and dark, as the
inside of a square that cools down, so that the frame reads on a bright sky. The full
diamond carries the same thin light frame; the empty one keeps its white frame.

**Decided** by the designer: the four sides of the diamond look alike. Why a side can differ:
the HUD has a size of its own (a share of the screen's height), so a texture is never a whole
number of its texels a screen pixel, and the game draws each screen pixel with the one texel
under its middle: the same frame comes out one pixel thick on one side of a square and two on
another, and a slanted side in uneven steps. How (**Proposed**): the shaders of the HUD put
every corner of a glyph on a whole screen pixel and draw each pixel as the mean of the part
of the texture it covers, so a slanted side is smooth and like the others; and the size of
the HUD is rounded so that 3 HUD pixels (the gap between two squares, `SNAP`) are a whole
number of screen pixels, so a square, the diamond, a gap and the line are as many pixels
wherever they stand. What only the game can tell: whether the smooth edges of the diamond and
of the icons look as crisp as the rest at the size of the screen.

With the bars the HUD is 175 of its own pixels wide; its right edge stands at about 50% of
the screen's height from the left side, 28% of a 16:9 screen's width. It stays left of the
game's hotbar (182 GUI px, centred): rounded up, the HUD would reach it on 2560 x 1440 at the
GUI scale the game picks by itself (6), so it is never bigger than what ends 3 HUD pixels
before the hotbar. On 1920 x 1080 the HUD ends at 562 px against a hotbar edge at 778, 687
and 596 px at GUI scales 2, 3 and 4; on 2560 x 1440 at the scale 6 it ends at 691 px against
732, a step smaller than the rounding gives (132 px tall, 9.2% of the screen). At twice the
abilities (bars of 120 px) it would cross the hotbar at GUI scale 4 on 1920 x 1080: that is
why 4/3 was taken. What only the game can tell: how close the HUD and
the hotbar feel in play, whether the bars read at a glance over a busy scene, and whether
the soft light of their colour and their thin frame go with the flat squares at the size of
the screen.

Size and place as in Destiny 2, whatever the GUI scale: the HUD is about 9.6% of the
screen's height tall (rounded as above: 108 px on 1920 x 1080, 10%; 96 px in a window 996 px
tall; 204 px on 3840 x 2160, 9.4%), 3.4% of it from the left side and 9.2% from the bottom
(measured on a capture; to tune). Icons: `art/hud/icons` (generated, see `art/hud/prompts.md`). **Decided**
by the designer: an ability has one icon, one glyph, in the HUD, in the skill tree and in the
loadout; the 12 icons that were made of several small glyphs (Blade Flurry, Fan of Knives,
Umbral Blades, Killing Spree, Shadow Double, Arcane Missiles, Divine Storm, Army of the Dead,
Spearfield, Barrage, Blast Rain, Stampede) were drawn again as one, by code
(`tools/build_hud_icons.py`; which glyph each got is **Proposed**). How the HUD is drawn:
[datapack](../datapack/README.md#hud).

### Passives

*Implemented:* the 65 passives that are a plain bonus to a sub effect the pack reads
(`weapons:tree/<category>/bonuses`). A passive written "+2% Critical Rate per level." adds
that to the player's sub effects, like a substat of the gear, while a weapon of its tree is
held. The game reads the bonus from the text of the node: change the number or the sub effect
in the definition and the game follows. How they are built is **Proposed**. A plain number
names the sub effect counted over time or the raw one: "+10 Life Steal" is Life Steal /3s,
"+10 Health Regen" is Health Regen Raw.

| Tree | Passives that act (each level) |
|---|---|
| Acies | Keen Edge (+2% Critical Rate), Deep Cuts (+5% Critical Damage Bonus), Umbral Edge (+4% Darkness Damage), Veil (+3% Darkness Defence) |
| Gladius | Weapon Master (+2% Critical Rate), Iron Grip (+40 Health), Follow Through (+8% Critical Damage Bonus), Zeal (+4% Light Damage), Faith (+5% Healing Efficiency), Aegis (+5% Light Defence), Gale Edge (+4% Air Damage) |
| Gravis | Brutality (+6% Critical Damage Bonus), Thick Hide (+60 Health), Savagery (+3% Critical Rate), Bulwark (+50 Health), Plating (+2% Defence against every element), Stubborn (+5% Healing Efficiency), Stonebreaker (+4% Earth Damage), Stormcaller (+4% Thunder Damage) |
| Hasta | Hunter's Eye (+2% Critical Rate), Steady (+40 Health), Grim Edge (+4% Darkness Damage), Dread (+6% Critical Damage Bonus), Deathless (+4% Darkness Defence), Deep Current (+4% Water Damage), Storm Surge (+4% Thunder Damage) |
| Telum | Eagle Eye (+2% Critical Rate), Deadly Aim (+6% Critical Damage Bonus), Black Powder (+4% Fire Damage) |
| Focus | Ember (+4% Fire Damage), Combustion (+3% Critical Rate), Grace (+5% Healing Efficiency), Radiance (+4% Light Damage) |

And, since the abilities, the health and [the mana](#mana) read the
[spell and health sub effects](../sub-effects/README.md#how-the-spell-and-health-sub-effects-act),
32 more:

| Tree | Passives that act (each level) |
|---|---|
| Acies | Quick Draw (+6% Spell Range), Slip Away (−5% Spell Cost), Sleight of Hand (−3% Spell Cooldown), Dusk (+8 Max Mana) |
| Gladius | Second Wind (+12 Life Steal), Devotion (+10 Health Regen), Light Feet (−3% Spell Cooldown), Breath Control (+8 Max Mana) |
| Gravis | Bloodlust (+10 Life Steal), Recovery (+15 Health Regen), Deep Roots (+8% Spell Duration), Wide Reach (+6% Spell Range) |
| Hasta | Trapper (−6% Spell Cooldown), Long Arm (+6% Spell Range), Soul Thirst (+10 Life Steal), Sea Legs (+6% Spell Efficiency), Flow (+4 Mana Regen) |
| Telum | Steady Hand (+8% Spell Range), Fletcher (+8% Spell Homing), Long Leash (+10% Spell Duration), Trainer (−5% Spell Cooldown), Long Fuse (+10% Spell Duration), Wide Blast (+6% Spell Range), Tinkerer (−4% Spell Cooldown) |
| Focus | Fan the Flames (+8% Spell Duration), Seeker (+10% Spell Homing), Blessing (+8% Spell Efficiency), Vigil (+10 Health Regen), Inner Fire (+8 Max Mana), Deep Well (+10 Max Mana), Flow (+3 Mana Regen), Efficiency (−4% Spell Cost) |

A plain bonus is worth something only where its style reads it (**Proposed**): Sleight of
Hand and Tinkerer are bonuses to Spell Cooldown, for styles whose abilities wait for
cooldowns; Slip Away is a bonus to Spell Cost, because the three abilities of its style
(Shadow) all cost mana and have no cooldown a Spell Cooldown bonus could shorten. The other
styles whose three abilities all cost mana (Crusader, Reaper, the three of Focus) carry no
Spell Cooldown bonus.

The 7 passives that are not plain bonuses (Killer Instinct, Footwork, Momentum, Cold Blood,
Lucky Coin, Kinship, Thick Fur) are with the nodes below.

### Sub effects, keystones and the other passives

*Implemented:* all 97 nodes that are neither abilities, ultimates, moveset changes nor
plain bonuses: the 72 sub effects, the 18 keystones and those 7 passives
(`src/data/weapons/module/nodes/`, one module for each style; how they are built:
[datapack](../datapack/README.md#nodes-of-the-skill-trees)). The texts of the nodes are
**Proposed**; where a text leaves room the reading chosen is **Proposed** too, and written
in the page of its style with every number and what is seen ("To confirm" lists the
readings that leave the most room). The numbers a text does not give are constants at the
top of the module of the style, to tune. A node acts only while a weapon of its tree is in
the hand of its player.

| Tree | Style | In game | Page |
|---|---|---|---|
| Acies | Assassin | Pinned, Cold Blood, Death From Above, Killer Instinct, Bloodburst, Lethal Echo, Perfect Crime | [acies_assassin](nodes/acies_assassin.md) |
| | Outlaw | Scavenger, Return to Sender, Footwork, Back to the Wall, Ricochet, Lucky Coin, Gambler's Luck | [acies_outlaw](nodes/acies_outlaw.md) |
| | Shadow | Lurker, Echo of Night, One by One, Dark Pool, Unseen; and what the double of Shadow Double does | [acies_shadow](nodes/acies_shadow.md) |
| Gladius | Vanguard | Collision, Earthsplitter, Cut the Line, Vortex, Unstoppable Force | [gladius_vanguard](nodes/gladius_vanguard.md) |
| | Crusader | Beacon, Daybreak, Hallowed Ground, Retribution, Selfless | [gladius_crusader](nodes/gladius_crusader.md) |
| | Bladedancer | Deflecting Wind, Wall Kick, Slipstream, Momentum, Cushion of Air, Eye of the Storm | [gladius_bladedancer](nodes/gladius_bladedancer.md) |
| Gravis | Berserker | Tremor, Ragdoll, Bloodbath, Death Wish, Collateral | [gravis_berserker](nodes/gravis_berserker.md) |
| | Juggernaut | Battering Ram, Deflect, Choke Point, Living Fortress, Spiked Armour | [gravis_juggernaut](nodes/gravis_juggernaut.md) |
| | Earthshaker | Aftershock, Rubble, Totemic Link, Tectonic Shift, Conductive | [gravis_earthshaker](nodes/gravis_earthshaker.md) |
| Hasta | Lancer | Line Them Up, Vault, Reach Advantage, Far Shot, Tripwire | [hasta_lancer](nodes/hasta_lancer.md) |
| | Reaper | Blood Pact, Corpse Explosion, Soul Lantern, Unhallowed Ground, Night Harvest | [hasta_reaper](nodes/hasta_reaper.md) |
| | Tidecaller | Soaked, Undertow, Quench, Maelstrom, Rainmaker | [hasta_tidecaller](nodes/hasta_tidecaller.md) |
| Telum | Marksman | High Ground, Long Shot, One Shot, Clear Line, Pin | [telum_marksman](nodes/telum_marksman.md) |
| | Beastmaster | Kinship, Tracker, Wild Call, Thick Fur, Pack Leader, Feeding Frenzy, Pounce | [telum_beastmaster](nodes/telum_beastmaster.md) |
| | Saboteur | Scorched Earth, Blast Wave, Demolitionist, Chain Reaction, Salvage | [telum_saboteur](nodes/telum_saboteur.md) |
| Focus | Pyromancer | Wildfire, Fuel, Steam, Backdraft, Pyre | [focus_pyromancer](nodes/focus_pyromancer.md) |
| | Arcanist | Leyline, Mind Over Matter, Displacement, Refraction, Spell Eater | [focus_arcanist](nodes/focus_arcanist.md) |
| | Luminary | Consecrated Ground, Sunlit, Guiding Light, Lantern, Benediction | [focus_luminary](nodes/focus_luminary.md) |

Two of them were asked for by the designer by name (**Decided**; how they act is **Proposed**):
**Pack Leader** (Call Wolf brings two wolves) and **Wild Call** (when the wolf is called, the
wild animals near the archer fight for them for 20 s: they hunt the hostile mobs by
themselves, hunt what the archer's arrows hit first, and answer Kill Command and Pack Volley
with the other pets).

Where a text says that something is "free" (Scavenger, Salvage), free is read as "with no
cooldown and no mana"; Salvage frees Ballista and Blast Mine, which cost no mana, so there
the cooldown is all it waives.

Nodes of two styles of one tree can meet (a player can buy one whole style and most of
another): each pair was not tried. Known: with Tectonic Shift (Earthshaker) a slam lands half
a second late, and the Tremor (Berserker) of a Leap Slam is measured then.
