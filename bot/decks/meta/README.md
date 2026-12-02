# Meta decklists (Standard 1v1, Radiance, ban list effective 2026-11-23)

Real tournament lists legal in the format. Each list was re-fetched on 2026-11-17 and compared card by card,
count by count, with its source (official article: parsed text; riftwatch: `https://riftwatch.gg/decks/<slug>/deck.txt`).
**All 15 lists match their source exactly.** The only formatting change: the official article prints `Hunter's Circle`, and the
files use `Hunters' Circle` (the riftwatch spelling and the name in the bot engine's card base).

**No post-ban list exists yet.** No list for the post-ban format (published after the ban announcement of 2026-11-13) could be fetched.
The one lead found, riftdecks "Kennen Miracle Post-Ban 11-13-26" (deck 352420), sits behind Cloudflare (HTTP 403) and could not be read.
So every list here is a real **pre-ban** list. Each list is left unchanged, with banned cards named in the header. Files that contain
banned cards end with a `# HYPOTHESIS` comment block that suggests replacements, with evidence. That block is **not applied** to the list.

Ban list checked against the official announcement
(https://playriftbound.com/en-us/news/announcements/radiance-ban-list-updates-effective-november-23-2026/) and the full list
given in the task. The loader verdicts below were obtained with the bot's ban list dated 2026-11-17, which already
contains the new bans. Before that file was updated, all 15 lists loaded OK: every card is known to the bot engine and is LIVE
("all effects handled") or VANILLA.

## Lists

| File | Legend | Source | Player / event / placement / date | Banned cards (2026-11-23) | Loader |
|---|---|---|---|---|---|
| kennen_evansrhim_stuttgart.txt | Kennen, Heart of the Tempest | [official Best-Ofs](https://playriftbound.com/en-us/news/organizedplay/best-ofs-for-the-european-championship/) (= riftwatch rc-stuttgart-2026-1) | ASC Evansrhim / Stuttgart RC (315 players) / **1st** 12-2-1 / 2026-11-06..08 | 3 Nocturne, Horrifying; 3 Rhasa the Sunderer | REFUSED (bans only) |
| kaisa_dziden_stuttgart.txt | Kai'Sa, Daughter of the Void | official Best-Ofs (= rc-stuttgart-2026-5) | CTCG DZiden / Stuttgart RC / **5th** 10-3-0 / 2026-11-06..08 | 3 Brynhir Thundersong | REFUSED (bans only) |
| kaisa_frosty_orlando.txt | Kai'Sa | [riftwatch](https://riftwatch.gg/decks/orlando-showdown-2026-4/) | Frosty / Orlando Showdown (556) / 4th 10-2-1 / 2026-10-31..11-01 | 3 Brynhir Thundersong | REFUSED (bans only) |
| riven_sonecon_stuttgart_PREBAN.txt | Riven, The Exile | official Best-Ofs (= rc-stuttgart-2026-2) | Sonecon / Stuttgart RC / **2nd** 11-2-2 / 2026-11-06..08 | Riven, Broken Blade (champion); 3 Stellacorn Herder; 3 Zhonya's Hourglass; Emperor's Dais; Star Spring | REFUSED (bans only) |
| masteryi_arneej_stuttgart.txt | Master Yi, Wuju Bladesman | [riftwatch](https://riftwatch.gg/decks/rc-stuttgart-2026-140/) | Arneej / Stuttgart RC / 140th (record not shown) / 2026-11-06..08 | 2 Zhonya's Hourglass; Star Spring | REFUSED (bans only) |
| masteryi_falo_sacramento.txt | Master Yi, Wuju Bladesman | [riftwatch](https://riftwatch.gg/decks/sacramento-45/) | Falo / Sacramento Showdown / 45th (record and field size not shown) / 2026-10-24..25 | 2 Zhonya's Hourglass; Emperor's Dais | REFUSED (bans only) |
| masteryi_wujumaster_tacodog_melbourne.txt | Master Yi, Wuju Master | [riftwatch](https://riftwatch.gg/decks/melbourne-showdown-2026-32/) | TacoDog / Melbourne Showdown (252) / 32nd 6-3-0 / 2026-10-24..25 | 3 Zhonya's Hourglass | REFUSED (bans only) |
| jayce_pjax91_stuttgart.txt | Jayce, Defender of Tomorrow | official Best-Ofs | Pjax91 / Stuttgart RC / 27th 7-3-2 (riftwatch standings) / 2026-11-06..08 | 3 Dazzling Aurora | REFUSED (bans only) |
| jayce_swagyolo_orlando.txt | Jayce | [riftwatch](https://riftwatch.gg/decks/orlando-showdown-2026-7/) | Swagyolo420yea / Orlando Showdown (556) / 7th 9-3-0 / 2026-10-31..11-01 | 3 Dazzling Aurora | REFUSED (bans only) |
| vex_mord_melbourne.txt | Vex, Gloomist | [riftwatch](https://riftwatch.gg/decks/melbourne-showdown-2026-12/) | Mord / Melbourne Showdown (252) / 12th 7-2-0 / 2026-10-24..25 | none | **OK** |
| vex_justsr_stuttgart.txt | Vex | official Best-Ofs | JustSR / Stuttgart RC / 196th / 2026-11-06..08 | 1 Zhonya's Hourglass | REFUSED (bans only) |
| vex_mommysbunny_orlando.txt | Vex | [riftwatch](https://riftwatch.gg/decks/orlando-showdown-2026-25/) | Mommys Bunny / Orlando Showdown (556) / 25th 8-3-0 / 2026-10-31..11-01 | 3 Zhonya's Hourglass | REFUSED (bans only) |
| reksai_bolunzhang_stuttgart.txt | Rek'Sai, Void Burrower | [riftwatch](https://riftwatch.gg/decks/rc-stuttgart-2026-16/) | Bolun Zhang / Stuttgart RC / 16th 8-3-1 / 2026-11-06..08 | none | **OK** |
| khazix_xsimo_orlando.txt | Kha'Zix, Voidreaver | [riftwatch](https://riftwatch.gg/decks/orlando-showdown-2026-3/) | LURK xSimo / Orlando Showdown (556) / 3rd 10-2-1 / 2026-10-31..11-01 | Star Spring (battlefield) | REFUSED (bans only) |
| khazix_ascjun_stuttgart.txt | Kha'Zix | official Best-Ofs (= rc-stuttgart-2026-103) | ASC JUN / Stuttgart RC / 103rd 3-2-1 / 2026-11-06..08 | Star Spring (battlefield) | REFUSED (bans only) |

"REFUSED (bans only)" means the loader's only reasons are `'<card>' is banned`. No list has an unknown name or an unimplemented card.

## Not verified / gaps
- No post-ban list for any legend. riftdecks (where "post-ban" brews are posted, including the Kennen 11-13-26 list) is blocked (403).
  Riftwatch's theorycraft Riven decks (page dated 2026-11-08) predate the ban announcement.
- The CCS 50K Houston (2026-11-13..15, reportedly won by Kennen "Parker", per a riftdecks search snippet) could not be fetched. These are pre-ban lists anyway.
- The riftdecks figures are from a 2026-11-13 snapshot. The live page could not be read.
- The replacement cards used in `postban/` are all fully implemented (the loader accepts the 15 files).

## Post-ban versions (`postban/`, 2026-11-17)

`postban/<name>.txt` is a variant file (`Base: ../<name>.txt` + a diff) that applies one concrete reading of each
`# HYPOTHESIS` block. **These are not real lists.** All 15 load in the bot's engine; the two lists
that are legal as is (vex_mord, reksai_bolunzhang) are empty diffs, so the directory is the complete post-ban set.
A card promoted from the player's own sideboard leaves the sideboard (copy limit), which shrinks it.

| File | Change | Confidence |
|---|---|---|
| kennen_evansrhim_stuttgart | -3 Nocturne, -3 Rhasa; +3 Tail-Cloaked Matriarch, +2 Tornado Warrior, +1 Fizz, Trickster | low (no legal real Kennen list) |
| kaisa_dziden_stuttgart, kaisa_frosty_orlando | -3 Brynhir Thundersong; +3 Watchful Sentry | medium |
| jayce_pjax91_stuttgart, jayce_swagyolo_orlando | -3 Dazzling Aurora; +3 Wages of Pain | low (engine card lost) |
| khazix_xsimo_orlando | Star Spring -> Packed Amphitheater | high |
| khazix_ascjun_stuttgart | Star Spring -> Forbidding Waste | high |
| masteryi_arneej_stuttgart | -2 Zhonya; +1 Onslaught, +1 Rampage (from sideboard); Star Spring -> Vilemaw's Lair | low (guess) |
| masteryi_falo_sacramento | -2 Zhonya; +1 Charm, +1 Sabotage (from sideboard); Emperor's Dais -> Abandoned Hall | low (guess) |
| masteryi_wujumaster_tacodog_melbourne | -3 Zhonya; +1 Repulse, +2 Unyielding Spirit (from sideboard) | low (guess) |
| riven_sonecon_stuttgart (base: ..._PREBAN) | champion -> Riven, Deserter; -3 Stellacorn Herder +3 The Good Stuff; -3 Zhonya +1 Defy +1 Blitzcrank, Impassive +1 Tideturner; Emperor's Dais -> Rakelstake; Star Spring -> Forge of the Fluft | very low (rebuild) |
| vex_justsr_stuttgart | -1 Zhonya; +1 Evelynn, Entrancing (from sideboard) | medium |
| vex_mommysbunny_orlando | -3 Zhonya; +2 Evelynn, Entrancing, +1 Boots of Swiftness | medium |
| vex_mord_melbourne, reksai_bolunzhang_stuttgart | none (real, legal) | real list |

## Real lists legal post-ban (`postban/`, added 2026-11-24)

Ten **real** tournament lists, more recent than Stuttgart/Orlando, that are legal under the 2026-11-23 ban list **as is**
(full lists, not variant files). Each one is copied unchanged from riftwatch `https://riftwatch.gg/decks/<slug>/deck.txt`
(only change: `Runes:` -> `Rune Pool:`, blank lines removed). All 10 load in the bot's engine (OK:
every card known, LIVE or VANILLA, no ban). Riftwatch had no event newer than Bologna 2026-11-21 on 2026-11-24.

| File | Legend | Source (riftwatch slug) | Player / event / placement |
|---|---|---|---|
| azir_sensi_bologna.txt | Azir, Emperor of the Sands | [demacia-league-bologna-2026-11-21-1](https://riftwatch.gg/decks/demacia-league-bologna-2026-11-21-1/) | G. Sensi / Demacia League Bologna (406, 2026-11-21) / **1st** |
| vex_ravelli_bologna.txt | Vex, Gloomist | [demacia-league-bologna-2026-11-21-2](https://riftwatch.gg/decks/demacia-league-bologna-2026-11-21-2/) | S. Ravelli / Bologna / **2nd** |
| evelynn_benincasa_bologna.txt | Evelynn, Agony's Embrace | [demacia-league-bologna-2026-11-21-3](https://riftwatch.gg/decks/demacia-league-bologna-2026-11-21-3/) | G. Benincasa / Bologna / Top 4 |
| reksai_cattin_bologna.txt | Rek'Sai, Void Burrower | [demacia-league-bologna-2026-11-21-4](https://riftwatch.gg/decks/demacia-league-bologna-2026-11-21-4/) | D. Cattin / Bologna / Top 4 |
| kaisa_augelletta_bologna.txt | Kai'Sa, Daughter of the Void | [demacia-league-bologna-2026-11-21-5](https://riftwatch.gg/decks/demacia-league-bologna-2026-11-21-5/) | F. Augelletta / Bologna / Top 8 |
| reksai_valdinosi_bologna.txt | Rek'Sai, Void Burrower | [demacia-league-bologna-2026-11-21-6](https://riftwatch.gg/decks/demacia-league-bologna-2026-11-21-6/) | M. Valdinosi / Bologna / Top 8 |
| kaisa_devo_bologna.txt | Kai'Sa, Daughter of the Void | [demacia-league-bologna-2026-11-21-7](https://riftwatch.gg/decks/demacia-league-bologna-2026-11-21-7/) | C. Devo / Bologna / Top 8 |
| azir_zin_bologna.txt | Azir, Emperor of the Sands | [demacia-league-bologna-2026-11-21-8](https://riftwatch.gg/decks/demacia-league-bologna-2026-11-21-8/) | D. Zin / Bologna / Top 8 |
| viktor_calvinjin_houston.txt | Viktor, Herald of the Arcane | [ccs-50-000-riftbound-invitational-event-lcqs-2026-11-14-26](https://riftwatch.gg/decks/ccs-50-000-riftbound-invitational-event-lcqs-2026-11-14-26/) | Calvin Jin / CCS $50K Houston (92, 2026-11-14) / 26th 4-3-0 |
| reksai_semmes_houston.txt | Rek'Sai, Void Burrower | [ccs-50-000-riftbound-invitational-event-lcqs-2026-11-14-28](https://riftwatch.gg/decks/ccs-50-000-riftbound-invitational-event-lcqs-2026-11-14-28/) | Jacob Semmes / CCS $50K Houston / 28th 4-3-0 |

Not added (checked with the loader on 2026-11-24):
- CCS $50K Houston: 33 of the 36 published lists contain cards banned on 2026-11-23 (all of the Top 8: Riven, Jayce, Kennen,
  Kai'Sa; also Miss Fortune 18th and Master Yi 13th: Dazzling Aurora / Zhonya's Hourglass). Pre-ban lists, not legal post-ban.
- CCS $50K Houston 12th, Rek'Sai (ccs-...-12): `Lingering Animus` is INERT in the engine (unknown condition
  `friendly_unit_or_gear_died_this_turn`).
