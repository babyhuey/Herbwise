# Herbwise

Herb farming loops and a crafting tracker for WoW Forever. Pick a zone, a herb or the potion you want to make,
and [Shortest Path Forever](https://www.curseforge.com/wow/addons/shortest-path-forever) walks you round a loop
through the spots where it grows.

Shortest Path Forever is needed for the loops; the CurseForge app installs it with Herbwise. Without it Herbwise still
loads and the crafting tracker works, and it tells you what's missing.

## Loops

Stops are areas, not single herbs. Every spawn on a loop lies within about 80 yards of the line between two stops,
close enough to show on the minimap as you ride past, so you pass groups of herbs instead of walking to each one.
Areas with only one or two herbs, or too far out of the way for what they hold, are left out, so a loop covers
most spawns rather than every last one. Black Lotus is never left out: the route passes within 50 yards of every
Black Lotus spawn. A loop starts at the stop nearest you or,
from outside the zone, the one quickest to reach, usually by the flight point.

| Zone | Herbs |
| --- | --- |
| Azshara | Dreamfoil, Purple Lotus, Sungrass, Mountain Silversage |
| Eastern Plaguelands | Dreamfoil, Black Lotus, Arthas' Tears, Sungrass, Mountain Silversage |
| Felwood | Gromsblood, Plaguebloom, Dreamfoil, Golden Sansam, Arthas' Tears, Sungrass, Mountain Silversage |
| Mount Hyjal | Demonsage, Marefoil, Dreamfoil, Mountain Silversage, Black Lotus |
| Swamp of Sorrows | Blindweed |
| Tanaris | Firebloom, Purple Lotus |
| The Hinterlands | Sungrass, Purple Lotus, Golden Sansam |
| Un'Goro Crater | Dreamfoil, Mountain Silversage, Sungrass, Blindweed |
| Western Plaguelands | Arthas' Tears, Dreamfoil, Sungrass, Mountain Silversage |
| Winterspring | Icecap, Mountain Silversage, Black Lotus |

Crafted items get their own shorter loops that only visit the herbs that item needs: Flask of Distilled Wisdom,
Greater Cleric's Elixir, Greater Mageblood Elixir, Elixir of the Whale, Major Mana Potion, Major Mender's Potion,
Greater Fire Protection Potion, Sage's Tea, Lesser Mana Oil, Greater Mana Potion and Elixir of Greater Fortitude.

Items whose herbs grow in different zones have more than one loop. Flask of Distilled Wisdom, for example, has
Winterspring (Icecap and Black Lotus), Eastern Plaguelands and Burning Steppes (Dreamfoil and Black Lotus). In the
window, left-click starts the loop for the zone you're in (or the first one) and right-click steps through the others.

While a loop runs, Herbwise turns Find Herbs on if it's off (after you die, say). It leaves Find Minerals alone in
case you picked that on purpose. `/hw tracking off` stops it.

## Build a loop

Pick any herbs, from Peacebloom to Black Lotus, and Herbwise works out where to farm them and builds the loop on the
spot (`/hw build`, or the Build a loop button). It looks at every zone that has those herbs, builds a loop in each the
same way the ready-made loops were made, and lists the zones best first by herbs passed per minute. Where a ready-made
loop does as well it uses that one. When no one zone has all your herbs (Icecap and Gromsblood, say) it gives a plan:
Winterspring for the Icecap, then Felwood for the Gromsblood. **What my goals need** fills in the herbs your tracker
goals still need and weights them by how many, so the herbs you need most count most.

Laps shorter than 8 minutes are scored as if they took 8, since picked herbs take a while to grow back. Spots you've
marked hard to reach with `/hw mark` are kept out of built loops. `/hw build icecap, gromsblood` picks and suggests in
one go, and `/hw <herb>` for a herb no ready-made loop has (Kingsblood, say) opens it too.

## Crafting tracker

Set how many of each item you want to make. The tracker adds up every material those crafts need, counts what's in
your bags (and your bank once you've opened it), and shows what's left to gather. Items you've already made count
toward the goal. Click a herb to start the best loop for it.

When you have the herbs for an item's goal its row turns green and says **Ready**, and chat tells you the moment that
happens while you farm. Only herbs count: vials and the like you buy, so they're left out of Ready and the tooltips. Herbs two items share are handed out down
the list, so they don't both show ready off the same stack.

With [TradeSkillMaster](https://tradeskillmaster.com) installed, the Gather list has a Cost column: what it would
take to buy what's still left, at TSM's prices (the vendor price for things like vials, else the auction market
value, else the lowest buyout), with the total at the bottom. Hover a material for its price each.

The Make list has a **Cheaper** column too: whether crafting an item or buying it is cheaper at TSM prices, and by
how much each. Hover an item for the detail: what one costs to buy, what its mats cost, and, once you've ridden its
loops for ten minutes or so, how long farming one takes, what that time saves you an hour against buying, and what
selling those herbs would make instead. Herbwise measures how fast you gather from the herbs you loot on its loops,
counting only time spent in the loop's zone.

Click an item to print what's left to gather for it in chat. Once you've gathered everything for an item, right-click
it to mark it done: its materials are set aside, and it drops off the gather list. Items that share a herb (Dreamfoil
goes into the flask, Major Mana Potions and more) then only count what's left after the set-aside, so nothing is
counted twice. If you use or sell some of its herbs, the item turns yellow and says what it's short of.

The mini tracker (`/hr farm` or `/hr mini`) is a small window that stays up while you farm. It shows the loop you're
on and what's still left to gather, and remembers where you put it. Buttons along the bottom open the main window and
the tracker, skip to the next stop and resume the last loop. Click it for the full tracker; right-click hides it.

## Commands

`/hw` and `/hr` are both short for `/herbwise`.

| Command | What it does |
| --- | --- |
| `/hr` | Start the loop for the zone you're in, or open the window |
| `/hr ui` | Open the window |
| `/hr track` | Open the crafting tracker |
| `/hr farm` | Show or hide the mini tracker, with buttons for the window, the tracker, next stop and resume (`/hr mini` too) |
| `/hr <zone>` | Start a zone's loop, e.g. `/hr winterspring` |
| `/hr <herb>` | Start the best loop for a herb, e.g. `/hr black lotus` |
| `/hr <item>` | Start the loop for a crafted item, e.g. `/hr whale` |
| `/hr next` | Skip to the next stop. In combat it skips once the fight ends |
| `/hr stop` | End the loop |
| `/hr tracking` | Turn Find Herbs on by itself while a loop runs (on unless you turn it off). `/hr tracking off` stops it |
| `/hr build` | Build a loop for any herbs. `/hr build icecap, gromsblood`, or `/hr build goals` for what your goals need |
| `/hr mark` | Save where you're standing as hard to reach (a herb up a cliff), so the loops can be fixed. `/hr marks` lists them |
| `/hr resume` | Pick the last loop back up at the stop you were heading to, e.g. after shift-clicking a herb on the map |

Shift-click an item in the window or the tracker to link its recipe in chat, or a herb to link the herb.

Key bindings for the window, the tracker and skipping a stop are under Key Bindings → AddOns.

## Data

Spawn points come from [QuestieDB](https://github.com/Questie/QuestieDB)'s WoW Forever database (GPL-3.0).
Recipes come from the WoW Forever client's own tables, and Herbwise rereads them from your profession window whenever you
open it, so a hotfix to reagent counts fixes itself.

## License

GPL-3.0-or-later. See [LICENSE](LICENSE).
