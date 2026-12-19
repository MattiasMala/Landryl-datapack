# Acies — Shadow: sub effects and keystone

What the made nodes of the Shadow style do in game, exactly as built
(`src/data/weapons/module/nodes/acies_shadow.bolt`; checks:
`tools/nodes/acies_shadow.py`). Everything chosen here is **Proposed**; the numbers the
texts do not give are constants at the top of the module, to tune.

| Node | Kind | In game | Seen |
|---|---|---|---|
| Lurker | Sub effect | With a weapon of the tree in hand and the player standing in light level 7 or lower (the predicate `weapons:node/acies/lurker_dark`), every hit of theirs deals 20% more damage. Every tick, the enemies within 48 blocks (`LURKER_RANGE`, to tune) of such a player get their follow range halved (an attribute modifier), and get it back when no lurking player is near: the closest thing vanilla commands allow to "enemies notice you from half as far"; it holds for everyone while a lurker is near, not per player. | A pinch of shadow dust on the player with each hit dealt in the dark; enemies simply stop noticing so far. |
| Echo of Night | Sub effect | An enemy killed by a hit of the player's double (its stabs, its repeated abilities, its thrown knives — the hit carries `#p.image`) rises where it fell as a shadow: an image of the player that fights like the double (walks to the nearest enemy within 8 blocks, stabs in reach at the rhythm of the main attack), each stab a hit of its owner at 40% (`ECHO_FACTOR`, to tune), for 4 s. It draws no enemies, copies no stabs and repeats no abilities; its kills raise no further shadows. | A dark puff as it rises and as it fades, smoke while it stands, the small shadow thrust on its stabs. |
| One by One | Sub effect | When Shadowstep or Vanishing Strike has taken the player behind an enemy, a timer of 3 s (`ONE_BY_ONE_TICKS`) starts on them, with the node bought and an Acies weapon in the hand. While it runs, a kill by a hit of the player's own (not the double's: its hits carry `#p.image`) spends the timer and makes the next Shadowstep cost no mana (`weapons.a.one_by_one_free`, hook `mana`; Shadowstep has no cooldown): one kill, one free step, used up when that step starts for real. | A dark spark over the player and a short teleport note when the free step is earned; the HUD stops marking the slot as too dear. |
| Dark Pool | Sub effect | Where an enemy dies to blades of shadow (an Umbral Blades cut of the player, or of their double), a pool of darkness 2.5 blocks around (`POOL_REACH`, to tune) stays for 4 s. Each second it is there (4 times), the enemies in it take a hit of the owner's weapon at 40%, pushed away from its centre. | A dark circle laid on the ground with shadow dust drifting over it, a spark on each enemy it bites. |
| Unseen | Keystone | Every hit of the pack by the player deals 25% more damage to an enemy whose current target is not the player, and 15% less to one whose target is the player. An enemy that turned on the double is not targeting the player: it takes the 25% more. | Nothing of its own: the numbers change. |

To confirm:

- Lurker's "enemies notice you from half as far" has no per-player reading in vanilla: the
  follow-range halving applies to every target of those mobs while a lurker is near. If that
  is too strong in multiplayer, the halving can be dropped and only the damage kept.
- Unseen reads the mob's current attack target (`execute on target`); a mob with no target
  (idle, or a training dummy) counts as "not targeting you".
- Dark Pool counts the double's blades of shadow as "your blades": they are hits of the
  owner.
- One by One reads "a kill" as a kill by the player's own hit of the pack, any hit: a stab,
  an ability, a knife — only the double's kills are left out. A step taken while the timer
  of an earlier one still runs simply restarts it. The free step skips the mana, not the
  recast guard: a held key still casts once a second.

Not made: nothing of this style waits. Slip Away (a plain bonus to Spell Cost: the three
abilities of this style cost mana, and have no cooldown a Spell Cooldown bonus could
shorten) and Dusk (a plain bonus to Max Mana) are read centrally.

## Shadow Double

The double (ability `Shadow Double`, `src/data/weapons/function/ability/acies.mcfunction`)
keeps its text — it stands for 6 s, copies the owner's stabs at 40% and draws the enemies —
and now also fights like an ally. The pack moves the mannequin every tick:

