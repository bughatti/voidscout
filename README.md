# VoidScout - LFG Board, Player Scores, Calendar & Pug Tracker

**Works on:** WoW Midnight · WoW Forever

> **One addon now (December 31, 2026): VoidScout brings together player and group scores, the LFG board (was VoidLFG), the Void calendar (was VoidCalendar) and the pug raid tracker (was VoidPug).** Everything you do with other players, in one download. Your LFG settings, calendar events and reminders, and pug lockouts move over by themselves the first time VoidScout loads. Updating VoidLFG, VoidCalendar or VoidPug in the CurseForge app installs VoidScout for you.

**Find a group, size up the players in it, keep track of when you raid and who you raided with.**

---

## Use only what you want

VoidScout has four parts. Each one has its own checkbox, and **a part that's off runs nothing at all**: no windows, no events, no memory.

| Part | What it does | Where |
|---|---|---|
| **Scout** | Behavior-aware scores for players and groups in the Group Finder, your recorded fights | WoW Midnight · WoW Forever |
| **Looking for group** | Every LFG chat post and Group Finder listing on one board | WoW Forever |
| **Calendar** | The Void calendar: every event in your own time zone, with reminders | WoW Midnight · WoW Forever |
| **Pug raids** | Pug raid lockouts, rosters and boss kills, and the leaders worth keeping | WoW Midnight · WoW Forever |

Turn parts on or off: the **Void** button by your minimap, **VoidScout**, **Parts...**, then reload. Each part keeps working the way its own addon did; the old addons' commands still work.

---

## Scout: player and group scores

### The 8-axis Utility Score
Every player seen in logged content is graded on eight plain-English axes, which roll up into one **Utility Score**:

| Axis | What it measures |
|---|---|
| **Damage** | Output relative to group and role |
| **Interrupts** | How much of the important, interruptible stuff they actually kicked |
| **Dispels** | Dispels and purges on what mattered |
| **Avoidance** | Avoidable damage taken vs the fight median |
| **Activity** | Time spent doing something useful, not standing around |
| **Survival** | Staying alive through the dangerous moments |
| **Teamwork** | Covering for the group — soaks, raid cooldowns, rescues |
| **Commitment** | How often they finish keys instead of leaving |

### Probability Score — with coaching
- A **0–99 estimate** of how a player will likely perform in *your* group for the *listed* content
- Tells you **why** in plain language — e.g. *"Avoidance 52 — eating mechanics"*, *"Interrupts 70 — missing priority kicks"*
- Useful for vetting applicants **and** for improving your own play

### TimedPossibility
- A **0–99 group score** for whether a specific roster can realistically time a given keystone level, based on the group's combined behavior — not just rating

### Fair scoring — graded on your job
- **Role Picker** — your role is set from your spec automatically
- **Duties** — declare Boss DPS, Add Duty, Kicks, Soaks, Rescues, Dispels, or Utility, plus **boss-specific duties** that appear in known fights
- You're only graded on mechanics you *could and should* have handled, so a DPS isn't dinged for someone else's dispel

### Where you see it
- **Premade Groups panel** — Utility Score, the eight axes, raid progress, timed keys, and the Probability Score for the listed content
- **Applicant badges** — as a leader, every applicant gets a Probability badge so you can scan the whole queue at once
- **Player tooltips** — achievement tier (CE/AOTC/KSM), gear, raid progress, M+ rating, top timed keys, Utility Score, and a Behavior line (interrupt percentile and kick count)
- **Minimap button** — quick access; folds into the shared Void addon icon cluster
- **WoW Forever: your score card** — left-click the minimap button: your VoidScout score from your own Forever boss fights, commitment, the axes, item level, average DPS, deaths, and the two things to work on. Drag it anywhere; it stays there
- **WoW Forever: player tooltips** — hover a player: item level, raid and dungeon clears, VoidScout score and strengths, PvP rank, honorable kills and battlegrounds won, for about 78,000 Forever players (updated with each release; opted-out players never shown)

## How Scout Works

