# Changelog

All releases are GitHub pre-releases/releases of `xenodorian/mera-the-baby-giant` (public since 2026-10-31; all art, audio and source packs are in this repo). Engine: Godot 4.7.2, Compatibility renderer, native 1920×1080.

## v0.26.14-playable (2026-12-11)
Windows, Android, and HTML. `SHA256SUMS.txt` covers all three files. Built and published by GitHub Actions.
- Windows: Mera_Playable_v0.26.14_Windows.exe
- Android: Mera_Playable_v0.26.14_Android.apk
- HTML: Mera_Playable_v0.26.14_HTML.zip
- **R2 (key 2) drinks a mana potion.** +30 mana, on the ground and in the air. It waits one 67 ms chord window first so L2 landing right after still makes Fury and never a potion. E, the left-stick click and the round touch button still drink at once. Mana itself was never removed: the bar and the potion count were still there, but the potion line read `HP n   MANA n` (the same word as the bar under it) and the controls list never mentioned the mana potion. The HUD now reads `HEAL n [L1]   MANA POTION n [R2]`, and the controls list has a mana potion row.
- **L2 + R2 (1 + 2) is Fury.** It starts Fury at once while Fury is the only Fury move owned. R2 alone is no longer lightning.
- **Lightning is a paid unlockable:** shop page 2, **200 gold**, locked at the start, saved with the other bought moves (an old save loses the free lightning until it is bought). It is a Fury move.
- **Fury menu.** Once an extra Fury move is bought, L2 + R2 at 100 rage pauses the game on a menu of the owned Fury moves (Fury, Lightning). Up / Down / d-pad choose, A uses, B / Esc cancels, a tap or click on a move uses it, CANCEL leaves. Cancelling spends nothing. New file `scripts/game/fury_picker.gd`; the list is `Carry.FURY_MOVES`.
- Tests: 1,050 pass. The same 4 unrelated failures as v0.26.13 remain (the pit-fall hazard and three level-12 mid-boss checks).

## v0.26.13-playable (2026-11-12)
Windows, Android, and HTML. `SHA256SUMS.txt` covers all three files.
- Windows: Mera_Playable_v0.26.13_Windows.exe
- Android: Mera_Playable_v0.26.13_Android.apk
- HTML: Mera_Playable_v0.26.13_HTML.zip
- **The CRT option is obvious on the title screen.** The old CONTROLS button is now **OPTIONS**. The CRT FILTER: ON/OFF row sits high on that page, clear of the Android virtual d-pad, and is still clickable, tappable, and pad/keyboard navigable. Opening Options focuses that row. The same CRT overlay used in the game now also runs on the title screen (still off by default), so turning it on in Options shows the effect immediately.
- A 0.26.12 (or earlier) build's in-game updater will offer this release: the tag is `v0.26.13-playable`, `application/config/version` is `0.26.13`, Android `versionCode` is 80, and the Windows exe / Android APK plus `SHA256SUMS.txt` are attached. The updater does not offer updates to the HTML build.