- **Fighting.** With an enemy within 8 blocks of it (`DOUBLE_SEEK`, to tune) it walks to the
  nearest one and, within 3 blocks (`DOUBLE_REACH`), stabs it by itself at the rhythm of the
  owner's main attack (the attack-speed tiers of the weapon). Each stab — its own or a
  copied one — is a hit of its owner at 40% (`DOUBLE_FACTOR`) and restarts the wait before
  its next own stab.
- **Walking.** It walks at 0.25 blocks a tick (`DOUBLE_STEP`, about a player's speed),
  only through free space: it steps up one block onto a ledge, and comes down to the ground
  (6 blocks at most) when there is none under it. A wall two blocks high stops it.
- **Following.** With no enemy in its seek range it stays within 3 blocks of its owner
  (`DOUBLE_NEAR`), walking after them; left more than 16 blocks behind (`DOUBLE_LEASH`), it
  is put back at their side in a wisp of smoke.
- **An ally.** It carries `weapons.companion` (`weapons:ability/thing/image`), so `allies()`
  finds it everywhere allies are looked for: the ally-reaching abilities of every tree
  (Smite's pillar, Sanctuary, Divine Hymn, Divine Ire's beam, and so on) heal or buff it
  like any pet or image. A heal on it heals a share of its mannequin health (it has no
  virtual health of the pack), which caps at its max: nothing breaks.
- **Repeating.** When its owner starts an ability or an ultimate of the Acies tree (hook
  `begun`, which `weapons:ability/begin/<n>` runs for every cast — the charged ultimates
  after their Shift hold and the channel of Blade Flurry too, with `#cast.number` naming the
  cast), the double does the same from where it stands, every time, with or without an enemy
  near it. With a target — the enemy nearest to it within `DOUBLE_SEEK` — it is turned as a
  player who looks at that enemy would be: the look goes from its eyes to the target's eyes
  (`anchored eyes`; without the anchor the game measures a `tp ... facing` from the feet,
  `Entity.lookAt` with the anchor of the source, and the double would aim up). Its weapon
  display, its body and every effect that takes the turn of who makes it follow that look,
  as the player's own follow the player's. With no target it turns the way its owner looks
  and does the ability there, and its hits find nothing. Every hit of it is at 40%. What a
  player's own cast makes level (the spin of the dash, the blades of shadow, the circle of
  Nightfall, the stance's shield) is level on the double too. Its effects are the player's own: the same sprites,
  kinds, sizes, frames and ticks, drawn by the same shared `def`s of the ability file
  (`puncture_fx`, `whirl_spin_fx`, `riposte_stance_fx` and so on, the palette a parameter),
  only in the `shadow` palette. A display that follows the player (`follow="owner"`/`"turn"`)
  rides the double instead, lowered by `DOUBLE_RIDE` (1.8, the mannequin's passenger
  attachment point read from the game's own entity dimensions), so the picture sits at the
  same height of the body. An effect that rides and turns (the blades of shadow) is turned
  with `/rotate`: in the game a `/tp` makes a passenger get off what it rides
  (`Entity.teleport`), while `/rotate` leaves it on. Repeating an ability also restarts the
  wait before its next own stab.
- **Its moves are shown as a player's** (`image_plays` of `weapons:moves`): an item display
  of its own at the double's eyes holds a copy of its weapon and goes through the animation
  of the move at a player's ticks, gliding after the double as it walks, dashes and turns,
  while the weapon in its hand is hidden; when the animation is over and a player's display
  would go, or when the double goes, the display goes and the weapon is back in its hand.
  It plays the stab in each of its stabs, its own, the copied ones, those of Blade Flurry
  and of Killing Spree; in what it repeats it goes through the animation its owner casts it
  with (Puncture, Whirling Blades, Eviscerate, Fan of Knives, Umbral Blades, Death Sentence,
  Nightfall), and it holds the stance of Riposte for as long as the stance stands, then
  answers as its owner does. Shadowstep has no animation, for the owner either. The shadows
  of Echo of Night stab the same way. **Its body moves** with it for who has the two mods
  that animate the player model ([combat](../../combat/README.md#the-body-of-the-player)):
  the weapon in its hand carries a player's flags, so the hands hold the weapon the display
  shows (**Decided** by the designer: the animations of the body for the double too; how is
  **Proposed**, not yet seen in game).

What it does for each of the twelve (all **Proposed**):

| The owner casts | The double, from where it stands |
|---|---|
| Puncture | Stabs at its target, or the way its owner looks: 180% at its factor (72%), always a critical hit, with the player's own thrust and burst. |
| Whirling Blades | Dashes 6 blocks towards its target, or the way its owner looks, one block a tick for `DOUBLE_DASH_TICKS` (6, to tune) ticks, keeping its look as a player keeps theirs (the dash itself goes level), the player's spin riding it level, cutting each enemy it passes once for 120% at its factor (48%). The dash does not climb steps and stops at walls. |
| Eviscerate | A finishing blow at its target, or the way its owner looks: 150% up to 450% by the health the enemy has lost, at its factor (60% to 180%). |
| Blade Flurry | Stabs along with every stab of the owner's flurry, with the flurry's own needle, even with nobody in its reach (40% each on the enemy next to it, within `DOUBLE_REACH`); when the flurry is let go, its own stabs land again at once at half damage at its factor, with the player's burst and cross. |
| Riposte | Takes the stance: the player's own shield rides it for the same 1.5 s (`RIPOSTE_TICKS`, counter `DOUBLE_RIPOSTE`). An image cannot be hurt, so coming close is its parry: the first enemy that comes within 4 blocks (`RIPOSTE_REACH`) while it stands is answered at once with a critical hit for 250% at its factor (100%), and the stance is spent. |
| Fan of Knives | Throws its own 5 knives in a fan the way it looks, as the player's own fan flies the way the player looks; each deals 80% at its factor (32%) to the first enemy it meets. |
| Shadowstep | Appears 1.5 blocks behind its target, when a body two blocks tall could go there in a straight line from where it stands (`weapons:move/way`, the way of a teleport of [the shared rules](../README.md)); with no free way it stays where it is, without the step's boost. Its next stab of its own deals 150% of its usual (60% of a weapon hit). No second buff reaches the owner. With no target the step has nowhere to go, as the owner's own cast. |
| Shadow Double | Nothing of its own: the new double replaces it, and the old one goes in the same puff as when its time is over (a double makes no doubles). |
| Umbral Blades | The player's blades of shadow ride the double for 6 s at the same height of the body, cutting the enemies within 2 blocks of it twice a second for 30% at its factor (12%). Their kills leave Dark Pools too. |
| Death Sentence | Marks its target with its own 8 s mark; what the owner (the double included) deals it meanwhile is counted, and when the mark ends the enemy takes 40% of it as a hit at the double's factor. With no target there is nothing to mark, as the owner's own cast. |
| Killing Spree | For 3 s (counter `DOUBLE_SPREE`) it blinks from enemy to enemy within 8 blocks of itself, with the player's puffs and crosses, stabbing a different one each time for 100% at its factor (40%), never the same twice in a row. Each blink takes the way of a teleport from where the double stands; with no free way it stays where it is, the enemy is not picked again this round, and the stab lands only with the enemy in the double's reach. With nobody near, its spree runs its time and finds nothing. |
| Nightfall | Its own dark falls where it stands for 8 s, next to the owner's, with the owner's own ring and smoke: the enemies in it turn on it and the owner's first hit on each is a critical hit, as in the owner's dark. |

**Decided** by the designer, who saw in game only four of the twelve repeats (Shadowstep,
Fan of Knives, Puncture, Eviscerate): every repeat is shown, with the same effect displays
as the player's cast. So that each is seen:

- **No repeat waits for an enemy** (but Shadowstep and Death Sentence, which the owner
  cannot cast without one either).
- **None is over in one tick:** the dash of Whirling Blades takes `DOUBLE_DASH_TICKS`, the
  stance of Riposte lasts as long as the player's, the flurry is followed stab by stab.
- **None is smaller than the player's:** the same needle, blades, ring and smoke. The dark
  of the double's Nightfall is as wide as its owner's, so the two are told apart only where
  the double stands away from its owner.
- **What rides the double sits on its body, not over its head:** the game puts what rides a
  mannequin 1.8 blocks over its feet, so every riding display is lowered by `DOUBLE_RIDE`.

What it cannot do: it does not path around obstacles (a wall two blocks high simply stops
it, and it does not jump down more than 6 blocks); its dash does not climb; it never makes
decisions of its own beyond "nearest enemy" (no focus switching, no fleeing); it does not
block hits or hold a real parry (its Riposte stance answers the first enemy that comes close
instead); it gains nothing from marks, crits or buffs of the owner beyond what the repeated
functions carry; and when the owner's weapon leaves their hand, it goes at once, as every
thing of an ability does.
