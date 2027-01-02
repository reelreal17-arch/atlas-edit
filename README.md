# atlas-edit

An unofficial edited copy of [Atlas BSS](https://github.com/Chris12089/atlasbss) by chris12089. Not made or supported by the Atlas team.

```lua
loadstring(game:HttpGet("https://raw.githubusercontent.com/reelreal17-arch/atlas-edit/main/loader.lua"))()
```

## Changes from Atlas (2026-12-28)

- Added an Auto Glitter folder in the toys tab
- Keep 4x Boost (Pine Tree), also in the toys tab: takes turns with Glitter and Field Dice so the boost timer never runs out
- Added a My Patterns folder in the farming tab: set paths for each field that still collect tokens, showers and coconuts near the path
- "Main One Side" pattern for Pine Tree, Bamboo and Blue Flower: farms like normal but never leaves its half of the field, and pops bubbles to build Pop Star
- My Patterns: priority tokens (Atlas's "Priority Tokens" list) come before bubbles and the puppy ball, and honey tokens are skipped
- Tadskirt patterns walk 2 straight lines and back; "Two Lines Side By Side" goes up one line and down the other
- My Patterns: duped tokens come before bubbles and other tokens, and get fully charged before it leaves
- "Go For Every Petal": patterns leave for each petal in the field in time to catch it when it lands
- Alts that stay on one spot for 5 seconds find a way out by themselves; status text on screen shows what the pattern is doing
- "Main Gets First Combo Coconut": mains drop everything for the first coconut of each combo, anywhere in the field
- "Main Tokens": the only normal and duped tokens a main goes for
- Farm Near Position: each alt only takes combo coconuts and fuzz bombs on its own side
- "Convert Balloon At" goes up to 59 instead of 55
- Added a loader that shows each step on screen
- Puffshrooms: choose when Maintain 100x starts refreshing, and new ones are no longer skipped before their timer loads
- Convert By Field Boost: pick the balloon convert time for 1x to 4x boosts in Bamboo, Pine Tree and Blue Flower
- Red Main (Pepper Patch): gets 3 Precise Marks up before Scorching Star and keeps them up, times X-Flame and dark flames with it, stays in marks, saves Smileys and bear morphs, follows the normal Atlas farming switches for everything else, and shows its status on screen
- Fixed parts that broke when this copy was unpacked: boost stack reading, Scorching Star and flame checks, and setting the target field
- Tree Pattern (Pine Tree): a main that circles under the corner tree and only comes out to its left for star showers, keeps growing the Pop Star past 250, plus a tad alt version that stays at the same tree
- Auto Lob (Farming > Lob Settings): catches the abilities your hive combos lob through the air. Works out where and when each one can be caught, picks the order that catches the most, and shows the catch rate plus the Haste you would need. Pick single kinds or all of them. Keeps farming while a lob is up and leaves at the last moment. Rage goes to 4x first and is then only refreshed when it's almost out.
- Puppy ball: mains now collect the Fetch token that makes the ball, keep track of whose turn it is, meet the ball where it's rolling to, and start refreshing Reindeer Guidance earlier.
- Use Glider (Config > Movement): jumps, opens the Glider and flies the long parts when walking between places. Based on the glider movement of the newer Atlas. Only up to the Haste you pick (2x by default), and never in a field.

`main.lua` is an unpacked copy of an older Atlas build. It does not get official Atlas updates.

## License

AGPL-3.0-only, same as Atlas. See [LICENSE](LICENSE).
