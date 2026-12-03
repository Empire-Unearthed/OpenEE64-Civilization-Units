# Civilization Units (OpenEE64 mod)

Civilizations train their own unique units in place of the regular ones, for
[OpenEE64](https://github.com/Empire-Unearthed/OpenEE64). The unique unit takes the regular unit's button slot and
hot key. Upgrades into and out of the regular unit lead into and out of the unique one. Other civilizations are
unchanged.

| Civilization (tag)            | Unique unit           | Replaces             |
|-------------------------------|-----------------------|----------------------|
| Great Britain, England        | British Infantry      | Grenadier            |
| Germany                       | German Machine Gunner | Machine Gun          |
| Germany                       | German Infantry       | Marine               |
| Classical Greece              | Royal Guard           | Short Sword          |
| Classical Greece              | Companion Cavalry     | Bronze Spear Cavalry |
| Spain                         | Spanish Infantry      | Halberdier           |
| Spain                         | Spanish Cavalryman    | Carabineers          |
| England, Great Britain        | Housecarl             | Long Sword           |
| China                         | Chinese Pikeman       | Phalanx              |
| Russia, Novaya Russia         | Black Robe            | Guardian             |
| `persia`                      | Immortal              | Phalanx              |
| `moors`                       | Moorish Infantry      | Long Sword           |
| `moors`                       | Moorish Cavalry       | Cataphract           |
| `inca`                        | Incan Warrior         | Slinger              |
| Japan (Art of Conquest)       | Samurai               | Long Sword           |
| Japan (Art of Conquest)       | Ashikagu Arquebus     | Arquebus             |

Each unique unit has the same stats as the unit it replaces. Persia, the Moors and the Inca have no premade
civilization yet: their units go to a civilization that carries the tag. Japan is added as Art of Conquest declares it; with Art of Conquest on, its own Japan is used instead (needs OpenEE64 x64-mods from daa64bb8b).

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

Needs OpenEE64's civilization tags and traits (`ee.trait`, `replace_unit`), on the x64-mods branch from commit
61ba3c3e4.