## v0.26.12-playable (2026-11-12)
Windows, Android, and HTML. `SHA256SUMS.txt` covers all three files.
- Windows: Mera_Playable_v0.26.12_Windows.exe
- Android: Mera_Playable_v0.26.12_Android.apk
- HTML: Mera_Playable_v0.26.12_HTML.zip
- **CRT filter.** An optional one-pass CRT post effect, off by default, from SpriteCook's article [How to make pixel art look like it's on a CRT](https://www.spritecook.ai/blog/crt-shader-pixel-art) (no explicit license stated in the article). It is a full-screen ColorRect on a CanvasLayer under the HUD, so the pause menu, bars and title stay readable. The game is still drawn at 5× (1080p = 384×216 native). Toggle it from the title Options page (the old CONTROLS button) or from the pause menu; both rows can be clicked or tapped, and the choice is saved in `user://mera_settings.json`. Android uses a cheaper 3×3 glow. Previews: `previews/playable/crt/`.
- This release also adds a Godot Web (HTML5) export, no threads, so the zip can be served from a normal static host without COOP/COEP headers.

## v0.26.11-playable (2026-11-05)
Windows and Android. `SHA256SUMS.txt` covers both files. Built and published by GitHub Actions.
- Windows: Mera_Playable_v0.26.11_Windows.exe
- Android: Mera_Playable_v0.26.11_Android.apk
- **Soul Maze is a death minigame.** It is no longer a button on the title screen. If Respawn with minigame is owned, a death plays either the Ambidex duel or Soul Maze, picked at random. Win and she gets up where she fell. Lose, or leave, and the title screen comes back. The save stays.
- **Mera faces the way she walks in Soul Maze.** Her walk frames face left, the same as idle, jump, and crouch. They were being mirrored the wrong way.

## v0.26.10-playable (2026-11-05)
Windows and Android. `SHA256SUMS.txt` covers both files. Built and published by GitHub Actions.
- Windows: Mera_Playable_v0.26.10_Windows.exe
- Android: Mera_Playable_v0.26.10_Android.apk
- **Two Soul Maze boards are gone.** The 150-wall board and the 156-wall board no longer come up. Six drawings remain.

## v0.26.9-playable (2026-11-05)
Windows and Android. `SHA256SUMS.txt` covers both files. Built and published by GitHub Actions.
- Windows: Mera_Playable_v0.26.9_Windows.exe
- Android: Mera_Playable_v0.26.9_Android.apk
- **A gap in the Soul Maze border is a tunnel.** Walking out the top comes in the bottom gap in that column, and walking out the side comes in the opposite side. Those openings are not dead ends.

## v0.26.8-playable (2026-11-05)
Windows and Android. `SHA256SUMS.txt` covers both files. Built and published by GitHub Actions.
- Windows: Mera_Playable_v0.26.8_Windows.exe
- Android: Mera_Playable_v0.26.8_Android.apk
- **Soul Maze deals eight drawn boards.** Each run picks one of the wall-bench drawings, or its mirror. Corridors stay one tile wide. The ghost pen is in the middle.

## v0.26.7-playable (2026-11-05)
Windows and Android. `SHA256SUMS.txt` covers both files. Built and published by GitHub Actions.
- Windows: Mera_Playable_v0.26.7_Windows.exe
- Android: Mera_Playable_v0.26.7_Android.apk
- **Soul Maze reapers are the full sprite.** The hood, scythe, and feet are in the frame, scaled to the tile. The old art was a square crop that cut them off.
- **Mera faces the way she moves.** Standing still is the idle pose. Going up uses the jump pose. Going down uses the crouch pose. Left and right flip the sprite.

## v0.26.6-playable (2026-11-05)
Windows and Android. `SHA256SUMS.txt` covers both files. Built and published by GitHub Actions.
- Windows: Mera_Playable_v0.26.6_Windows.exe
- Android: Mera_Playable_v0.26.6_Android.apk
- **Soul Maze opens on the bench layout.** The maze is the 23×13 wall drawing (or its mirror), with the ghost pen stamped in. It no longer runs a 20-try filler that froze the game and then showed a rejected map.
- **Esc and B return to the title.** They do not quit the game.

## v0.26.5-playable (2026-11-05)
Windows and Android. `SHA256SUMS.txt` covers both files. Built and published by GitHub Actions.
- Windows: Mera_Playable_v0.26.5_Windows.exe
- Android: Mera_Playable_v0.26.5_Android.apk
- **Soul Maze is in the Godot game.** On the title screen, Down to the bottom row and pick Soul Maze (the last button, after Credits). Arrows, the on-screen pad, or a gamepad d-pad / left stick move. Enter or Start begins, and begins again after a win or a catch. B or Esc returns to the title. One life. The reapers turn blue for 3 seconds when Mera takes a soul. Collect all four souls to win.

## v0.26.4-playable (2026-11-05)
Windows and Android. `SHA256SUMS.txt` covers both files. Built and published by GitHub Actions.
- Windows: Mera_Playable_v0.26.4_Windows.exe
- Android: Mera_Playable_v0.26.4_Android.apk
- **Pits kill.** Mera, enemies, and summons fall straight down and die the moment their whole visible sprite is inside a pit. A sprite that still hangs over the lip stays up. Jumping over a pit is still safe. Spike beds are unchanged.

## v0.26.3-playable (2026-11-05)
Windows and Android. `SHA256SUMS.txt` covers both files. Built and published by GitHub Actions.
- Windows: Mera_Playable_v0.26.3_Windows.exe
- Android: Mera_Playable_v0.26.3_Android.apk
- **The death duel plays its own 21 second song, and only that.** The level music stops while it is open and comes back if you win.
- Dying no longer throws you straight into the fight. A prompt asks first: Fight, or back to the title.
- The falling keys, the flashed letter, and those two prompt buttons are a large share of the screen, so they read on a 4K television.

## v0.26.2-playable (2026-11-05)
Windows and Android. `SHA256SUMS.txt` covers both files. Built and published by GitHub Actions.
- Windows: Mera_Playable_v0.26.2_Windows.exe
- Android: Mera_Playable_v0.26.2_Android.apk
- **The in-game updater no longer aborts the download.** v0.26.0 and v0.26.1 were about 130 MB (Windows) and 75 MB (Android). The updater gave up after 20 seconds and reported it as no connection. The build download now waits until it finishes, then still checks the size and the checksum. The Windows swap script also waits with `ping` instead of `timeout`, which was quitting the swap when the game launched it.

## v0.26.1-playable (2026-11-05)
Windows and Android. `SHA256SUMS.txt` covers both files. Built and published by GitHub Actions.
- Windows: Mera_Playable_v0.26.1_Windows.exe
- Android: Mera_Playable_v0.26.1_Android.apk
- **One song.** The reaper duel no longer starts its own track. The level music keeps playing, alone.

## v0.26.0-playable (2026-11-05)
Windows and Android. `SHA256SUMS.txt` covers both files. Built and published by GitHub Actions.
- Windows: Mera_Playable_v0.26.0_Windows.exe
- Android: Mera_Playable_v0.26.0_Android.apk
- **Controller prompts.** The title screen has a Controls button between Reset and Check for updates. It sets every on-screen name (the controls list, the HUD, chests, cutscenes, puzzles, the Android touch pad, and the Ambidex duel) to Keyboard, Xbox, or PlayStation on desktop, and to Touchscreen, Xbox, or PlayStation on a phone. The choice is saved at once. Gameplay still accepts every device. Reset does not clear this choice. The duel no longer asks which face buttons to draw.
- Tests: 1003 pass, 0 fail.

## v0.25.0-playable (2026-11-05)
- **Respawn with minigame is a shop unlock, 200 gold.** It is on the title shop for Mera and for Perry. Dying without it still ends the stage: you retry from the start, and the save is not erased. Dying with it pauses the level and opens the Ambidex duel against the grim reaper. Survive 30 seconds and you stand back up where you fell (Mera at 2x, Perry at a third of her HP, both briefly untouchable). Lose the duel and you return to the title screen. Gold, unlocks and the save stay either way.
- **Perry fights the reaper as herself.** On a Perry run the duel uses her idle and slash, not Mera's.
- The reaper is the owner's idle, attack and hurt sheets with the backdrop and floor cut out. There was no death sheet, so the death is the hurt recoil followed by a fall. A left-hand hit plays hurt. The reaper's own swings play attack.
- Headless tests still take the old death path, so they do not open the duel.

## v0.24.0-playable (2026-11-04)
Windows and Android. `SHA256SUMS.txt` covers both files. Built and published by GitHub Actions.
- Windows: Mera_Playable_v0.24.0_Windows.exe
- Android: Mera_Playable_v0.24.0_Android.apk
- **The Hollow Warren has walls.** The rock between the passages is solid now: Mera, the enemies and the summons stop at walls, cannot walk off a floor into the rock, and hit their heads on ceilings. The rock grid is made from the map picture (the lit passages widened a little so the dim links between them stay open, and a clear band over every floor and along every ladder), and the smallest widening that joins the start to the shrine is used. Enemies are only placed in open air you can reach from the start (65 of them).
- Tests: 997 pass, 0 fail.

## v0.23.1-playable (2026-11-04)
Windows and Android. `SHA256SUMS.txt` covers both files. Built and published by GitHub Actions.
- Windows: Mera_Playable_v0.23.1_Windows.exe
- Android: Mera_Playable_v0.23.1_Android.apk
- **Fix: the Stage 3 and Stage 4 maps now end where their art ends.** Every Changeling, painted and tunnel level without its own length used the old default of 19200 px, so the short maps (Greenwood Road 11200, the nine painted levels 12000 to 16000) let you run past the end of the painting into empty space, and the long ones (Undercroft 20250, Hall of Faces 21600) cut off before the end of their art with the exit gate short of it. Each now has its real length (`map_w` in levels.json, written by the builders).
- Fix: the Dragon's Lair thumbnail was missing from the export list (a blank card on the level select in the exe and apk).
- Tests: 994 pass, 0 fail.

## v0.23.0-playable (2026-11-04)
Windows and Android. `SHA256SUMS.txt` covers both files. Built and published by GitHub Actions.
- Windows: Mera_Playable_v0.23.0_Windows.exe
- Android: Mera_Playable_v0.23.0_Android.apk
- **The Hollow Warren: the tunnel map is a level.** Your cavern map, scaled up 15x with nearest neighbour (a passage is about 1000 px tall, so a size 6 Mera can jump in it), is the last level of Stage 4 (level 29). It is a **tall level**: the camera follows Mera up and down. Passages give floors, the shafts have **ladders**, and **about 60 enemies** are placed on the floors (they appear as you come near). Climb from the glow at the bottom left to the shrine under the light pillar at the top, where the **Black Knight** waits (he moved here from the Gilded Gate, as the end-of-stage boss). The Warlord and the court are now levels 30 and 31; saves migrate.
- Limits: the floors and ladders are found from the picture automatically, so some passages are rough, and the rock has no walls: walking off a floor drops you to the one below.
- Tests: 994 pass, 0 fail.

## v0.22.0-playable (2026-11-04)
Windows and Android. `SHA256SUMS.txt` covers both files. Built and published by GitHub Actions.
- Windows: Mera_Playable_v0.22.0_Windows.exe
- Android: Mera_Playable_v0.22.0_Android.apk
- **A new stage: nine painted levels** between the Changeling maps and the Warlord (level select page 4): Drowned Ruins, Bluelit Skyline, Clocktower Quarter, Overgrown Chapel, Sunken Courtyard, Golden Terrace, Hoard Vault, Mushroom Hollow and Gilded Gate. They are the nine scenes cut from your two painting strips, scaled up with nearest neighbour into huge pixel art, with floating stone slabs to climb, waves of Changeling, Perry and wizard enemies and ally cards. **The Black Knight now ends the stage** at the Gilded Gate (he moved from the Hall of Faces).
- **The last stage** is the Warlord's Throne and Nerochilde's Court (their own page). Old saves are migrated so cleared levels stay cleared.
- **Perry's moves compared with the original source** (Biboo): the jump crash and the earthquake now have the impact frame, rumble and quake (the crash also shocks nearby enemies); push kick and energy kick use the source hit boxes; the sequence window is 700 ms (earthquake, meteor shower, rainbow, flight, sky dash); all three dash thrusts have the long reach; Left+A is the thrust; the taunt makes enemies faster and harder hitting; the energy burst stuns 0.5 s. The meteor shower and the earthquake are drawn 2.5x bigger so they fill this game's wider screen.
- Tests: 990 pass, 0 fail.

## v0.21.0-playable (2026-11-03)
Windows and Android. `SHA256SUMS.txt` covers both files. Built and published by GitHub Actions.
- Windows: Mera_Playable_v0.21.0_Windows.exe
- Android: Mera_Playable_v0.21.0_Android.apk
- **Four Stage 3 maps rebuilt on the Craftpix platformer tileset**, so Stage 3 no longer repeats one look: **Greenwood Road** (sunny meadow terraces), **Bramble Hollow** (a cave with a stalactite ceiling, a spike tunnel, a shaft with ladders and an upper gallery), **Old Watchtower** (floating islands among clouds with many archers) and **Rotting Marsh** (a jungle with predator plants, pits and a long flooded stretch crossed on planks). New layouts, art and parallax backdrops; Hall of Faces, Castle Gate, Undercroft and the Throne keep their looks.
- **Real pits and spikes** on those maps: walking into a pit on the floor costs 1 size and puts you back at its near edge (jump it, or use a ledge); a spike bed costs 1 on touch. Cards, the marsh prisoner and the props were moved off the hazards.
- **Summons have 10 HP and health bars.** Every summon has 10 HP (the dancing girl 1) and a health bar over its head (none for the dancer). Enemies now hurt summons on every attack that hurts Mera, including Perry's boss moves and the Fire Knight, which missed them before. Ordinary enemies still leave the dancing girl alone, but **bosses attack her** (one hit) and can choose her as their target.
- **Perry's heavy overhead chop is devastating every time.** Every chop (charged or not) has the black and white impact frame, a camera rumble and a real earthquake that stuns grounded enemies on screen, and every enemy within 620 px of where the blade lands takes the chop's full damage.
- Tests: 976 pass, 0 fail.

## v0.20.0-playable (2026-11-03)
Windows and Android. `SHA256SUMS.txt` covers both files. Built and published by GitHub Actions.
- Windows: Mera_Playable_v0.20.0_Windows.exe
- Android: Mera_Playable_v0.20.0_Android.apk
- **The Black Knight** (Fellor's pack) is a new mini-boss at the end of the Hall of Faces (level 19 on screen); the exit stays locked until he falls. A four-hit sword combo, three heavy swings, a flame sweep weapon art, a roll, a leap and a hop (each with its jump, apex, fall and landing), a parry that turns aside a blow and counters (miss it and he is open), two flinches, and at half health he sheathes, redraws and powers up (untouchable while he does). Every armed animation of the pack is used. The placement is for the current stage layout and is one line in `Roster.BOSSES`.
- **Freeze slash rework.** It now marks every enemy on screen (the numbers 1 to 9 repeat when there are more than 9, and one input cuts everyone carrying that number), and the world unfreezes the same frame the last needed input is entered. The arrows, digits and ring are 3x larger and the arrow lines 2x thicker.
- **The full bubble's exit animation plays once.** Releasing L2 (or a chattering trigger) no longer replays the pose for each extra press edge.
- **The mana bar** stops at the length of the HP and rage bars (330 px at 200 mana) instead of growing out of the HUD.
- **Animation review of the new enemies** (six reviewers): attacks now play their whole animations (rat, grunt, witch lunges, the rat king's jump), the frost guardian and the fire demon play their full death, Percy gets a death pose, the wizards' hit windows and ranges match their art, the lightning ball and wanderer star work at close range, a bolt that flies its full life still bursts, and the one-eyed bat alternates its two swoops.
- Tests: 956 pass, 0 fail.

## v0.19.2-playable (2026-11-03)
Windows and Android. `SHA256SUMS.txt` covers both files. Built and published by GitHub Actions.
- Windows: Mera_Playable_v0.19.2_Windows.exe
- Android: Mera_Playable_v0.19.2_Android.apk
- **The freeze slash has a new trigger.** The four-button chord (L1+R1+L2+R2, Q+W+1+2) kept firing the summon instead, so it is gone. At 100 rage it is now **R3** on a controller, **numpad 5** on a keyboard, or a **tap on the screen** on mobile. The rage bar prompt and the controls screen show the one for the input you are using.
- **Bigger prompt icons** over the marked enemies (the arrows and the ring are about 2.4x, and sit a little higher).
- **Each marked slash deals 15 damage** (was 3).
- Tests: 942 pass, 0 fail.

## v0.19.1-playable (2026-11-03)
Windows and Android. `SHA256SUMS.txt` covers both files. Built and published by GitHub Actions.
- Windows: Mera_Playable_v0.19.1_Windows.exe
- Android: Mera_Playable_v0.19.1_Android.apk
- **King Nerochilde's long attacks.** His second form (the reaper) now has the **energy beam** and his third form (the giant) the **zigzag bolt**. Both are the owner's tiling assets built out at run time: while he winds up (the "!"), a faint line follows you and shows the path; it then locks and the beam is built out head first to where you stand and a little past, from any direction or distance. It hurts once what it touches, so block it, dodge it or parry it.
- Tests: 942 pass, 0 fail.

## v0.19.0-playable (2026-11-03)
Windows and Android. `SHA256SUMS.txt` covers both files. Built and published by GitHub Actions.
- Windows: Mera_Playable_v0.19.0_Windows.exe
- Android: Mera_Playable_v0.19.0_Android.apk
- **Three new wizard enemies** from the Craftpix free wizard pack. The **Fire Wizard replaces the fire mage** (it was drawn from this same sprite): it now walks up and mixes two staff swings, a fireball that explodes where it lands, and a long flame jet. The **Lightning Mage** (a spark, a lightning ball, an overhead lightning strike and a long beam) joins Mire Wood, the Hall of Faces and the endless run. The **Wanderer Magician** (a wand burst, a magic star, a fast arrow and a frost wave) joins Sunstone Canyon and the endless run.
- Tests: 941 pass, 0 fail.

## v0.18.1-playable (2026-11-03)
Windows and Android. `SHA256SUMS.txt` covers both files. Built and published by GitHub Actions.
- Windows: Mera_Playable_v0.18.1_Windows.exe
- Android: Mera_Playable_v0.18.1_Android.apk
- **The Changeling Mage is removed**: the enemy (it no longer appears in the Hall of Faces waves) and the mage summon card. The four card spots on each Stage 3 map now hold the knight, ranger and weaver cards instead. The Court Mage prisoner now uses the Dark Wizard's portrait. The mage art files stay in the repo, unused.
- Tests: 938 pass, 0 fail.

## v0.18.0-playable (2026-11-03)
Windows and Android. `SHA256SUMS.txt` covers both files. Built and published by GitHub Actions.
- Windows: Mera_Playable_v0.18.0_Windows.exe
- Android: Mera_Playable_v0.18.0_Android.apk
- **King Nerochilde has three forms** on one health pool (300). Above two thirds he is the **Medieval King** (Medieval King Pack 2: sword swings, a spin, an overhead chop, dark bolts, a lunge). At two thirds he becomes the **skull-cloak reaper** (scythe slashes that throw an animated pale slash arc, bolts, and a charge that stuns him on the wall), and at one third the **skull giant** (wide green slash arcs, the charge, and the jump slam with floor shockwaves). Each change shakes the screen and gives you a breath. The reaper's background and moon were removed from the GIF; the giant was already transparent; the slash arcs are drawn for the game.
- **Tests:** 942 pass, 0 fail (match-3 touch swap, controls screen, prisoner and Mirror Max checks updated; the king's forms are tested).
- Housekeeping: in Perry's Arena and other cycle-attack bosses the hand-set attack ranges are kept; summons and plain melee enemies still read their reach from the hit boxes.

## v0.17.6-playable (2026-11-03)
Windows and Android. `SHA256SUMS.txt` covers both files. Built and published by GitHub Actions.
- Windows: Mera_Playable_v0.17.6_Windows.exe
- Android: Mera_Playable_v0.17.6_Android.apk
- **The CONTROLS screen shows only what you have unlocked**, for Mera (beam combo, rear explosion, earthquake, Fury) and for Perry (every shop unlock has its own row). Buy a move and its row appears.

## v0.17.5-playable (2026-11-03)
Windows and Android. `SHA256SUMS.txt` covers both files. Built and published by GitHub Actions.
- Windows: Mera_Playable_v0.17.5_Windows.exe
- Android: Mera_Playable_v0.17.5_Android.apk
- **Perry's heavy chop now follows the original Parry Perry code** (`web/game/03_state.js`, `05_health.js`, `12_hits.js`), replacing v0.17.4's guesses: the damage is flat (200 and 150 in original points; charging no longer scales it), a full one-second charge (the blue tint) gets the black and white impact frame held 110 ms and then the 1 s camera rumble, and a lite chop (a short charge, or the fifth press of the chain) skips both. The v0.17.4 extras (a stunning earthquake, screen-wide damage, 2.5x damage) are removed; the original's quake is a camera rumble.
- **The dash** keeps its proportion of the screen: the original dash is 120 px of a 384 px screen, so it now travels 2.5x its old distance (240 to 600 px).

## v0.17.4-playable (2026-11-03)
Windows and Android. `SHA256SUMS.txt` covers both files. Built and published by GitHub Actions.
- Windows: Mera_Playable_v0.17.4_Windows.exe
- Android: Mera_Playable_v0.17.4_Android.apk
- **Playable Perry: the mash-A attack chain is unlocked from the start** (and is no longer in the shop).
- **The heavy overhead chop is devastating.** On the hit frame the game freezes on the black and white impact frame, the screen shakes hard and an earthquake follows (stunning grounded foes). Damage is 2.5x (60 for the chop, 48 around it), and the shock hits every grounded enemy on screen for half the area damage.
- **The dash travels 2.6x as far**, since the original was built for a much smaller screen. Its invulnerable share is unchanged.

## v0.17.3-playable (2026-11-03)
Windows and Android. `SHA256SUMS.txt` covers both files. Built and published by GitHub Actions.
- Windows: Mera_Playable_v0.17.3_Windows.exe
- Android: Mera_Playable_v0.17.3_Android.apk
- **Perry's Arena has music again in the exe and apk.** Its track (and the Stage 3 and king tracks: Bramble Hollow, the Warlord's Throne, Nerochilde's Court) was missing from the export lists, so those stages played silent in builds, though not in the editor. All are in the lists now.
- **The Captain's advice before Perry's fight** now reads: "Perry is hard to beat without being stunned. Parry her attacks, or purchase Earthquake from the shop." He no longer gives the earthquake free; it is bought in the shop (120 gold).
- Ranger and Mirror Max attack-range tweaks after the v0.17.2 reach change; the test suite is extended (943+ checks).

## v0.17.2-playable (2026-11-03)
Windows and Android. `SHA256SUMS.txt` covers both files. Built and published by GitHub Actions.
- Windows: Mera_Playable_v0.17.2_Windows.exe
- Android: Mera_Playable_v0.17.2_Android.apk
- **Melee summons and enemies close in far enough to land their hit.** Before, each had a hand-set reach, and a swing that stopped short could miss (the brawler girl and the knight against Percy). Now the reach is read from each attack's real hit box: summons attack only inside the tip of their swing, and enemies cap their attack range by the reach of the frames that hurt.
- **Brawler girl no longer flickers** at the edge of her hold band: once she leaves the band she runs back to its middle before she stops.
- **Summons run.** The knight, Perry, the priestess, the ranger and the other walkers now run to the enemy ahead of Mera, and run to catch up behind her, faster the further away they are.

## v0.17.1-playable (2026-11-03)
Windows and Android. `SHA256SUMS.txt` covers both files. Built and published by GitHub Actions.
- Windows: Mera_Playable_v0.17.1_Windows.exe
- Android: Mera_Playable_v0.17.1_Android.apk
- **Percy fixed.** He is now the height of Mera at 4x (was about twice that). His slash hurts only on the frames where the sword is out in front, and its reach fits his new size. His red energy streak leaves at sword height and is shorter. New attack: a **homing red bolt** that turns toward Mera, so it can still hit her when she is tiny. A well-timed parry sends it back like any other shot.

## v0.17.0-playable (2026-11-03)
Windows and Android. Linux is not attached. `SHA256SUMS.txt` covers both files. Built and published by GitHub Actions.
- Windows: Mera_Playable_v0.17.0_Windows.exe
- Android: Mera_Playable_v0.17.0_Android.apk
- **The opening is a slideshow.** The six story cards now play over pictures made from game art: Perry Riposte's story paintings (village meadow, sunset island, moonlit courtyard, snow temple, burning house, cave shrine) panning slowly, with Mera, the king, Perry (her parry animation) and the giants' and monsters' silhouettes animated on top, fire, torch flicker, shake and flashes. Perry Riposte's prologue music plays over it, and the level music returns afterwards. A advances, B skips. The slideshow engine (`slide_view.gd`, data in `story_slides.gd`) is ready for the other story cards.
- **Match the foes fills the window.** The board is bigger (128 px tiles), with large score and time text, so it reads on a phone. The move limit is gone: a **real-time 20 second clock** runs instead, and time up loses (the score target is still 300).
- **A failed puzzle chest explodes.** Lose, time up or give up on any of the three puzzles and the chest blows up: it is gone with no loot, and Mera loses 1 (a size, or 1 HP for Perry) if she is close.
- **Freed prisoners tell the lore.** Each prisoner now has a name and a portrait, and says two things: why King Nerochilde is what he is (the burned village, the mind spell on his own daughter, Perry taken at seven, the fear that made him mad), then one piece of real advice for the road ahead. The speaker's face is shown beside the text, and Perry's line after her fall shows her portrait too.
- **Retry keeps your size.** Retrying a level only resets Mera to size 2 if she died.
- **The fire mage throws a bolt.** The fire mage's shot is a fire bolt in flight and only becomes the explosion animation when it hits.
- **No debug text in play.** The "move: ... anim: ..." and "defeated: ..." lines in the top right only show in debug mode (F2).

## v0.16.0-playable (2026-11-03)
Windows and Android. Linux is not attached. `SHA256SUMS.txt` covers both files. Built and published by GitHub Actions.
- Windows: Mera_Playable_v0.16.0_Windows.exe
- Android: Mera_Playable_v0.16.0_Android.apk
- **The story.** Mera is the small daughter of two giants who could change their size. King Lucius Nerochilde feared them and had them killed, by his own daughter, Perry Nerochilde ("Parry Perry"). Short story cards play at the start of the game, on first entering Stage 3, and in the king's court. Six caged **prisoners** (Misty Woods, Infernal Caverns, Sunset Shore, Perry's Arena, Rotting Marsh, Hall of Faces) give gold, a drop and advice; the one before Perry's fight also gives you the earthquake move and tells you to stun her with it.
- **Perry is freed.** When Perry falls, the king's mind control breaks, and so does the magic that made her strong. She starts again from nothing: her shop resets once, and she stays unlocked as a playable character.
- **King Nerochilde.** After the Warlord, a new solo stage: Nerochilde's Court (level 21), with a fourth page on the level select. The final boss is a dark lord (Foozle's Lucifer Necromancer, CC0): a staff swing, three dark bolts and a lunge, then a charge that stuns him on the wall, then a jump slam with floor shockwaves. Beating him plays the ending.
- **Perry's Arena has 20 breakables** (crates, urns, candles) with the item drops, so her fight is easier without changing her AI. Broken objects now drop 40 % coins, 30 % health potions, 20 % mana potions and 10 % summon cards.
- **Stage 2 retuned.** Creatures are 1.5x size (was 2x) and attack twice as often as in stage 1 (was four times). HP and walking speed stay at 2x.
- **Warlord mid-boss.** On Stage 3 levels 13 to 19 a smaller Warlord (90 HP) blocks the road once you are 42 % along. He pays 30 gold and a drop; he never locks the exit.
- **Enemies stand on surfaces.** Ground enemies land on ledges, built platforms and solid objects, and fall off their edges.
- **Tests.** 875 pass, 0 fail.

## v0.15.0-playable (2026-11-03)
Windows and Android. Linux is not attached. `SHA256SUMS.txt` covers both files. Built and published by GitHub Actions.
- Windows: Mera_Playable_v0.15.0_Windows.exe
- Android: Mera_Playable_v0.15.0_Android.apk
- **Perry's Arena (level 12).** After Moonlit Sanctum, Perry has a boss stage of her own with nothing else on screen. Her pool is 25 sizes (shown as "PERRY 25x", 200 HP). She is fast (cooldowns 0.25 to 0.6 s, chained moves, dashes) and uses her whole move set: slash, thrust, upswing, spin, heavy horizontal, kicks, chop, chains, dash thrust, sky dash, jump crash, energy kick, wave and burst, earthquake, meteor shower, four beams, rainbow guard and an ultimate chain. She **parries** about 9 hits in 10 and reflects every projectile back at you. Beams, summons and stuns (earthquake) get through. She **heals** to full in about 6 s if you leave her alone, and bursts you away when you are too aggressive in melee. Defeating her unlocks Stage 3 and makes Perry playable. Moonlit Sanctum is now a normal wave level.
- **Stage 3: Changeling (levels 13 to 20).** The 8 maps of the Changeling game as Mera levels, with ladders and a third page on the level select. All Changeling enemies are in: grunt, mud revenant, rat king, archer, and the Warlord (3 phases, the final boss), plus the knight, ranger, weaver and mage as enemies.
- **Face summons.** Knight, ranger, weaver, mage and Perry are summonable allies. Their enemy versions drop a card of themselves. The **ranger ally builds platforms and ladders** to reach flying enemies first, at heights Mera can jump to.
- **Ladders and platforms.** Up grabs a ladder, Up / Down climb, sideways lets go. Built platforms are one-way and timed.
- **Chests.** Stand on a shut chest and press A (Z on the keyboard); an "A: OPEN" prompt shows. Pipes, enemy-portrait match-3 (6x6, 300 points, faster, more chains) or stop the needle.
- **Perry's controls.** Y is her spin attack. L1 is only the push kick and R1 only recover, so she keeps every attack button. Items are on the right stick: flick up for a health potion, down for a mana potion, left or right (or click) to summon. L3 drinks mana. Her pause-menu controls list is her own.
- **Menus.** A large MERA | PERRY toggle on the title screen. The controls list and the shop use large text with a few entries per page and follow the selected character. A yellow arrow and CONTINUE mark the end of level 6.
- **Stage 2 is harder.** Its creatures have twice the size, HP and walking speed and four times the attack rate of stage 1. Mera's size cap is 6x.
- **Pause.** The phone's volume buttons no longer pause. The Android pad has a PAUSE button (and the L3 button); Start pauses on a gamepad. Music and sound effects keep playing while a puzzle or the pause menu is open.

## v0.14.0-playable (2026-11-02)
Windows and Android. Linux is not attached. `SHA256SUMS.txt` covers both files. Built and published by GitHub Actions.
- Windows: Mera_Playable_v0.14.0_Windows.exe
- Android: Mera_Playable_v0.14.0_Android.apk
- **Perry is playable** once Stage 2 is cleared. X (the A key) on the level select switches between Mera and Perry. Perry has her Perry Riposte moves, parry and block, an HP bar (50, Bone Powder raises it to 200), and her 26 unlocks on two Perry shop pages at the original prices, paid in gold (scroll 15 + 10 x level, mutagen 25 + 15 x level). Controls: `docs/CONTROLS.md`.
- **Puzzle chests.** Keys are gone. Touching a shut chest opens one of three puzzles: connect the pipes, a match-3 of enemy portraits, or stop the needle. Win to open the chest; lose and it stays shut to try again.
- **Tests.** 599 pass, 0 fail.

## v0.13.0-playable (2026-11-02)
Windows and Android. Linux is not attached. `SHA256SUMS.txt` covers both files. Built and published by GitHub Actions.
- Windows: Mera_Playable_v0.13.0_Windows.exe
- Android: Mera_Playable_v0.13.0_Android.apk
- **Stage 2: The Island.** Beating the Cavern Dragon now shows "Stage 2: The Island is open" and unlocks five new levels made from Perry Riposte's maps and music (`xenodorian/BibooSGBA`): Mossy Falls, Sunstone Canyon, Sunset Shore, Mire Wood and Moonlit Sanctum (`tools/build_stage2.py`).
- **Perry is the final boss.** She waits at the end of Moonlit Sanctum, opens with a taunt and uses her own moves in turn: energy wave, meteor shower, sky dash, dash, slash, push kick, thrust, upswing, heavy kick, spin, jumping crash and the heavy chop. She backs off to make room for her ranged moves. Beating her shows "You Defeated Perry!", pays 100 gold and returns to the title.
- **Stage 2 bosses:** Club Ogre (Mossy Falls), the Fire Demon (Sunstone Canyon), Mirror Max (Sunset Shore) and Percy (Mire Wood). The exit opens when the waves are done and the boss is down.
- **New enemies, all frame-animated.** From Perry Riposte: goblin, orc, fire mage, club ogre, Mirror Max, Percy and Perry (`tools/build_perry.py`). From free packs: Luiz Melo's fire worm, bat, slime, mimic, rat and dark wizard (CC0), and chierit's frost guardian and demon (CC-BY 4.0). Perry Riposte's code-puppeted still images were left out on purpose.
- **Enemy AI options** (opt-in per enemy in `Roster.DEFS`): `"pick": "cycle"` takes turns through every attack in range, `"pick": "order"` goes through them in order and backs off when the next one needs room, `"hurt"` and `"death"` play the creature's own animations, and shots can be scaled (`shot_k`) and sized from their visible pixels (`shot_tight`). The Stage 1 enemies behave as before.
- **Level select pages.** Stage 1 and Stage 2 each have a page; Left and Right move through all eleven levels. After the dragon the menu opens on Stage 2.
- **Credits** list Perry Riposte, Luiz Melo's new packs and chierit's bosses.
- **Tests.** 538 pass, 0 fail. Every new enemy plays all of its animations, hurts Mera, telegraphs every attack and never scales.

## v0.12.5-playable (2026-11-01)
Windows and Android. Linux is not attached. `SHA256SUMS.txt` covers both files. Built and published by GitHub Actions.
- Windows: Mera_Playable_v0.12.5_Windows.exe
- Android: Mera_Playable_v0.12.5_Android.apk
- **Chest coins are worth 3 gold each** (`Tuning.CHEST_COIN_GOLD`). A coin from a broken object is still worth 1.
- **L3 on the Android pad.** A round L3 button sits in the middle of the on-screen d-pad and drinks a mana potion, so a player without a controller can use them.

## v0.12.4-playable (2026-11-01)
Windows and Android. Linux is not attached. `SHA256SUMS.txt` covers both files. Built and published by GitHub Actions.
- Windows: Mera_Playable_v0.12.4_Windows.exe
- Android: Mera_Playable_v0.12.4_Android.apk
- **The Dragon's Lair exit opens when the dragon dies.** The exit rule asked "is this level in the wave list?" before "does it have a boss?", so the boss-only Lair was treated like the knight stage and stayed locked. The boss check now comes first.
- **The flying eye (`lm_eye`) can hit Mera.** Its melee box reached about 67 px while it parked 220 px away and 260 px up, so it never touched her. Both attacks are now swoops, like the other flyers.
- **No more negative hit boxes.** `lm_goblin`'s second attack has frames that lie wholly behind its pivot; they now give an empty box instead of an inverted one (60 engine errors per test run).
- **Kenney is on the in-game credits screen** (his sound effects were already credited in `docs/CREDITS.md`).
- **Tests.** The suite is clean: 489 pass, 0 fail, and it runs to the end (it used to stop with a script error, then with a crash, after about 290 checks).

## v0.12.3-playable (2026-11-01)
Windows and Android. Linux is not attached. `SHA256SUMS.txt` covers both files. Built and published by GitHub Actions.
- Windows: Mera_Playable_v0.12.3_Windows.exe
- Android: Mera_Playable_v0.12.3_Android.apk
- **GitHub builds the releases.** `.github/workflows/build-release.yml` builds the exe and the signed APK and publishes the release.
- **Everything is in the repo.** All art, audio and source packs, and the Android signing key, are ordinary files in this repo (Git LFS). Nothing is private.
- **Cemetery ground objects.** The near gravestones, bushes and trees now stand on Mera's feet line (`tools/build_levels.py`, baseline row 212) instead of floating about 55 px above it.

## v0.12.2-playable (2026-11-01)
Windows and Android. Linux is not attached. `SHA256SUMS.txt` covers both files. (Version 0.12.1 was built but never published; its changes are in this release.)
- Windows: Mera_Playable_v0.12.2_Windows.exe
- Android: Mera_Playable_v0.12.2_Android.apk
- **Keys and locked chests.** Some enemy deaths drop a key on their fury orb, with a 25 % chance. Only one key exists at a time, and a new one drops only after the last is used. Keys drop only on levels with chests. Touching a chest with the key uses it: a floating key plays, then 3 to 5 coins and 1 to 3 other items pop out. Chests cannot be broken without a key. The key shows as KEY in the HUD while held.
- **Level clear gold.** The first clear of a level pays 15 gold, and each clear after that pays 5.
- **Dragon victory.** Killing the Lair dragon clears the stage (unlock and clear gold), shows "You Defeated the Cavern Dragon!", then returns to the title screen.
- **Nothing despawns for distance.** Enemies and Blue Knights stay until they are beaten, so running past them no longer clears a stage. The replacement knight is gone too.
- **Two cracked walls per stage map**, each hiding a summon card.
- **Shop page 2 (Left / Right to switch).** Beam at the end of a combo, earthquake, super earthquake (full rage), rear explosion (X+Y), Fury mode (L2+R2) and homing shots are bought there. They start locked. Summon time goes 30 s, then 60, 90 and 120 s, bought in order. Price values are placeholders to tune.
- **Homing shots.** Quick fire bolts bend toward the nearest enemy in range once bought.
- **Summons stay 30 s** by default.
- **The dancer runs back.** When she is about to leave the view she runs to Mera and dances again.
- **The dragon pays 100 gold** on top of the clear gold.
- **Wave cap.** A stage spawns every wave it has. The old limit of five alive anywhere is gone.
- **Cemetery knights.** Three Fire Knights stand at 25, 50 and 75 % of the map. A death refills that point until five have spawned.
- **Super earthquake needs the earthquake.** The shop refuses it without the earthquake and takes no gold.
- **Homing fireballs.** Rear-explosion fireballs steer like the bolts do, and a homing shot's hit box follows its heading.
- **Victory card text** uses the game's pixel font, and the dragon kill marks the stage cleared once.
- **No summon cards on the maps.** Cards come only from breaking objects and chests.
- **Cemetery.** The far graves layer is lowered to the ground. The near gravestones still sit about 4 native px above the grass; fixing them needs the level art rebuilt in `mera-assets`.

## v0.12.0-playable (2026-11-01)
Windows and Android. Linux is not attached. `SHA256SUMS.txt` covers both files.
- Windows: https://github.com/xenodorian/mera-the-baby-giant/releases/download/v0.12.0-playable/Mera_Playable_v0.12.0_Windows.exe
- Android: https://github.com/xenodorian/mera-the-baby-giant/releases/download/v0.12.0-playable/Mera_Playable_v0.12.0_Android.apk
- **Down+Y is the earthquake.** Holding Down and pressing Y starts it, including pressing them on the same frame. It no longer requires the crouch pose to already be playing, which was turning the chord into a quick fire.
- **The dragon has his own stage.** Infernal Caverns is the demon road and opens when it is clear. Dragon's Lair is stage 6, a short lava arena, and he is the only enemy. The gate stays shut until he falls.
- **The brawler runs.** She closes on the nearest enemy at a run. The pack has no run sprites, so the walk cycle plays at 2.2×. With the screen empty she holds the right side, 200 to 400 px in from the edge, and does not leave.
- **R2 is lightning.** It strikes every enemy on screen, one after another. **L2+R2 is Fury.** She cannot be hit during Fury. In Fury, R2 still takes off and lands.
- **Stages 2 onward are locked.** Stage 1 is open. A stage opens when the one before it is cleared, or when a 200 gold stage key is bought. A new stage added later stays locked the same way. Reset locks them again. Same signing key as v0.10.0. Android `versionCode` 38.

## v0.11.7-playable (2026-10-31)
Windows and Android. Linux is not attached. `SHA256SUMS.txt` covers both files.
- Windows: https://github.com/xenodorian/mera-the-baby-giant/releases/download/v0.11.7-playable/Mera_Playable_v0.11.7_Windows.exe
- Android: https://github.com/xenodorian/mera-the-baby-giant/releases/download/v0.11.7-playable/Mera_Playable_v0.11.7_Android.apk
- **Sunlit Country has a new song.** Flowerbed Fields, a CC0 chiptune by Zane Little Music, replaces "I am not clumsy".
- **Map order:** Sunlit Country, Misty Woods, Moonlit Town, Moonlit Cemetery, Infernal Caverns. Each map keeps its own enemies. The cemetery is still the knight fight, and the dragon is still the last map.
- **The size pips match the cap.** The default cap is 3. Buying size in the shop adds pips, up to 9. It no longer draws six empty boxes.
- **One hit breaks a destructible**, except the cracked wall, which still takes a hit per blow.
- **A slide takes the loot.** Down+A breaks every destructible she passes through, except a cracked wall, and the coin, potion, mana, or card is collected as she goes through it.
- **Both bubbles vacuum the screen.** The full bubble and the small crouch bubble pull every item on screen into her. Same signing key as v0.10.0. Android `versionCode` 36.

## v0.11.5-playable (2026-10-31)
Windows and Android. Linux is not attached. `SHA256SUMS.txt` covers both files.
- Windows: https://github.com/xenodorian/mera-the-baby-giant/releases/download/v0.11.5-playable/Mera_Playable_v0.11.5_Windows.exe
- Android: https://github.com/xenodorian/mera-the-baby-giant/releases/download/v0.11.5-playable/Mera_Playable_v0.11.5_Android.apk
- **Goblin hits for 1.** His heavy swing was 2, so the small bubble (which stops 1) still let a point through. Both swings are 1 now, and the small bubble stops them.
- **Summons last 60 seconds.** The dancer still only dances for the first 5.
- **Potions drink themselves when you need them.** A health potion grows Mera on pickup if she is under her size cap, otherwise it is stored. A mana potion fills the bar on pickup if it is short, otherwise it is stored. Breakables keep the 40% gold, 25% health, 25% mana, 10% card rolls even when the bar and the slots are full. Same signing key as v0.10.0. Android `versionCode` 34.

## v0.11.4-playable (2026-10-31)
Windows and Android. Linux is not attached. `SHA256SUMS.txt` covers both files.
- Windows: https://github.com/xenodorian/mera-the-baby-giant/releases/download/v0.11.4-playable/Mera_Playable_v0.11.4_Windows.exe
- Android: https://github.com/xenodorian/mera-the-baby-giant/releases/download/v0.11.4-playable/Mera_Playable_v0.11.4_Android.apk
- **Summon cards show the character, large.** The priestess and the ranger were the whole sprite sheet, so they drew as a speck in the middle of the card. The portrait is the character only.
- **Enemies can touch the dancing girl.** Reaching her no longer plays a missing animation or a frame past the end of the clip, which was closing the game. She has no hurtbox, so a swing cannot land on her.
- **Pause has Controls.** It lists the pad and the keyboard. A, B, or Start goes back to the pause menu. Same signing key as v0.10.0. Android `versionCode` 33.

## v0.11.3-playable (2026-10-31)
Windows and Android. Linux is not attached. `SHA256SUMS.txt` covers both files.
- Windows: https://github.com/xenodorian/mera-the-baby-giant/releases/download/v0.11.3-playable/Mera_Playable_v0.11.3_Windows.exe
- Android: https://github.com/xenodorian/mera-the-baby-giant/releases/download/v0.11.3-playable/Mera_Playable_v0.11.3_Android.apk
- **Back to title returns to the title screen.** It was closing the game: the scene changed immediately, then the pause menu used the viewport it had just left. Restart level is deferred the same way. Same signing key as v0.10.0. Android `versionCode` 32.

## v0.11.2-playable (2026-10-31)
Windows and Android. Linux is not attached. `SHA256SUMS.txt` covers both files.
- Windows: https://github.com/xenodorian/mera-the-baby-giant/releases/download/v0.11.2-playable/Mera_Playable_v0.11.2_Windows.exe
- Android: https://github.com/xenodorian/mera-the-baby-giant/releases/download/v0.11.2-playable/Mera_Playable_v0.11.2_Android.apk
- **Heal poses play at one drawing per rendered frame.** That is the potion, the barrier, lightning, Up+Y, the pulse, and the vertical beam. Up+Y bolts leave on frame 6, about 100 ms after the press, instead of 360 ms. The potion still grows her on frame 7. Same signing key as v0.10.0. Android `versionCode` 31.

## v0.11.1-playable (2026-10-31)
Windows and Android. Linux is not attached. `SHA256SUMS.txt` covers both files.
- Windows: https://github.com/xenodorian/mera-the-baby-giant/releases/download/v0.11.1-playable/Mera_Playable_v0.11.1_Windows.exe
- Android: https://github.com/xenodorian/mera-the-baby-giant/releases/download/v0.11.1-playable/Mera_Playable_v0.11.1_Android.apk
- **Ogre damage is back to the old hits** (2 with the club, 1 unarmed). HP is 20. He still draws at 10x. Each attack is two swings back to back, then 5 seconds before the next pair. Same signing key as v0.10.0. Android `versionCode` 30.

## v0.11.0-playable (2026-10-31)
Windows and Android. Linux is not attached. `SHA256SUMS.txt` covers both files.
- Windows: https://github.com/xenodorian/mera-the-baby-giant/releases/download/v0.11.0-playable/Mera_Playable_v0.11.0_Windows.exe
- Android: https://github.com/xenodorian/mera-the-baby-giant/releases/download/v0.11.0-playable/Mera_Playable_v0.11.0_Android.apk
- **Shop and reset** on the title screen. Gold buys more health-potion slots, mana-potion slots, card slots, a single summon card, a bigger fury bar, a bigger mana bar, and Mera's size cap (starts at 3x, up to 9x). Reset clears gold, items, and upgrades.
- **Drops.** Enemies drop only fury orbs. Crates, urns, candles, chests, barrels, and cracked walls drop one item: 40% gold, 25% health potion, 25% mana potion, 10% summon card. Nothing is left lying on the map. If both potion stacks are full, the drop is always gold. You can hold 5 of each potion and 3 cards until the shop raises those caps.
- **Summons stay** when they leave the screen. They fade out only when their time is up, or when they die. The brawler chases the nearest enemy instead of running right.
- **The ogre is doubled**: drawn at 10x, 36 HP, hits for 4 (2 unarmed).
- **Walls and closed doors block** Mera, enemies, and allies until the wall breaks or the door rises.
- **Cards** are baked portraits, so the white box does not come back. The animation gallery is not bound to any key or button. Drink a mana potion with E or left-stick click. Same signing key as v0.10.0. Android `versionCode` 29.

## v0.10.6-playable (2026-10-31)
Windows and Android. Linux is not attached. `SHA256SUMS.txt` covers both files.
- Windows: https://github.com/xenodorian/mera-the-baby-giant/releases/download/v0.10.6-playable/Mera_Playable_v0.10.6_Windows.exe
- Android: https://github.com/xenodorian/mera-the-baby-giant/releases/download/v0.10.6-playable/Mera_Playable_v0.10.6_Android.apk
- **Menus sit in the middle of a wide screen.** Level select, the summon picker, pause, Game Over and level clear used a fixed 1920×1080, so a wider window left a black or undimmed strip on the right. The picture now fills the screen and those panels are centered.
- **Pause is a menu.** Continue, Restart level, Back to title, Quit game. Up / Down to choose, A to confirm, B or Start to continue.
- **Ally cards show the character.** The held-card icons, the summon cards and the cards on the ground are cropped to the body, so the big empty sheet is not drawn as a blank square. Same signing key as v0.10.0. Android `versionCode` 28.

## v0.10.5-playable (2026-10-31)
Windows and Android. Linux is not attached. `SHA256SUMS.txt` covers both files.
- Windows: https://github.com/xenodorian/mera-the-baby-giant/releases/download/v0.10.5-playable/Mera_Playable_v0.10.5_Windows.exe
- Android: https://github.com/xenodorian/mera-the-baby-giant/releases/download/v0.10.5-playable/Mera_Playable_v0.10.5_Android.apk
- **Up + Y bolts are twice as big** as a quick fire. The raised orb stays the bolt's red-orange, back at the old sphere's size. Same 15 mana, same three directions. Same signing key as v0.10.0. Android `versionCode` 27.

## v0.10.4-playable (2026-10-31)
Windows and Android. Linux is not attached. `SHA256SUMS.txt` covers both files.
- Windows: https://github.com/xenodorian/mera-the-baby-giant/releases/download/v0.10.4-playable/Mera_Playable_v0.10.4_Windows.exe
- Android: https://github.com/xenodorian/mera-the-baby-giant/releases/download/v0.10.4-playable/Mera_Playable_v0.10.4_Android.apk
- **Up + Y** raises an orb in the bolt's colors, larger than the old cyan one, and fires three bolts: straight up and both upward diagonals. It costs 15 mana, three times a quick fire.
- **Sunlit Country**, a fifth level painted from the day-platformer tileset: a solid grass floor, dirt platforms, trees and bushes. You can land on the platform tops, and on the tree canopies and bushes where the pixels actually are. Flowers are not platforms. Each of the five levels loops a CC0 chiptune from HydroGene's 8-bit pack. Same signing key as v0.10.0. Android `versionCode` 26.

## v0.10.3-playable (2026-10-31)
Windows and Android. Linux is not attached. `SHA256SUMS.txt` covers both files.
- Windows: https://github.com/xenodorian/mera-the-baby-giant/releases/download/v0.10.3-playable/Mera_Playable_v0.10.3_Windows.exe
- Android: https://github.com/xenodorian/mera-the-baby-giant/releases/download/v0.10.3-playable/Mera_Playable_v0.10.3_Android.apk
- **The four built levels are back.** Level select again: Moonlit Cemetery, Misty Woods, Moonlit Town, Infernal Caverns. The generated tileset maps are not used. Potions, cards, mana, rage and size still carry between levels. A death still returns size to 2x. Same signing key as v0.10.0. Android `versionCode` 24.

## v0.10.2-playable (2026-10-31)
Windows and Android. Linux is not attached. `SHA256SUMS.txt` covers both files.
- Windows: https://github.com/xenodorian/mera-the-baby-giant/releases/download/v0.10.2-playable/Mera_Playable_v0.10.2_Windows.exe
- Android: https://github.com/xenodorian/mera-the-baby-giant/releases/download/v0.10.2-playable/Mera_Playable_v0.10.2_Android.apk
- **Touch pad matches the mockup.** Same sizes and positions as the preview image, in grayscale. The screen stretches to the phone edges so the pad sits where that picture sits.
- **Run maps.** The floor is a solid band and it starts off the left edge of the camera, so the opening view is not a hole. Each run picks a tileset and a layout from a saved seed, so it is not the same first map every time. Same signing key as v0.10.0. Android `versionCode` 23.

## v0.10.1-playable (2026-10-31)
Windows and Android. Linux is not attached. `SHA256SUMS.txt` covers both files.
- Windows: https://github.com/xenodorian/mera-the-baby-giant/releases/download/v0.10.1-playable/Mera_Playable_v0.10.1_Windows.exe
- Android: https://github.com/xenodorian/mera-the-baby-giant/releases/download/v0.10.1-playable/Mera_Playable_v0.10.1_Android.apk
- **Android touch controls.** A grayscale pad is on screen unless a gamepad is connected, then it fades out. Left is a diamond D-pad with L2 stacked on L1. Right is the Xbox diamond (Y, B, A, X) in gray, with R2 stacked on R1. There is no Start button. The phone's volume buttons pause the game and open the controls.
- Android `versionCode` 22, `versionName` 0.10.1. Same signing key as v0.10.0, so it updates in place.

## v0.10.0-playable (2026-10-31)
Windows and Android. Linux is not attached. `SHA256SUMS.txt` covers both files.
- Windows: https://github.com/xenodorian/mera-the-baby-giant/releases/download/v0.10.0-playable/Mera_Playable_v0.10.0_Windows.exe
- Android: https://github.com/xenodorian/mera-the-baby-giant/releases/download/v0.10.0-playable/Mera_Playable_v0.10.0_Android.apk
- **No level select.** The run is an endless sequence of maps built from the unused Ansimuz tilesets.
- **Stage 1 has 3 enemies.** Each cleared stage adds one enemy to the next map, grants one life, and saves the run (items, upgrades, size, the new life, the next stage).
- **A death with a life left** spends it, returns Mera to 2x, keeps items and upgrades, and restarts the same map. **A death with no lives deletes the save.**
- New CC0 monsters. LuizMelo: goblin 6 HP, mushroom 7, skeleton 8, flying eye 5. Stealthix: zombie 6, skeleton 4, witch 9. A normal attack costs 1. A second attack costs 2.
- Android `versionCode` 21, `versionName` 0.10.0, package `com.merakintsugi.mera`. The v0.9.0 signing key was not in this checkout, so this APK is a new signature. Uninstall the old app before installing it. Later APKs use the key kept in the private assets repo.

## v0.9.9-playable (2026-10-31)
Windows build only. Linux and Android are not attached. `SHA256SUMS.txt` covers the exe.
- Download: https://github.com/xenodorian/mera-the-baby-giant/releases/download/v0.9.9-playable/Mera_Playable_v0.9.9_Windows.exe
- **The run is not wiped.** Potions, ally cards, mana, rage, max mana and max rage stay across levels, deaths, the level select, and quitting the game. It is saved on this computer.
- **A death puts Mera back at 2x.** Clearing a level keeps her current size.
- Android `versionCode` 20, `versionName` 0.9.9 (APK not published).

## v0.9.8-playable (2026-10-31)
Windows build only. Linux and Android are not attached. `SHA256SUMS.txt` covers the exe.
- Download: https://github.com/xenodorian/mera-the-baby-giant/releases/download/v0.9.8-playable/Mera_Playable_v0.9.8_Windows.exe
- **Clearing a level keeps the run.** Potions, ally cards, size, mana, rage, max mana and max rage come with you. Dying retries that level with what you had when you entered it. Going back to the level select starts over.
- Android `versionCode` 19, `versionName` 0.9.8 (APK not published).

## v0.9.7-playable (2026-10-31)
Windows build only. Linux and Android are not attached. `SHA256SUMS.txt` covers the exe.
- Download: https://github.com/xenodorian/mera-the-baby-giant/releases/download/v0.9.7-playable/Mera_Playable_v0.9.7_Windows.exe
- **Every enemy chases and attacks Mera.** The brawler no longer pulls them off her.
- **While the Dancing Girl is dancing, every enemy, bosses included, runs to her and jumps.** They go back to Mera when the dance ends.
- **Three rage attacks, each costs 100:**
  - **R2** — Fury for 12 s.
  - **L2+R2** — lightning. Does not empty a raised meter.
  - **L1+R1+L2+R2** — freeze slash. Marks up to 9 enemies; cut each for 3. Does not start Fury.
- Android `versionCode` 18, `versionName` 0.9.7 (APK not published).

## v0.9.6-playable (2026-10-31)
Windows build only. Linux and Android are not attached. `SHA256SUMS.txt` covers the exe.
- Download: https://github.com/xenodorian/mera-the-baby-giant/releases/download/v0.9.6-playable/Mera_Playable_v0.9.6_Windows.exe
- Every summon lasts **20 seconds**.
- **Brawler Girl** lands in front of Mera and runs right until she leaves. She stops only to fight, or when a wall or a closed door is in front of her. Non-boss enemies chase her. Bosses still come for Mera.
- **Dancing Girl** walks out in front of Mera, stops, and dances for **5 seconds**. Then she waits out the rest of the 20.
- **Water Priestess** heals Mera to 6x when she arrives, and once more just before she leaves.
- **L1 inside either bubble drinks a potion and the bubble stays up.** Every other button still drops the bubble and does that move.
- **Summon picker:** portraits are cropped to the character. The blank white sheet is gone.
- **L2 alone is the full bubble.** It is not a lightning tap.
- **L2+R2 drops lightning** (needs 100 rage, spends the bar). R2 while the bubble is up drops the strike and the bubble stays.
- **R2 alone starts Fury**, and Fury spends **100 rage** only. A raised meter keeps the rest. The red bar during Fury is the 12 s timer.
- **Drinking a potion is four times as fast.** The heal plays at 4×.
- **Any projectile damages objects:** bolts, fireballs, ranger arrows, enemy shots, and the dragon's bolts.
- Android `versionCode` 17, `versionName` 0.9.6 (APK not published).

## v0.9.5-playable (2026-10-31)
Windows build only. Linux and Android are not attached. `SHA256SUMS.txt` covers the exe.
- Download: https://github.com/xenodorian/mera-the-baby-giant/releases/download/v0.9.5-playable/Mera_Playable_v0.9.5_Windows.exe
- Every level now ends. The exit stays shut until that level's fight is over, then the gate at the right edge clears it.
- **Moonlit Cemetery** no longer sends Fire Knights forever. Five of them, then the gate opens ("SLAY THE KNIGHT" until the last one and his Blue Knights are dead).
- **Misty Woods** and **Moonlit Town** stop calling enemies once their waves are done and the field is clear ("CLEAR THE ROAD").
- **Infernal Caverns** is unchanged: the gate stays shut until the dragon falls. Clearing the last level returns to the level select instead of wrapping back to the cemetery.
- Android `versionCode` 16, `versionName` 0.9.5 (APK not published).

## v0.9.4-playable (2026-10-31)
Windows build only. Linux and Android are not attached. `SHA256SUMS.txt` covers the exe.
- Download: https://github.com/xenodorian/mera-the-baby-giant/releases/download/v0.9.4-playable/Mera_Playable_v0.9.4_Windows.exe
- The resource formerly called stamina is now **mana**. Same bar, same costs. Max mana potions cap at **200**.
- **Full bubble** stops all damage. **Small bubble** subtracts 1 from a hit (a hit of 1 is stopped; a hit of 3 costs 2 size) and does not knock her down.
- The small bubble lasts **3 seconds**. A dial around it empties, then the bubble drops even if she stays crouched. Crouch again for a new one.
- Any button while either bubble is up drops it immediately and does that move.
- A defeated enemy drops one thing: rage, a green potion, a blue mana potion, +5 max mana, or +5 max rage (cap 200). The two meter upgrades are the rare drops.
- Android `versionCode` 15, `versionName` 0.9.4 (APK not published).

## v0.9.3-playable (2026-10-31)
Windows build only. Linux and Android are not attached. `SHA256SUMS.txt` covers the exe.
- Download: https://github.com/xenodorian/mera-the-baby-giant/releases/download/v0.9.3-playable/Mera_Playable_v0.9.3_Windows.exe
- **Parry knockback** is a set distance, not a long shove. A timed full-bubble parry slides the attacker **400 px** and stuns them for **2 s**. A timed crouch-bubble parry slides them **200 px** and stuns them for **1 s**. Holding the full bubble, after the parry window, slides them **200 px** and does not stun. Bosses stay put.
- Android `versionCode` 14, `versionName` 0.9.3 (APK not published).

## v0.9.2-playable (2026-10-31)
Windows build only. Linux and Android are not attached (the release keystore is not in this checkout). `SHA256SUMS.txt` covers the exe.
- Download: https://github.com/xenodorian/mera-the-baby-giant/releases/download/v0.9.2-playable/Mera_Playable_v0.9.2_Windows.exe
- **Crouch bubble:** holding Down raises a small barrier for free (no stamina). It is smaller than the L2 bubble (radius 32 art px, around the crouch, versus ~46 for the full barrier).
- A crouch started within 150 ms of a hit **parries** like L2: no damage, the attacker is staggered and knocked back, projectiles fly back, and the counter window (hits ×2 for 0.9 s) opens.
- Holding the crouch past that window **cuts the damage by 75%** (a quarter gets through, and four hits of 1 drop one size). She stays crouched. It does not knock her down.
- Android `versionCode` 13, `versionName` 0.9.2 (APK not published).

## v0.9.1-playable (2026-10-31)
Windows build only, published as a full release (not a pre-release). Linux and Android are not attached (the release keystore is not in this checkout). `SHA256SUMS.txt` covers the exe.
- Download: https://github.com/xenodorian/mera-the-baby-giant/releases/download/v0.9.1-playable/Mera_Playable_v0.9.1_Windows.exe
- **Rising slash** (t108u): the windup plays at 4× (every frame kept). The rise is 2× faster (`RSLASH_VY` -760, was -380) over the same frames, so she goes about twice as high.
- **Pause** (t108u): Start / Enter / F1 freezes gameplay and opens the controls overlay. Start again resumes. After Game Over it still restarts. The ally picker is unchanged.
- **Swing parry** (t103u): X (`atk1` or `jatk1`) reflects an enemy projectile, including a dragon bolt, when the hitbox meets it within 150 ms of going live. The shot flies at its shooter, or the nearest enemy, and damages them.
- **Melee parry** (t103u): an L2 parry still staggers and opens the counter, and now also knocks the attacker back hard (bosses stay put).
- **Projectile clashes:** a player shot and an enemy shot both explode. The combo beam and the vertical beam destroy enemy projectiles.
- Carried from the merged Y-chain branch: Y follow-ups, YYYY beam, YYY+L2 pulse, YYY+X vertical beam, Up+Y vertical quick fire, air bubble, two monsters from behind on levels 2–4, and the `mark_slash.gd` export fix.
- Android `versionCode` 12, `versionName` 0.9.1 (APK not published).
- Tests: **406 pass, 0 fail**.

## v0.9.0-playable (2026-10-31)
First release from the new **public** repo. Pre-release with Windows, Linux and Android (ARM) builds, plus `SHA256SUMS.txt`.
- **In-game updater** (`docs/UPDATER.md`):
  - the title menu checks the public GitHub releases at launch (no token) and shows a banner when a newer build exists;
  - **CHECK FOR UPDATES** downloads it, verifies its size and SHA-256 against the release's `SHA256SUMS.txt`, and installs it;
  - Windows/Linux: a helper swaps the exe after the game exits and relaunches it;
  - Android: opens the system installer, signed with the same key, so it updates in place;
  - no network or other errors only show a message.
- **Credits screen** on the title menu (bottom row → CREDITS): every pack author with license and link (chierit CC-BY 4.0 for Fire Knight, Water Priestess, Leaf Ranger and Minotaur; ansimuz; Merakintsugi; Kenney; Pixel Frog; Jimmy D. Journey; Reactorcore; rubberduck; vk) and Godot's MIT notice (godotengine.org/license). A selects an entry and opens its page.
- The title menu shows the build version (bottom right). `project.godot` now holds `application/config/version`; the Android version code is 11.
- **Marked slash** (other agent's PR, carried over): L1+R1+L2+R2 (keyboard Q+W+1+2) with Fury on or a full meter freezes the world for up to 8 s and marks up to 9 enemies 1–9. The matching key, numpad, right-stick flick, swipe or tap cuts each for a flat 3. The numpad is the right stick.
- Fix: the dragon never reuses a lob spot in a phase, and cramped sides spread near/far/middle (fixes a flaky 12x test).
- Repo: code and docs are public at `xenodorian/mera-the-baby-giant`; the art packs live in the private `mera-assets` submodule; the old history is archived privately. See `docs/WORKFLOW.md`.
- Tests: **360 pass, 0 fail**, plus `tools/updater_e2e.sh` (real Linux export: bad checksum refused, swap + relaunch, offline).

## v0.8.2-playable (2026-10-31)
Dragon bolt fix (user feedback t91u). Pre-release with Windows, Linux and Android (ARM) builds.
- **Bolts no longer fly backwards.** The ansimuz fireball art faces **left**: blunt round head on the left, flame trail on the right. The bolt used to rotate it as if it faced right. Now it mirrors the art (`flip_h`), rotates it to the velocity, and uses `flip_v` when flying left so the flame curl stays on top. The blunt head leads and the flame trails for the whole arc (`dragon_bolt.gd` `_orient()`, `NATIVE_HEAD`).
- **Horizontal launch out of the mouth.**
  - He faces Mera and spits from his mouth (the open-mouth spit frame; mouth measured on the art, scaled and mirrored), with no upward leap from his head.
  - The bolt leaves horizontally (vy = 0) and gravity curves it down onto the target. The arc is re-solved: flight time = √(2·drop/G), vx = dx/time.
  - Lob spots keep Mera at least mouth reach + 160 px in front of him; at large sizes they spread across the remaining room (he may now show about 80 % of his body at the screen edge).
- Tests: **336 pass, 0 fail**. New checks:
  - the fireball art faces left;
  - the blunt head points along the velocity at launch, apex and descent (a real lob and horizontal shots, both directions);
  - every bolt spawns at the mouth, below the head top;
  - launch vy ≈ 0 and toward Mera;
  - every bolt ends within the aim spread of Mera;
  - at 3x the lobs span ≥ 400 px, from both sides.

## v0.8.1-playable (2026-10-31)
Infernal Dragon flight fix. Pre-release with Windows, Linux and Android (ARM) builds.

### Dragon flight
- **Wing loop:** while flying he plays a new looping **`fly`** animation. These are the 4 frames the user picked from the ansimuz breath frames, in their order (breath 1, 5, 4, 5), at **11 fps**. They use the plume-free copies, so there's no fire at all, including the small fireball in breath frame 4. This replaces the old trick of playing the idle frames 2.2x faster. The bob is snappier: 26 px at 1.6 Hz.
- **He flies around the map between lobs.** In each phase (12x, 9x, 6x, 3x) he flies to a new spot before each of the 5 bolts:
  - the spots are short, mid and long from Mera, in front of her and behind (he crosses over her), at heights of 250–470 px, in a new order every phase;
  - he glides there in 0.8 s, gives the red tell, then lobs one bolt on the `spit` frames;
  - he stays inside the walls and mostly on screen: the bigger he is, the closer he stays to the screen centre;
  - each lob's arc is solved for its distance, with a flight time of 0.8 s + 1 s per 1000 px (0.85–1.6 s). The first bolt is aimed at Mera; the others land within ±140 px of her (was ±220).
- **Unchanged:** each phase runs once per threshold; any bolt hit gives +3 sizes, once per phase; he always lands afterwards (now wherever he is); the ground fire breath keeps its plume.

### Dragon volley: no breath plume
- The ansimuz breath frames have the fire plume drawn in, and the volley played them, so every lobbed bolt came out with a full breath. The volley now uses **`spit`** frames: copies of the breath frames with the plume's 3 colours made transparent (`tools/build_dragon_spit.py`; the originals are untouched). A small muzzle spark marks each launch. The ground fire breath attack is unchanged (separate code path).

### Tests
- **331 pass, 0 fail** (`--fixed-fps 60`). New checks:
  - the fly loop's frames and order, and no fire in it;
  - the volley never shows `breath` or the idle frames, and no plume pixel in any frame shown;
  - 5 lobs from at least 3 distinct spots, with distances spread over at least 400 px, from both sides of Mera;
  - on screen and inside the walls the whole phase;
  - flight time grows with distance;
  - the ground breath keeps its plume.

## v0.8-playable (2026-10-31)
Stage S4 of `docs/WORKFLOW.md`. Pre-release with **Windows, Linux and Android (ARM) builds**. From now on every version ships a Windows `.exe` **and** an Android APK.

### Impact pass
- **Hit-stop** on every landed hit (45 ms normal, 80 ms heavy, 100 ms kill, 120 ms parry, capped at 120 ms; `HitStop` autoload). It restores `Engine.time_scale` per physics tick, and Mera's input clock keeps real time, so combo windows are unchanged.
- **Sparks + flash** on every hit (props too); **SFX variance**: random take + ±8 % pitch on impacts.
- **Shatter/debris sim** (`scripts/game/debris.gd`, pure GDScript, one draw call, works on Compatibility): props and dead enemies break into textured shards that fly, spin, bounce and fade.
- **Gore** (CC0 Reactorcore gibs + blood); undead burst into bones, ghosts and flame enemies into glowing mist.

### Breakables, barrels, chandeliers (levels 2-4; level 1 untouched)
- Candles (1 hit), urns (1), crates (2), chests (3) with **smart drops** weighted by what Mera needs (size, stamina, rage).
- **Explosive barrels:** 8 fixed damage + launch in 300 px, pierce the Fire Knight's block, **chain** to other barrels, drop chandeliers.
- **Chandeliers** (Moonlit Town, Infernal Caverns): hit, blast or **earthquake** them down; they crush enemies below (6 damage + 2.5 s stun).

### Super earthquake (t87u)
- **Down+Y crouching with a full rage meter (outside Fury):** an anime **impact frame** (0.16 s freeze, black/white inverted silhouette, `shaders/impact_frame.gdshader`), then a **2 s** quake with a 70 px shake: grounded enemies are stunned **7 s** from its start, **every enemy takes a flat 2** (the dragon's size pool too, the Fire Knight's guard doesn't stop it), and **every ground breakable on screen** is destroyed (barrels chain, chandeliers fall).
- Costs 20 stamina (unchanged) plus the whole meter. In Fury, or below 100 %, Down+Y is the normal quake.

### Juggles
- Launchers (`atk3`, `atk2_1`, `datk2`, explosions) throw ground enemies up; air hits keep them up with **escalating gravity** (max 8); one **ground bounce**; **wall bounce** (+1 damage).
- **Corpse launch:** defeated enemies fly away from the killing blow, spin, and shatter where they land.

### Parry (L2, no new button)
- L2 pressed within **150 ms** before a hit: no damage, the attacker staggers 1.2 s, **0.9 s counter window (×2 damage)**; projectiles are **deflected** back.

### Secrets
- 3 of the 4 ally cards on each of levels 2-4 are hidden: behind a **cracked wall** (4 hits), behind a **door opened by a lever**, or on a **ledge** reached from a **crumbling plank** (breaks under Mera, grows back after 6 s). One-way platforms: Mera stands on them and falls off their edges.

### Infernal Dragon rework (t85u)
- **Size is health:** starts at **19x**, one size per 8 damage, down to 1x; dies when hit at 1x. Smooth size tween, feet on the ground, hit boxes scale. Damage never scales.
- **Phases at 12x / 9x / 6x / 3x, once each** (a big hit queues every crossed one): takes off (faked flight: no wing frames in the pack), spits **5 lobbed explosive fire bolts** onto Mera (red tell + ground ring each), then **always lands**. If any bolt hurts Mera, he **grows +3 sizes** (once per phase; used thresholds stay used).
- Boss bar shows his size ("12x") with a notch per size.

### PC keyboard controls (t86u)
- **Arrows** = d-pad, **Z** = A (Space too), **X** = B, **A** = X, **S** = Y, **Q** = L1, **W** = R1, **1** = L2, **2** = R2 (keypad 1/2 too); Enter/F1 = Start, Tab/G = Back, F2 debug, F11/Esc unchanged. The old WASD/Shift/J/K/L/U/I/O/P keys are gone.
- Same actions as the pad, so chords (A+S, X+S, Z+S, 1+2, Down+S), L2 tap vs hold and the parry window behave identically (replayed with real key events in the tests). Menus: arrows + Z (confirm) / X (back); Z also restarts after Game Over.
- The controls overlay shows a keyboard column next to every pad button (`previews/playable/v0.8/shot_controls_keyboard.png`). A test checks that no key is shared by two actions and none uses Esc/F11.

### Balance and fixes
- **Fire Knight:** normal hits **1** size (was 2), special **2** (was 3).
- **Allies scale with Mera** (1.1 × her height, smoothly) instead of a fixed 4x.
- **Dancing Girl:** natural skin tone (same 3-colour skin-ramp swap as ansimuz's Brawler Girl recolor, on copies; her yellow/olive dress is untouched). `previews/playable/v0.8/dancer_skin_before_after.png`.
- Crate art recoloured to wood brown.
- **Android L2 bug** (user report on v0.4 with a mobile pad: L2 raised the shield *and* fired another action with on-screen text): Android sends a digital L2/R2 as joypad buttons 15/16 and some pads' SDL mappings also put L2 onto Back/Start (gallery / controls overlay). L2/R2 now also listen to 15/16, nothing else shares a trigger axis or those buttons, and joypad Start/Select are ignored when they arrive together with trigger activity. See `docs/CONTROLS.md` "Gamepads on Android".
- HUD: no error when the boss is freed.

### Builds
- New **Android** export preset: ARM only (arm64-v8a + armeabi-v7a, no x86), Compatibility renderer, landscape (sensor), immersive, gamepad-ready (`isGame`), package `com.merakintsugi.mera`, versionCode 8. Release-signed with a keystore kept on the build box (never in the repo).
- A **v0.7 APK** was also built (from the v0.7 tag, unchanged gameplay) and attached to the v0.7 release.

### Tests
- **323 pass, 0 fail** (`--fixed-fps 60`): S4 adds input-map collision checks (no two actions share a joypad button/axis or a key; phantom Start/Back with L2 is dropped), keyboard replays (chords, 1 tap/hold, 1+2, Down+S, Z restart), hit-stop timing and restore, SFX jitter, corpse launch + shatter, juggles (launch, air hits, escalating gravity, ground and wall bounce), parry (timing, counter ×2, late L2, projectile), breakables, smart drops, barrel chains, chandelier crush, secret wall / door / ledge / crumbling plank, ally scaling, and the dragon (19x start, phases once each at 12/9/6/3, queued phases, +3 on a bolt hit, no re-arm, always lands, dies at 1x), and the super earthquake (impact frame before the quake, 2 s / 7 s, flat 2 to all incl. the dragon, ground props destroyed, whole meter + 20 stamina, normal quake below 100 % and in Fury).

## v0.7-playable (2026-10-31)
Stage S3 of `docs/WORKFLOW.md`. Pre-release with Windows and Linux builds.

### Allies, cards and the R1 picker
- **Cards:** levels 2-4 each have 4 colour-coded ally cards: blue Water Priestess, green Leaf Ranger, orange Brawler Girl (ansimuz skin-recolor version), pink Dancing Girl. Level 1 is unchanged.
- **R1 summons:** one card type is summoned at once; with several types a **picker** opens (the game pauses).
- **Limits:** at most 2 allies at once, one of each type. They stay 25 s (the dancer 12 s).
- **Water Priestess:** heals Mera **up to 6x** at most every **30 s**, plus water attacks 1-3, the special, air attacks, guard, tumble and surf.
- **Leaf Ranger:** arrows (with hit sprites), kicks, leaf beam, air attack, guard pose + block, roll, slide.
- **Brawler Girl:** jab/punch/kick combo, jump kick and dive kick.
- **Dancing Girl:** dances. Every non-boss enemy on screen rushes to her side and jumps up and down without attacking. Bosses ignore her.
- Every ally uses every animation in her pack (tested). Enemy attacks hurt allies, and allies can be beaten.
- New files: `scripts/game/allies.gd` (numbers, card spots), `ally.gd`, `ally_card.gd`, `ally_picker.gd`, `ally_arrow.gd`. Ally art goes into the same `assets/enemies/roster.json` manifest.

### Tests
- 261 pass. The ally checks:
  - cards per level, collecting, R1 single summon, the picker;
  - the heal and its cooldown;
  - each ally uses all her animations, hits enemies and can be beaten;
  - the dance gathers non-boss enemies but not the boss;
  - allies leave when their time is up.

## v0.6-playable (2026-10-31)
Stage S2 of `docs/WORKFLOW.md`. Pre-release with Windows and Linux builds.

### Enemy roster: 16 enemies on levels 2-4, using all their animations
- **Misty Woods:** wolf (2 skins), mutant toad, werewolf, flying eye demon, ogre (disarmed below half HP), minotaur.
- **Moonlit Town:** skeleton (rises; plain or clothed), hell gato, ghost, Death (rises; loses his lamp), nightmare.
- **Infernal Caverns:** hell hound, fire skull (doused by hits), hell beast (fireballs + fire pillar), demon (claw + breath), and the **Infernal Dragon boss**.
  - The dragon has 160 HP, a boss bar, a tail sweep and fire breath.
  - The exit stays locked until he falls.
- How it's built:
  - One data-driven enemy script (`scripts/game/monster.gd`) plus definitions (`scripts/game/roster.gd`).
  - A manifest of every frame and its opaque box (`assets/enemies/roster.json`, made by `tools/build_roster.py`). Hit boxes are cut from the frames that reach past the body.
- Enemies never scale, are stunned by the earthquake on the ground (flyers aren't), drop rage spheres and potions, and die in the ansimuz fire puff.
- Waves cycle through each level's list so every type appears. Level 1 keeps the knights.
- Full table: `docs/GAME_RULES.md`, "Enemy roster".

### Telegraph standard (research #7)
- Every enemy attack, knights included, starts with a tell of at least 0.35 s: a frozen wind-up, a colour pulse and a "!" overhead.
- The colours: orange = melee, white-gold = heavy, red = ranged / fire, purple = rush.
- See `docs/GAME_RULES.md`, "Telegraphs".

### Lightning inside the bubble is back
- **Y while the L2 bubble is up** (100 % rage) calls the lightning. Mera stays shielded.
- The v0.3 behaviour, on a free button. See `docs/CONTROLS.md`.

### Other
- `scripts/game/demo.gd` now uses the current controls.
- **Tests:** 248 pass, adding the roster checks:
  - each enemy uses every animation, hurts Mera, telegraphs at least 0.35 s with the marker, and never scales;
  - all 16 are placed once each, and the dragon is the boss;
  - the earthquake stuns ground enemies but not flyers;
  - each level's spawner meets its whole list, and the boss locks the exit;
  - lightning works inside the bubble.
- **Tests now run in ~10 s** with `--fixed-fps 60` (was ~15 min). See `docs/AI_HANDOFF.md`.

## v0.5-playable (2026-10-31)
Stage S1 of the plan in `docs/WORKFLOW.md`. Pre-release with Windows and Linux builds.

### Level select and 4 large native maps
- The game now opens on a level select (`scenes/menu.tscn`):
  1. **Moonlit Cemetery**
  2. **Misty Woods**
  3. **Moonlit Town**
  4. **Infernal Caverns**
- Each map is **19,200 px (10 screens)** wide, built natively by `tools/build_levels.py` from copies of the ansimuz packs:
  - one long unique playable strip, with graves, trees, statues, houses, lamps, rocks and pillars placed by a seeded RNG;
  - seamless or mirrored distant layers with their own parallax. No looping strip, no blurred seams.
- Invisible walls stop Mera and the enemies at both ends, and an **exit gate** waits at the right end.
  - **LEVEL CLEAR:** A goes to the next level, B to the level select.
  - **Game Over:** B goes to the level select.
- Level 1 plays as before (Fire Knight + Blue Knights). Levels 2-4 use the Fire Knight until the v0.6 enemy roster.
- Test/capture arg: `--level=N`.

### Button remap
- **L2 tap** (full meter) = lightning. **L2 hold** = barrier. Both start with the same heal pose, so neither waits.
- **L2 + R2** together (67 ms chord, either order, or R2 while in the bubble) = Fury. R2 alone = Fury-flight take off / land.
- **R1** is freed for allies (v0.7); for now it gives a fail cue and a HUD note.
- The v0.3 "lightning from inside the bubble" is gone, because L2 is busy holding the bubble.
- Details: `docs/CONTROLS.md`, "v0.5 button remap: the decision".

### Earthquake
- **Down + Y while crouching**, 20 stamina.
- A 1 s quake with a 34 px camera shake re-randomised every frame, across the whole map, plus ground dust.
- Every enemy touching the ground during it is **stunned until 5 s after the quake started**. Stunned knights wobble, can't act or block, and take damage normally.

### Docs
- New: `docs/WORKFLOW.md` (staged plan), `docs/AI_HANDOFF.md` (for other agents) and `docs/RESEARCH.md` (fan-review mechanics, physics/FX packs and destructibles research; it drives S4).

### Tests
- New tests cover:
  - the remap (L2 tap / hold, L2+R2 in both orders with sloppy timing, R2 alone, R1, Fury in the air);
  - for every level, all layers cover the screen across the whole map, the walls hold, and the exit clears;
  - the earthquake (cost, shake, ground-only stun, landing during the quake, the 5 s total, no quake without Down, no quake without stamina);
  - the menu.
- 222 tests pass.

## v0.4-playable (2026-10-31)
Pre-release with Windows and Linux builds. All tunables are in `scripts/game/tuning.gd`.

### Combos: responsive input
Root causes of the "clunky" feel in v0.3.x, and the fixes:
- **A lone X or Y waited 50 ms** for a possible chord partner before acting. Now every button commits on the frame it is read, and a chord partner that lands within 67 ms converts the move that already started, in its first frames (X+Y → rear explosion, A+Y → ground dash, B+Y → rising slash).
- **1x → 2x chained only on 1x frames 10-12**, and a later X restarted 1x, which reset the combo. Now any X from frame 9 to the end of 1x chains, and so does one pressed earlier during 1x, which stays buffered for the whole move.
- **2x froze for up to 180 ms (+60 ms)** to measure whether the 3rd X was held. Now 2x-2 starts at once and upgrades to 2x-1 within 4 frames if the hold reaches 170 ms.
- **The 450 ms buffer expired early mash presses** before the chain point. Presses are now kept for the whole move, and fast mashing (a 3rd X pressed while 1x is still playing) counts.
- **The X X X Y beam only accepted Y within 300 ms** and in the first frames of the 3rd hit. Now the Y can come any time during the 3rd hit or up to 250 ms after it.
- **No grace after recovery.** A combo hit that just returned to idle now accepts its follow-up for 220 ms.
- Input polling itself was not late; the delay was the rules above.
- The windows are documented in `docs/CONTROLS.md`.

### Dodge chain
- **B+Y chord** (within 67 ms, either order) = rising slash, in place. **Y again** = slam. Both free.
- **B, then Y** = fast quick fire (2x animation, bolt at 2x speed, 5 stamina).
- **B, then X** = dodge attack (no longer chains into the rising slash or slam).
- **Up** always jumps instantly. Y in the air is the aerial dash.

### Stamina
- A new STAMINA bar: 60 max, +1 per second.
- Costs: quick fire 5, ground/aerial dash 6, rear explosion 12, beam combo 20, bubble 3 + 4/s. Not enough stamina gives a fail cue and a bar flash.
- Blue potion +30 stamina. Blue-and-white potion +5 max stamina (cap 120).

### Fire Knight overhaul
- **20 HP**. Hits do **2** sizes, the special **3**.
- He uses **all 14 chierit animations**:
  - the 1/3/4-hit strings, plus the special every 3rd string with a white-gold tell;
  - the jump attack, take-off, rise and fall;
  - the roll, the block, the hit and the death.
- **Chase dash:** a roll at 3x speed when Mera is more than 760 px away, for at most 0.6 s, then a 3 s cooldown.
- **Block:**
  - he is invulnerable except to explosions and Fury attacks;
  - he holds it for at most 1.4 s, then is forced to drop it, with a 2.5 s cooldown.
- **Bolt AI:** he jumps quick-fire bolts first seen more than 400 px away and blocks closer ones.
- **Air chase:** jump attacks when Mera jumps or flies near him.

### Blue Knight (new)
- A runtime blue palette swap of the Fire Knight (chierit, CC-BY 4.0).
- 3x scale, 5 HP, 3x faster, 1 damage, no block and no special. He circles round and attacks from behind.
- One spawns when the Fire Knight first loses HP, and one more when the Fire Knight first drops below 10 HP.
- Drops: 35 % stamina potion and 10 % max-stamina potion (independent rolls), plus a +4 % rage sphere.

### Fury aura
- **Particles:** CPU particle flame tongues in world space, back layer + faint additive front layer + embers.
- They rise like a ground fire when she stands still and trail behind her when she moves. They scale with her size, with the same quality caps.

### Tests
- **Human-timing input replays:** seeded trials with presses 80-250 ms apart, holds 45-110 ms and sloppy chords 0-50 ms. They cover X X X (also mashed), X X hold-X, X X Y, X X X Y (also a late Y), X X Y Y, X+Y, A+Y, Y, B+Y, B+Y Y, B then Y, B then X, B X X X, Up, and Up then Y.
- Plus knight, Blue Knight, stamina, drop and aura tests.

### Known issues
- With the requested numbers, a Fire Knight hit (2) kills a 2x Mera outright, and the special (3) kills a 3x Mera. Drink potions early.
- The built-in `--demo` capture script is still the v0.3 one, so in v0.4 Mera dies in it.
- The knight's guard isn't up on the first frame of `09_defend`, so a bolt fired point-blank can still hit him.
- `shaders/fury_flame*.gdshader` are no longer used (the aura is particles now). They're kept for reference.
- The full headless test suite takes about 12 minutes because of the seeded human-timing replays.

## v0.3.1-playable (2026-10-31)
Pre-release with Windows and Linux builds. v0.3-playable stays as it was.

- **The camera stays centred on Mera and no longer swaps view when she turns around.**
  - It's hard-locked on her X every frame, with no facing look-ahead and no smoothing, so there's no lag or drift.
  - It runs after all physics (`scripts/game/cam_rig.gd`). Vertical is unchanged.
- The beam and lightning off-screen length logic is unchanged and re-verified against the locked camera (all reach tests pass).
- Tests: 128 pass. New ones check that:
  - the camera stays locked while walking;
  - turning in place at 1x, 2x and 6x never moves the camera X;
  - a pure turn leaves the camera X unchanged;
  - the camera follows a position jump on the same frame;
  - the camera stays locked during a ground dash at 1x and 6x.

## v0.3-playable (2026-10-31)
Branch `playable-level`, merged into `main`. Windows and Linux builds.

### Enemies
- **The Fire Knight is always 6x** (264 px tall), and every swing that connects costs Mera exactly 1 size. Enemies never scale with her size, in size or in damage.
- His AI is retuned for the 6x reach:
  - 0.4 s orange tell (he holds his first frame);
  - committed swings (frame 3 on) don't flinch;
  - approach at 192 px/s, swing range 336 px, bigger health bar.

### Spells
- **The beam (X X X Y) and the R1 lightning always reach off-screen**, at any size, from any position and facing.
  - Both are built from tessellating segments (`tools/tess_spells.py`, `scripts/game/seg_strip.gd`, `strike.gd`) drawn from a shared sprite pool.
  - Their hitboxes cover the full length.
- **Beam input is X X X Y.** The Y may come up to 0.3 s after the third X. X X Y is always 1x → 2x → 3x, and X X Y Y is never the beam.
- **R1 lightning costs 100 % rage.** The meter drains visibly to 0. Below 100 % you get a fail cue and a HUD hint. It's unavailable during Fury.
- **R1 works while L2 is held.** Mera stays in the bubble pose, keeps blocking, and the strike fires (full meter required, all of it spent).
- **The L2 bubble encloses the whole pose.** It is fitted by `tools/fit_barrier.py` around every opaque pixel of the held barrier frames, raised hand and energy ball included, plus a margin. It scales with size and mirrors with facing.
  - While it is up, the bubble is her hurtbox, so the blocking area matches the visual.

### Fury
- **Fury flight rotation:** she tilts head-first toward her 8-way flight direction, flips for left/right, and eases back upright in the hover. The hurtbox follows the tilt.
- **Kaioken-style Fury aura:**
  - a layered procedural flame shell behind her and additive tongues over her (`shaders/fury_flame*.gdshader`);
  - embers;
  - a dark-red → orange ramp.
  - It scales with size and has an `--aura-quality=0..2` cap.

### Camera
- **The camera always follows Mera** horizontally, smoothly, with a small look-ahead and velocity feed-forward. The dead zone is gone.

### Movement
- **Walk is 50 px/s at 1x.**
- **The ground and aerial dashes cover 2x the distance in half the time** (1600 px/s; animation at 2x).
- **The back dodge covers the same distance in half the time** (800 px/s; animation and i-frame window compressed 2x).
- The dashes and the dodge leave a pooled afterimage trail.

### Fixes
- **2x atk without a follow-up** no longer makes Mera vanish for 6 frames and then teleport 343 px × size. The pack's blank "short delay" tail now holds her last pose, and the idle hand-off is -19 px.

### Tests, docs and capture
- Headless tests went from 82 to 122. They cover:
  - the knight's size and damage invariance, and beam/lightning reach;
  - the R1 cost, R1 in Fury and R1 in the bubble, and bubble enclosure at 1x–9x in both facings;
  - combo disambiguation, flight tilt, aura, camera follow, and dash/dodge/walk speeds.
- Docs: `CHANGELOG.md`, README, `docs/CONTROLS.md`, `GAME_RULES.md`, `COMBOS.md` and `CREDITS.md` are updated.
- Gameplay capture and screenshots are in `previews/playable/v0.3/`.

## v0.2-playable (2026-10-30)
The first playable test level (`scenes/game.tscn`), with Windows and Linux builds.

### Level and player
- An endless looping cemetery (parallax, blurred seams), with Fire Knights one at a time.
- All of Mera's pack animations, plus the canon casts, baked by `tools/export_game_anims.py` into layered atlases:
  - quick fire (pick3 v4);
  - rear explosion (pick2 v4);
  - beam combo (pick1).
- Moves:
  - walk, run, jump, double jump, crouch and slide;
  - 1x/2x/3x combos with the input buffer;
  - jump attacks, aerial and ground dashes, back dodge and dodge attacks;
  - L1 potion, L2 barrier, R1 lightning, R2 Fury with flight.

### Rules
- **Size = HP.** She starts at 2x, a hit costs sizes, and a hit at 1x is death. Damage dealt = base × size.
- Potions add +1 size, up to 6x. Red spheres fill the rage meter.

### Controls, enemy and presentation
- Xbox/PS4 controller and keyboard mapping (`docs/CONTROLS.md`).
- The Fire Knight (10 HP) drops a sphere and sometimes a potion, and respawns.
- HUD, Kenney CC0 sfx with a Fury audio bus, and Fury recolour shaders.
- Headless test suite (82 tests), demo capture mode.

## v0.1-scale-test (2026-10-30)
- Mera scale test: `scenes/stage.tscn` on a 1920×1080 ansimuz Cemetery at 5x.
- Mera runs and size-shifts 1x–19x, pivoting at her feet, next to the 6x Fire Knight reference.
- Hurtbox debug, Windows/Linux/Web export presets.
- Asset survey and licensing docs, plus the beam/projectile cast previews that became the canon moves.
