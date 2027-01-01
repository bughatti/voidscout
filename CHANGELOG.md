# Changelog

## 0.41.0 — 2027-01-01

- **One look everywhere:** the calendar (and its event windows), the raid pug window, the LFG board with List me and Replies, the consent dialogs, the role picker and the player cards all have the same rounded navy Void look now, with slim scroll bars.

## 0.40.1 — 2027-01-01

- **Hide the Void hub button if you like:** Alt + click it. To bring it back, type `/vhub button` (on WoW Forever, `/vhub` opens the hub window, which has a Show minimap button switch at the top).
- **Minimap button collectors** such as MinimapButtonButton now pick up the Void hub button by themselves.
- The hub button no longer runs anything every frame; it only follows the mouse while you drag it.

## 0.40.0 — 2026-12-31

- **Far less memory:** about 64 MB instead of 260 MB on retail, and 37 MB instead of 90 MB on WoW Forever. The player scores that ship with the addon are only unpacked for the player you look at, and players you haven't seen for 30 days are forgotten. Scores, tooltips and the LFG panel show exactly what they did.
- **Void hub laid out by the six groupings:** Questing and travel, Layers and gathering, Bags gold and professions, Combat, PvP, Groups and raids. Each opens on its main addon, and Shift + right-click on the hub button lists the main addons with what each one includes.

## 0.39.0 — 2026-12-31

- **Pug raids works on WoW Forever.** A Forever raid locks you to the group that saved you (for the week; Zul'Gurub and Ruins of Ahn'Qiraj for 3 days), so Pug raids now records Forever raid pugs too: the leader, the roster, boss kills and when the lockout resets. Its window sorts them as 40, 20 and 10 Player. Turn it on: Void minimap button, VoidScout, Parts...
- Retail Pug raids is unchanged.

## 0.38.0 — 2026-12-31

- **One addon now: VoidScout brings together player and group scores, the LFG board (was VoidLFG), the Void calendar (was VoidCalendar) and the pug raid tracker (was VoidPug).** Updating any of the three installs VoidScout.
- **Use only what you want:** four parts (Scout, Looking for group, Calendar, Pug raids), each with its own checkbox: Void minimap button, VoidScout, Parts..., then reload. A part that's off runs nothing at all.
- **Your data moves over by itself:** LFG board settings, calendar events and reminders, pug lockouts and leaders, the first time VoidScout loads. Each character's own settings move when it logs in.
- **Coming from the old addons:** the parts you used are already on. A fresh install starts with every part off and says once where to turn them on.
- **Looking for group is WoW Forever only.** VoidLFG's retail Watch Finder is switched off for now.
- **One entry in the Void minimap panel**, named by the parts you run, with a line for each part.

## [0.37.39] — 2026-12-30

- Thin borders and rounded edges no longer get cut off or vanish at some screen sizes, and every Void window has the same rounded Void look.
- Void hub window: cleaner Dungeons and Quest Book pages, boss chips never overlap, closed raids are left out of For you now.
- Void minimap button: each addon is listed once, named by what's inside it, and the list of Void addons says which addon each merged one lives in now.
- Our lines on the game's tooltips go one under the other and wrap, so tooltips stay thin.

## [0.37.38] — 2026-12-28

- **Resize any Void box: hold Ctrl + Alt and roll the mouse wheel over it.** It grows or shrinks around its middle, keeps its size and its spot after a reload, and comes back to the same place when you shrink it again next to the edge of the screen. The plain mouse wheel stays the camera's.
- The floating VoidScout icon resizes and keeps its size.
- **The VoidHub window and its add-on list resize the same way.**

## [0.37.37] — 2026-12-09

- **WoW Forever, player tooltips, shorter:** the Boss kills and Last fight rows are gone (the Dungeons rows already show clears). Fights stays: it tells you whether a score stands on 3 fights or 400.

## [0.37.36] — 2026-12-09

- **WoW Forever, player tooltips, narrow now:** every fact is its own row, name on the left, number on the right: item level, the VoidScout score with its three best strengths, fights, boss kills and last fight under it, then PvP rank, honorable kills, and battlegrounds with the share won.

## [0.37.35] — 2026-12-09