- **Clean capture.** Scoring data comes from Blizzard's official damage meter, not the combat log — so VoidScout can't cause taint errors in your other addons.
- **Server-side scoring.** With your consent, per-fight summaries are scored at [voidscout.io](https://voidscout.io).
- **Built-in score bundle.** Scores for a large pool of players ship inside the addon and are refreshed every week, so lookups are instant and work offline.
- **Blizzard's M+ rating built in.** Tooltips and the group finder panel show each player's M+ rating and best timed keys next to the behavior scores, straight from Blizzard. When another rating addon adds the same lines, VoidScout hides the duplicates.

---

## Privacy & Data

A first-run dialog explains exactly what's collected before anything leaves your computer.

- **Local-only mode** — captures stay on your machine; nothing is uploaded
- **Uploads on** — per-fight combat-performance summaries are sent to be scored. Never chat, mail, bags, or anything from players who weren't in your fight
- **Damage sim (optional, off by default)** — tick the box to also share each boss and Mythic+ pull in detail (casts, hits, buffs, resources, stats, talents, gear) for the [voidscout.io](https://voidscout.io) damage sim. Stored under anonymous IDs: no names, no link to a character
- **Delete anytime** — `/vs optout` plus a deletion request removes your data from the server, damage-sim data included; the addon keeps working in local-only mode

### The companion uploader (optional)
WoW addons can't make web requests, so contributing your data uses a small separate app, **voidscout-uploader** — open source (MIT), a single ~7 MB file, nothing else to install. It watches your saved data and uploads new fights in the background.

- **Optional** — VoidScout works fully without it; the uploader just adds *your* fights to the shared pool everyone's scores are compared against
- **One app** covers both VoidScout and VoidRaidToolsReader
- **Get it:** [voidscout.io/install](https://voidscout.io/install) or the [GitHub releases page](https://github.com/bughatti/voidscout-uploader/releases/latest)

---

## Looking for group (WoW Forever)

On WoW Forever, groups are posted in two places that never meet: LFG / General / Trade chat, and the Group Finder. The LFG board reads both and shows one board, one row per player.

- **Chat posts and the Group Finder together:** "LFM ZF need heals" and "33 rogue LFG SM armory" are read for the dungeon, the roles and how many are needed; sales, boosts and summons are left out. Every Group Finder search lands on the same board
- **Where they are:** each Group Finder row shows the zone the player is in, green when it's yours
- **Groups in every language:** Search also finds groups listed in other languages (the game's own Group Finder shows only yours)
- **Filters:** fits my level, needs my role, play style, jump / skip runs, and an alert when a new post for your dungeon or role shows up
- **Whisper and invite in one click:** a ready line ("Hi! 47 Rogue (DPS) here -- room for me in Mara?") you send with Enter, your own whisper text, Invite
- **List me:** list in the Group Finder or post your LFG line from the board
- **Replies:** while you're listed or building a group, whispers from strangers become one conversation each and stay out of your chat. Ads never show
- **With the Scout part on:** their score on the rows and their VoidScout card when you hover them
- Open it: the Void minimap button, a key (Key Bindings > AddOns > VoidScout), or `/vlfg`

---

## Calendar

A Void calendar in place of Blizzard's, showing every event in your own time.

- **Your time or server time:** the **My time** switch shows events in your computer's time zone; hover any event for both. Knows your realm's real time zone, daylight saving included
- **Cross-region aware:** events made on Oceanic, EU or Brazilian realms are converted from *their* time zone
- **Reminders** before events you accepted, from 5 minutes to a day, with an optional sound
- **Signups at a glance:** per-class signup counts, Sign Up / Tentative / Can't Make It, a snapshot of any event you withdraw from
- **Color-coded:** Mythic, Heroic and Normal raids, M+, PvP and Blizzard events; Personal, Guild and Community events from the right-click menu
- **Blz** opens Blizzard's own calendar any time
- Open it: press **Y**, or `/vcal`

---

## Pug raids

Records every raid pug you join (Heroic and Mythic on Midnight; every raid on WoW Forever, where a raid locks you to that group for the week, or 3 days for Zul'Gurub and Ruins of Ahn'Qiraj), so when the same group forms again you can reach the leader.

- **Captured by itself:** the raid and difficulty, the leader, the full roster with join and leave times, every boss kill, and when the lockout resets
- **Contact details from chat:** Battle.net tags and Discord handles people post in raid, party or whispers
- **One-click contact:** whisper (by Battle.net tag when known), add as a WoW or Battle.net friend
- **Never lose a capture:** a save reminder when the raid ends, and a heads-up a day before your lockout resets
- **With the Calendar part on:** link a calendar event to a pug lockout
- Open it: `/vpt` (or `/pugs`)

---

## Slash Commands

| Command | What it does |
|---|---|
| `/vs` | Show your recent logged fights |
| `/vs consent` | Show your current upload setting |
| `/vs optout` / `/vs optin` | Switch uploads off or on (opting out also requests server-side deletion) |
| `/vs sim` | Turn damage-sim sharing on or off (also: right-click the minimap button) |
| `/vs autosetup` | Re-run the one-time damage meter setup |
| `/vlfg` | Open the LFG board (WoW Forever) |
| `/vcal` | Open or close the calendar (or press **Y**); `/vcal help` lists the rest |
| `/vpt` | Open or close the pug raid panel; `/vpt save` saves now |

---

## Getting Started

1. Install with the CurseForge app, or copy the `VoidScout` folder into `World of Warcraft/_retail_/Interface/AddOns/` (WoW Forever: `_forever_/Interface/AddOns/`).
2. Restart WoW or `/reload`.
3. Coming from VoidLFG, VoidCalendar or VoidPug: the parts you used are already on and your data is there. Starting fresh: open **Parts...** from the Void minimap button and tick what you want.
4. Scout: on first login, choose your upload option in the consent dialog, then open **Group Finder → Premade Groups**.

---

## Good to Know

- **Settings are per character.** Each character keeps its own VoidScout settings, and a new character starts with the settings of the one you played last, so nothing resets when you update. Right-click the Void hub icon by your minimap and pick **Copy settings from...** to take another character's settings for one Void addon or all of them. Scores and scans stay shared.
- Behavior scores exist only for players who've been logged through VoidScout, so coverage grows as more people contribute. For everyone else, rating and progress carry the vetting.
- VoidScout turns on Blizzard's damage meter setting for you on first run — it needs it to capture fights.

- **The old addons stay small:** after the update, VoidLFG, VoidCalendar and VoidPug are tiny files that only hand your data to VoidScout. Keep them until each character that used them has logged in once (their own settings move over then), then you can remove them.

---

## Compatibility

- **WoW Midnight** 12.1.5 (Season 2): Scout, Calendar, Pug raids
- **WoW Forever**: Scout (records your Forever dungeon and raid fights, kept apart from retail), Looking for group, Calendar, Pug raids
- Standalone: nothing else required

---

*Part of the Void addon family by Vede · MIT licensed · [Source & bug reports](https://github.com/bughatti/voidscout) · [All Void addons](https://www.curseforge.com/members/bughatti/projects) · free M+ & raid player lookups at [voidscout.io](https://voidscout.io) · more at [tinkerline.io](https://tinkerline.io/addons/voidscout/) · [Discord](https://discord.gg/7ZHmx7zMDh)*
