# Civilization Units (OpenEE64 mod)

Civilizations train their own unique units in place of the regular ones, for
[OpenEE64](https://github.com/Empire-Unearthed/OpenEE64). The unique unit takes the regular unit's button slot and
hot key. Upgrades into and out of the regular unit lead into and out of the unique one. Other civilizations are
unchanged.

<table>
  <tr>
    <td><img src="docs/images/japan.jpg" alt="Japan: Samurai, Ashikagu Arquebus and Asian Houses" width="100%"></td>
    <td><img src="docs/images/classical-greece.jpg" alt="Classical Greece: Royal Guard and Companion Cavalry" width="100%"></td>
  </tr>
  <tr>
    <td><img src="docs/images/germany.jpg" alt="Germany: German Infantry, German Machine Gunner and ME110" width="100%"></td>
    <td><img src="docs/images/russia.jpg" alt="Russia: Black Robe and Orthodox Churches" width="100%"></td>
  </tr>
</table>

| Civilization (tag)            | Unique unit           | Replaces             |
|-------------------------------|-----------------------|----------------------|
| Great Britain, England        | British Infantry      | Grenadier            |
| Germany                       | German Machine Gunner | Machine Gun          |
| Germany                       | German Infantry       | Marine               |
| United States, China, France, Italy, Kingdom of Italy | P-38 Lightning Fighter/Bomber | ME262 Fighter/Bomber |
| Russia, Novaya Russia, China  | MiG-15 Fighter        | P51 Fighter          |
| Germany, Austria              | Albatros D.V. Fighter | Sopwith Fighter (Camel) |
| Germany, Ottoman Empire, France | FW190 Fighter       | Spitfire Fighter     |
| Germany, Spain, Italy, Kingdom of Italy, Great Britain, England, Ottoman Empire | F-86 Sabre Fighter | P51 Fighter |
| Kingdom of Italy, Italy, Germany | ME110              | B-17 Bomber          |
| Great Britain, England, France | Sopwith Triplane     | Fokker Fighter/Bomber |
| Great Britain, England, Ottoman Empire | Battleship - Agincourt | Battleship - Royal |
| Classical Greece              | Royal Guard           | Short Sword          |
| Classical Greece              | Companion Cavalry     | Bronze Spear Cavalry |
| Spain                         | Spanish Infantry      | Halberdier           |
| Spain                         | Spanish Cavalryman    | Carabineers          |
| England, Great Britain        | Housecarl             | Long Sword           |
| China                         | Chinese Pikeman       | Phalanx              |
| Russia, Novaya Russia         | Black Robe            | Guardian             |
| Persian Empire                | Immortal              | Phalanx              |
| Moors                         | Moorish Infantry      | Long Sword           |
| Moors                         | Moorish Cavalry       | Cataphract           |
| Inca                          | Incan Warrior         | Slinger              |
| Japan                         | Samurai               | Long Sword           |
| Japan                         | Ashikagu Arquebus     | Arquebus             |

Each unique unit has the same hit points, attack, range, speed and armor as the unit it replaces. Where one differed a little in the
game's data (the German Machine Gunner's gun armor, the P-38's speed, the FW190's turning, the MiG-15's and F-86's hit points and turning, the ME110's hit points, the planes' and the
Agincourt's counters, the Agincourt's cost), the mod gives it every gameplay stat of the unit it replaces (`stats_of`, and the Agincourt's costs by `costs_of`), keeping their own name, look, sounds and projectile.
Needs OpenEE64 1.0.4 or later (the buildings' looks: `look_of`).

## Civilization buildings

Some civilizations build a regular building in a look of their own, through every later age: its model, size, build
button and portrait. The building keeps its name, hot key, hit points and every other stat. A worked example of
`look_of`.

| Civilization (tag)            | Building | Looks like      | From          |
|-------------------------------|----------|-----------------|---------------|
| Japan, China, Korea (`asian`) | House    | Asian House     | Middle Ages   |
| Russia, Novaya Russia, Byzantine Rome | Temple | Orthodox Church | Dark Age |
| Ottoman Empire, Moors         | Temple   | Mosque          | Dark Age      |

Korea is Art of Conquest's: it gets the Asian House when Art of Conquest loads before this mod, and is not there
otherwise.

With the setting **Pagoda barracks for Asian civilizations** on (the Mods page; off by default, read at the start)
the `asian` civilizations also build the Barracks drawn as the game's Pagoda from the Middle Ages on.

A custom civilization that carries the tag (`ee.civilization("My Civ"):tag("asian")`) gets the look too.

Ancient Egypt's buildings in an Egyptian style, and the historical skin and hair colors, are a mod of their own,
Faction Diversity.

## Civilizations added

The mod adds the civilizations its units need that the game lacks. The first declaration of a civilization wins
(the game's own, then the mods in load order), so a mod that loads earlier and has one keeps its own.

| Civilization   | List group                    | Computer players pick it | Points | Strengths |
|----------------|-------------------------------|--------------------------|--------|-----------|
| Persian Empire | Prehistoric to Dark Ages      | Bronze to Dark           | 100    | spearmen, archers, sword and horse-archer cavalry, citizens' speed, farming, gold, building time, conversion resistance, priests, siege, galleys |
| Moors          | Middle Ages to Industrial Age | Dark to Renaissance      | 100    | swordsmen, sword cavalry, horse archers, archers' range, gold, farming, walls and towers, galleys, siege rate of fire, priests, citizens, conversion resistance |
| Ancient Egypt  | Prehistoric to Dark Ages      | Copper to Bronze         | 97     | chariot archers, archers, farming, stone, buildings' time and hit points, priests, prophets, citizens' speed, chariots, spearmen, siege, Nile boats |
| Inca           | Prehistoric to Dark Ages      | Copper to Dark           | 100    | archers (slingers), swordsmen, spearmen, citizens, farming, stone, gold, walls and towers, priests, prophets, reed boats, mountain combat |
| Japan          | Digital Age to Nano Age       | Digital to Nano          | 69*    | Art of Conquest's Japan; with Art of Conquest on, its own is used |

Points are Civilization Builder points by the game's own costs; the base game's budget is 100. *Japan is Art of
Conquest's own and is kept as it is: without Art of Conquest its Spaceships, Space Fighters and Special Powers picks
drop out, leaving 69 points of base picks.

## The Engineer

The Engineer (xSP10 Engineer) and the Barbed Wire and Pillbox it builds are hidden in the game's data unless a
scenario shows them; the mod shows them for every civilization. The Engineer trains at the barracks, in the slot to
the right of the Flamethrower.

## Upgrade lines

For every civilization:

| Old unit       | New unit        | Upgrade from | Cost               |
|----------------|-----------------|--------------|--------------------|
| Stinger Soldier| Missile Trooper | Nano Age     | 115 food, 115 gold |

The upgrade shows in the slot above the Stinger Soldier; researching it turns every Stinger Soldier into a Missile
Trooper, which then trains in the Stinger's slot from then on (into the Space Age with Art of Conquest). The Stinger
Soldier is not trained from the Nano Age on. (Missile Trooper's stats are the Stinger's for now.)

## Install

Copy the `Civilization Units` folder into OpenEE64's `Mods` folder. It is a `simulation` mod, on by default, so every
player in a game needs it. `Mods\mods.log` logs each player's civilization, its tags and its replacements.

## Adding a civilization's units

Add an entry to `UNIQUE_UNITS` at the top of `main.lua`: a civilization tag and its `{ regular unit, unique unit }`
pairs, by their names in the units table. A premade civilization carries its file name as a tag (`great_britain`,
`germany`, `spain`, `classical_greece`, ...). A custom civilization takes a set by carrying its tag:

```lua
ee.civilization("My Civ"):tag("germany")
```

Needs OpenEE64's civilization tags and traits (`ee.trait`, `replace_unit`).