- **WoW Forever, player tooltips:** raids and dungeons now show just the 3 a player has done most, one under the other: a short name on the left, how many times on the right.

## [0.37.34] — 2026-12-09

- **WoW Forever, player tooltips:** each line stays on one line now (the tooltip widens instead of breaking "Shaper's Terrace" in two), and the raid and dungeon lines list the top 4 with "+N more" after them. Fresh player data.

## [0.37.33] — 2026-12-09

- **WoW Forever: VoidScout on player tooltips.** Hover a player and the tooltip shows, from voidscout.io: their item level (read live when you hover, out of combat), raid and dungeon clears (from Blizzard's own boss-kill records), their VoidScout score with their best strengths, how many fights and boss kills it's based on, their PvP rank and honorable kills, and their battlegrounds played and won. It covers about 78,000 Forever players; the data updates with each VoidScout release. Players who opted out of voidscout.io are never shown.

## [0.37.32] — 2026-12-05

- **VoidHub window, calendar pages (with VoidCalendar):** with "My time" on, events sit on their date in your time (a 12 AM raid showed a day late). The month view's "+N more" no longer hides under the third event. The Start page's next event shows its time, skips events that already started, and says "Running now" for holidays under way.

## [0.37.31] — 2026-12-03

- **VoidHub window:** VoidDungeon is listed as part of VoidMap now (it moved into VoidMap 0.4.0).
- **VoidHub window:** the PvP rank page marks your next rank on its bar; with VoidHonor installed, its voidscout.io sharing switches show there too; a new VoidLayer picture.

## [0.37.30] — 2026-11-30

- **VoidHub window (WoW Forever): no more redrawing over and over.** Its pages redraw only when something they're waiting for arrives. The Quest Book page used to redraw whenever any item loaded anywhere in the game (tooltips, the Auction House), and the gear upgrade pages could redraw every second with a short pause.

## [0.37.29] — 2026-11-29

- **VoidHub window, Start page:** the weather where you are, next to your zone, with an animated sky behind your name: rain, snow, a sandstorm, the sun by day, or the moon and stars on a clear night.
- **VoidHub window:** new pictures for VoidHonor (the battleground box with its capture timers) and VoidChat (the Trade board) on the pages of Void addons you don't have yet.

## [0.37.28] — 2026-11-25

- **VoidHub window (WoW Forever):** right-click the VoidHub minimap button (or type /vhub) for every Void addon in one window: quests, layers, gear, gold, professions, combat, dungeons and more, each drawn from its own addon, with a Start page for what to do right now. Addons you don't have show a screenshot and how to get them. Shift + right-click opens Copy settings from another character. It comes inside every Void addon: nothing extra to install.

## [0.37.27] — 2026-11-25

- **WoW Forever: your score card.** Left-click the VoidScout button by the minimap: your VoidScout score from your own boss fights, commitment, damage / avoidance / activity / survival / teamwork, item level, average DPS, deaths, and the two things to work on. Drag it anywhere; it stays there.
- **Item levels on WoW Forever** are measured from what players wear (inspected or seen in a fight), since retail's item level doesn't exist there.

## [0.37.26] — 2026-11-12

- **Fixed: a side of a box could be missing**, e.g. the right line of the recipes box and its buttons when the game window is an odd number of pixels wide. Every Void box now always shows all four border lines.

## [0.37.25] — 2026-11-12

- **The permission boxes and the trash discovery window can be dragged** and stay where you put them, even after a restart.
- **Void hub button:** left-click opens one panel with all your Void addons by name, grouped, each with its own on/off switches (it replaces the ring of icons), with a background slider. The hub's info window now stays where you put it.

## [0.37.24] — 2026-11-10

### Changed (WoW Forever)
- **Fights only on Forever:** the retail player database, player inspects and the M+ group-finder panel don't load or run there (about 23 MB less memory), and the old Forever player inspects are cleared.

## [0.37.23] — 2026-11-09

- **Fixed: box borders missing a side.** Depending on where a window sat on screen, its left, right or bottom line could vanish. Borders are now exactly one screen pixel and can't round away.

## [0.37.22] — 2026-11-06

### Changed
- **Loads on WoW Forever.** Your Forever dungeon and raid fights are recorded like retail ones, and kept apart from retail: they never count toward retail scores. With the VoidScout uploader 0.4.7 they go up for future Forever pages on voidscout.io (only if you allow uploads in Forever's VoidScout).
- On WoW Forever, VoidScout names you by your first name and surname, like every other player, so a "Delete + go local" request finds your Forever data.

## [0.37.21] — 2026-11-03

### Changed
- **M+ rating straight from Blizzard.** Tooltips and the group finder panel now show each player's M+ rating (labeled "M+") and best timed keys from Blizzard's own API, for you, your group and anyone you target or hover; everyone else shows the weekly bundled rating. VoidScout no longer reads rating data from other addons. Duplicate rating lines from other addons are still hidden.
- Wording cleanup in the README and changelog.

## [0.37.20] — 2026-11-02

### Changed
- **Settings are per character.** Each character keeps its own VoidScout settings, and a new character starts with the settings of the one you played last, so nothing resets when you update. Right-click the Void hub icon by your minimap and pick **Copy settings from...** to take another character's settings for one Void addon or all of them. Scores and scans stay shared.

### Fixed
- **Void hub:** its position on your minimap is saved per character again, like in the other Void addons.

## [0.37.19] — 2026-11-02

### Changed
- **Void hub icon:** your Void addons now pop out in rings around the hub icon, fanning away from the minimap, instead of one long column. The pop-up also works while another addon moves or fades the minimap.

## [0.37.18] — 2026-11-01

### Changed
- **Void hub icon:** the list of Void addons is up to date (adds VoidGather and VoidSweep, refreshed descriptions).

## [0.37.17] — 2026-10-31

### Fixed
- **Follower dungeons:** the NPC followers were scored as players after every boss ("scored 5 players"). Only real players are scored now.

## [0.37.16] — 2026-10-29

### Fixed
- **Last boss of a Mythic+ key scored from the whole run.** When a key completes, Blizzard's damage meter switches to the whole run, so the last boss read about ten times its own damage. VoidScout now reads that boss's own meter session.
- **Damage-sim sharing inside a key:** your fight details were lost on every pull when the game hid a value. Now only the hidden values are left out.

### Changed
- **Combat logging, when VoidScout manages it, now starts when you enter a Mythic dungeon** instead of when the key starts. That way the game's snapshot of the group at the key start (gear, talents, buffs) is in the log. It stops when you leave. Logging you turned on yourself is never touched.

## [0.37.15] — 2026-10-29

### Added
- **Damage-sim sharing (optional, off by default).** A new box in the upload dialog lets you also share each boss and Mythic+ pull in detail for the voidscout.io damage sim: casts, hits, buffs, resources, stats, talents and gear. It is stored under anonymous IDs, with no names. If you already allow uploads, VoidScout asks you once. Turn it on or off anytime: right-click the minimap button, or `/vs sim`.
- The minimap button tooltip shows whether damage-sim sharing is on.

## [0.37.14] — 2026-10-28

### Removed
- **An old data file with other players' fight history.** The addon stopped using it in June, but it was still in the download. Nothing changes in game.

## [0.37.13] — 2026-10-27

### Fixed
- **Timed keys were saved as depleted.** Key results now come from the game's completion info, so a timed run is recorded as timed.
- **Raid kills no longer count as Mythic+**, and the dungeon difficulty is read correctly.
- **Trash and boss pulls:** deaths on trash after the first boss are counted, a trash pull that turns into a boss is dropped instead of saved twice, and boss scoring uses the run state at the moment the boss dies.
- **Spec and item lookups** use the current game APIs (they broke when the old ones were switched off).
- **Group finder:** live rating shows, listing text the game hides no longer causes errors, and the leader view is Mythic+ only.
- **Interrupt and dispel credit** for Balance Druid, Restoration Druid and Preservation Evoker; Paladin battle rez counted.
- **Gear check gem count:** sockets are no longer counted twice, and gems in items without an enchant are seen, so fully gemmed gear scores full marks.
- Enemy forces % read from the scenario, minimap left-click works in combat, and inspect retries when the first try fails.

### Added
- VoidScout shows up in the VoidHub launcher.

## [0.37.12] — 2026-10-22

### Fixed
- **Uploads credited to the wrong character.** The uploader guessed who you are by picking whoever had the most saved fights, and that list includes everyone you've grouped with. VoidScout now saves which character you're playing, so uploads are credited to you. Use uploader v0.4.5 or newer.

## [0.37.11] — 2026-10-22

### Fixed
- **Follower dungeons counted twice.** The follower NPCs (Captain Garrick and the others) were recorded as group members, so each boss in a follower dungeon was saved twice, and each NPC showed up as a player. Only real players are recorded now.

## [0.37.10] — 2026-10-18

### Fixed
- **Season 2 in the LFG inspect panel.** The panel was still set up for Season 1:
  - **Raid Progress** now lists **The Venomous Abyss** (8 bosses) first. Your own kills are tracked as you make them and from this week's lockouts.
  - **Top Keys** now shows Season 2 keys. Before, every Season 2 key was filtered out, so it read "-".
  - The local score now counts Season 2 raid and dungeon fights.
- **M+ Score showed 0** for anyone who hasn't run a key this season. It now shows last season's score, marked "(last season)".
- **Coaching tips** no longer list an axis you're already strong in (75+).
- **Classes with no friendly dispel** (Death Knight, Warrior, Rogue, Hunter, Demon Hunter) no longer get a "Dispels 0" tip. Their Dispels axis now shows "n/a" instead of dragging the average down.

## [0.37.9] — 2026-10-14

### Changed
- Updated for WoW 12.1.5 — no longer shows as out of date.

### Fixed
- **Reading a player's item level** (`/vs group` and the scan) errored after 12.1.5 removed an old game function.

### Added
- `/vs metercheck` — shows, for your last scored fights, whether WoW hid any group member from the damage meter (12.1.5 can hide some players' identities).

## [0.37.8] — 2026-10-06

### Fixed
- `/vs group` no longer scores NPC followers as players, and names the dungeon you're in instead of "?".
- `/vs show` outside the Group Finder tells you where the panel lives; the help line lists the player commands.
- The Void addons info panel (`/vhub info`) now lists only the addons you can actually get, with up-to-date descriptions.

## [0.37.7] — 2026-08-11

### Changed
- Compatibility with patch 12.1 "Curse of Ula'tek" (TOC interface bump to 12.1).

## [0.37.6] — 2026-07-09

### Changed
- Removed all remaining third-party parse scraping and re-presentation. VoidScout no
  longer reads or caches other sites' parse percentiles from tooltips, and raid
  progress is now sourced purely from Blizzard's official API plus your own live kills —
  never another site's data. Any previously-cached scraped values are wiped on load.

## [0.37.5] — 2026-07-08

### Fixed
- Your own raid progress now updates the instant you kill a boss, instead of waiting on a
  periodic external scrape. Killing a boss for the first time (e.g. finally downing L'ura) could
  still show the old count — "6/9 Heroic" after a 9/9 night — because progress read only from the
  slower-refreshing snapshot. It now counts your live per-boss kill flags and takes the higher of
  the two, so your tier progress is always current for you.

## [0.37.4] — 2026-06-24

### Fixed
- Upload-consent dialog no longer re-prompts on every reload. v0.37.3 bumped the consent version,
  which accidentally invalidated existing "allowed"/"local" choices; now any prior choice is honored
  and only a genuinely new data category would ever re-prompt — so you're asked once and never nagged.
- Fixed a Lua error ("attempt to index global 'VoidScoutCharDB'") when logging into a character that
  had never run VoidScout (e.g. a fresh alt). Per-character data now initializes safely.

## [0.37.3] — 2026-06-24

### Changed
- The first-run upload-consent dialog now explains that uploads require a small separate companion
  app (`voidscout-uploader`) and points to **voidscout.io/install** — so enabling uploads no longer
  silently does nothing for people who don't realize a second piece is needed. Existing users will
  see the dialog once more (consent v3).

## [0.37.2] — 2026-06-23

### Changed
- Updated for patch 12.0.7 (interface bumped to 120007).
- Quieter, cleaner login — the background sync-cache merge no longer prints a status line to
  chat on every login. The merge still happens; it's just silent now.
