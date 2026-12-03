-- Civilization Units
-- Civilizations train their own unique units in place of the regular ones: same button slot and hot key, and the
-- upgrades into and out of the regular unit lead into and out of the unique one. Other civilizations are unchanged.
--
-- Each entry is a unique unit, the regular unit it replaces (both by their names in the units table) and the
-- civilization tags that get it. A premade civilization carries its file name as a tag ("great_britain", "germany",
-- ...). A custom civilization can take a civilization's units by carrying its tag:
--     ee.civilization("My Civ"):tag("germany")
-- Tags no premade civilization has yet (persia, moors, inca; japan without Art of Conquest) are there for the
-- civilizations that carry them.
--
-- Each unique unit has the same stats as the unit it replaces.

local UNIQUE_UNITS = {
    -- unique unit                        replaces                        tags
    { 'x09 British Infantry',             'Inf09 - Grenadier',            { "great_britain", "england" } },
    { 'x10 German Machine Gunner',        'Inf10 - Machine Gun',          { "germany" } },
    { 'x10 German Infantry',              'Inf11 - Marine',               { "germany" } },
    { 'x04 Royal Guard',                  'Inf04 - Short Sword',          { "classical_greece" } },
    { 'x04 Companion Cavalry',            'Cav04 - Bronze Spear Cavalry', { "classical_greece" } },
    { 'x07 Spanish Infantry',             'Inf08 - Halberdier',           { "spain" } },
    { 'x07 Spanish Cavalryman',           'Cav07 - Carabineers (gun)',    { "spain" } },
    { 'x06 Housecarl',                    'Inf06 - LongSword',            { "england", "great_britain" } },
    { 'x04 Chinese Pikeman',              'Inf04 - Phalanx',              { "china" } },
    { 'x13 Black Robe',                   'Inf14 - Guardian',             { "russia", "novaya_russia" } },
    { 'x04 Persian Infantry "Immortal"',  'Inf04 - Phalanx',              { "persia" } },
    { 'x05 Moorish Infantry',             'Inf06 - LongSword',            { "moors" } },
    { 'x05 Moorish Cavalry',              'Cav05 - Cataphract',           { "moors" } },
    { 'x03 Incan Warrior',                'Arch02 - Slinger',             { "inca" } },
    { 'x06 Samurai',                      'Inf06 - LongSword',            { "japan" } },
    { 'x07 Ashikagu Arquebus',            'Inf07 - Arquebus',             { "japan" } },
}

for _, u in ipairs(UNIQUE_UNITS) do
    local unique, regular, tags = u[1], u[2], u[3]
    ee.trait(unique, { replace_unit = { regular, unique }, tags = tags })
end
