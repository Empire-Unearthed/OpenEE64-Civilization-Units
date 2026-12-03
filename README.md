# Civilization Units (OpenEE64 mod)

Civilizations train their own unique units in place of the regular ones, for
[OpenEE64](https://github.com/Empire-Unearthed/OpenEE64). The unique unit takes the regular unit's button slot and
hot key. Upgrades into and out of the regular unit lead into and out of the unique one. Other civilizations are
unchanged.

| Civilization  | Unique unit           | Replaces    | Age            |
|---------------|-----------------------|-------------|----------------|
| Great Britain | British Infantry      | Grenadier   | Industrial     |
| Germany       | German Machine Gunner | Machine Gun | Atomic WW1     |
| Germany       | German Infantry       | Marine      | Atomic WW2     |

Each unique unit has the same stats as the unit it replaces.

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
