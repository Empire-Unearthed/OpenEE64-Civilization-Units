-- Civilization Units
-- Civilizations train their own unique units in place of the regular ones: same button slot and hot key, and the
-- upgrades into and out of the regular unit lead into and out of the unique one. Other civilizations are unchanged.
--
-- Each entry is a tag and the units it swaps, by their names in the units table. A premade civilization carries its
-- file name as a tag ("great_britain", "germany", ...). A custom civilization can take any set by carrying its tag:
--     ee.civilization("My Civ"):tag("germany")
--
-- Each unique unit has the same stats as the unit it replaces.

local UNIQUE_UNITS = {
    great_britain = {
        { "Inf09 - Grenadier",  "x09 British Infantry" },
    },
    germany = {
        { "Inf10 - Machine Gun", "x10 German Machine Gunner" },
        { "Inf11 - Marine",      "x10 German Infantry" },
    },
}

for tag, swaps in pairs(UNIQUE_UNITS) do
    for _, swap in ipairs(swaps) do
        local from, to = swap[1], swap[2]
        ee.trait(to, { replace_unit = { from, to }, tags = { tag } })
    end
end
