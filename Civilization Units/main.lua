-- Civilization Units
-- Civilizations train their own unique units in place of the regular ones: same button slot and hot key, and the
-- upgrades into and out of the regular unit lead into and out of the unique one. Other civilizations are unchanged.
--
-- Each entry is a unique unit, the regular unit it replaces (both by their names in the units table) and the
-- civilization tags that get it. A premade civilization carries its file name as a tag ("great_britain", "germany",
-- "persian_empire", ...). A custom civilization can take a civilization's units by carrying its tag:
--     ee.civilization("My Civ"):tag("germany")
--
-- Each unique unit has the same stats as the unit it replaces.

local UNIQUE_UNITS = {
    -- unique unit                        replaces                        tags
    { 'x09 British Infantry',             'Inf09 - Grenadier',            { "great_britain", "england" } },
    { 'x10 German Machine Gunner',        'Inf10 - Machine Gun',          { "germany" } },
    { 'x10 German Infantry',              'Inf11 - Marine',               { "germany" } },
    { 'x11 P38',                          'a Strafe Fighter11 ME262',     { "united_states", "china", "france", "italy", "kingdom_of_italy" } },
    { 'x11a MiG-15',                      'a Fighter11 P51',              { "russia", "novaya_russia", "china" } },
    { 'x a10 Albatros D.V.',              'a Fighter10 Sopwith Camel F.1', { "germany", "austria" } },
    { 'x11 FW190',                        'a Fighter11 Spitfire',         { "germany", "ottoman_empire", "france" } },
    { 'x10a Sopwith Triplane',            'a Strafe Fighter10 Fokker DR.1', { "great_britain", "england", "france" } },
    { 'x09 Agincourt Battleship',         's09 Royal Battleship',         { "great_britain", "england", "ottoman_empire" } },
    { 'x11a F-86 Sabre',                  'a Fighter11 P51',              { "germany", "spain", "italy", "kingdom_of_italy", "great_britain", "england", "ottoman_empire" } },
    { 'x11 ME110',                        'a Bomber 11 B-17',             { "kingdom_of_italy", "italy", "germany" } },
    { 'x04 Royal Guard',                  'Inf04 - Short Sword',          { "classical_greece" } },
    { 'x04 Companion Cavalry',            'Cav04 - Bronze Spear Cavalry', { "classical_greece" } },
    { 'x07 Spanish Infantry',             'Inf08 - Halberdier',           { "spain" } },
    { 'x07 Spanish Cavalryman',           'Cav07 - Carabineers (gun)',    { "spain" } },
    { 'x06 Housecarl',                    'Inf06 - LongSword',            { "england", "great_britain" } },
    { 'x04 Chinese Pikeman',              'Inf04 - Phalanx',              { "china" } },
    { 'x13 Black Robe',                   'Inf14 - Guardian',             { "russia", "novaya_russia" } },
    { 'x04 Persian Infantry "Immortal"',  'Inf04 - Phalanx',              { "persian_empire" } },
    { 'x05 Moorish Infantry',             'Inf06 - LongSword',            { "moors" } },
    { 'x05 Moorish Cavalry',              'Cav05 - Cataphract',           { "moors" } },
    { 'x03 Incan Warrior',                'Arch02 - Slinger',             { "inca" } },
    { 'x06 Samurai',                      'Inf06 - LongSword',            { "japan" } },
    { 'x07 Ashikagu Arquebus',            'Inf07 - Arquebus',             { "japan" } },
}

-- Unique units whose stats differ a little from the unit they replace: given every gameplay stat of it (stats_of),
-- keeping their own name, look, sounds, projectile, technology and unit type
unit "x10 German Machine Gunner"   { stats_of = "Inf10 - Machine Gun" }            -- gun armor 8 to 9
unit "x11 P38"                     { stats_of = "a Strafe Fighter11 ME262" }       -- speed 1.10 to 1.05
unit "x11a F-86 Sabre"             { stats_of = "a Fighter11 P51" }                -- speed, turning, ammunition, counters
unit "x11 ME110"                   { stats_of = "a Bomber 11 B-17" }               -- hit points and command
unit "x11a MiG-15"                 { stats_of = "a Fighter11 P51" }                -- hit points, turning and counters
unit "x a10 Albatros D.V."         { stats_of = "a Fighter10 Sopwith Camel F.1" }  -- (the same already)
unit "x11 FW190"                   { stats_of = "a Fighter11 Spitfire" }           -- turning and counters
unit "x10a Sopwith Triplane"       { stats_of = "a Strafe Fighter10 Fokker DR.1" } -- counters
unit "x09 Agincourt Battleship"    { stats_of = "s09 Royal Battleship" }           -- ammunition and influence
-- and the Agincourt's training costs the Royal Battleship's (its own: 100 wood, to 250 wood and 250 gold)
technology "(Agincourt)" { costs_of = "s09 Victory" }

-- The civilizations the units above need and the game lacks. The first declaration of a civilization wins (the
-- game's own, then the mods in load order), so a mod that loads earlier and has one keeps its own. Each is a set of
-- Civilization Builder picks, { category, level }, as Mods\mods.log lists them; era is its group in the list.
local E = ee.epochs

-- Japan, for its Samurai and Ashikagu Arquebus: Art of Conquest's Japan, declared exactly as Art of Conquest declares
-- it. With Art of Conquest on (it loads first) its own Japan stands and this one is skipped. Without it, the
-- Spaceships, Space Fighters and Special Powers picks have no category and drop out.
ee.add_civilization("Japan", {
    name = "japan",
    era  = "digital_age_to_nano_age",
    upgrades = {
        { "Spaceships", "cost_reduction" },
        { "Spaceships", "build_time_decrease" },
        { "Spaceships", "civ_bonus_speed" },
        { "Mechs - Combat", "build_time_decrease" },
        { "Mechs - Ultra", "cost_reduction" },
        { "Civ - Citizens", "civ_bonus_speed" },
        { "Civ - Economy", "iron_mining" },
        { "Infantry - Ranged", "civ_bonus_speed" },
        { "Infantry - Ranged", "civ_bonus_armor" },
        { "Tanks", "civ_bonus_speed" },
        { "Tanks", "build_time_decrease" },
        { "Space Fighters", "civ_bonus_hit_points" },
        { "Mechs - Combat", "cost_reduction" },
        { "Civ - General", "civ_bonus_pop_cap" },
        { "Special Powers", "cyber_ninja" },
    },
    -- computer players pick it where they pick Novaya Russia
    computers = { from = E.digital, to = E.nano },
})

-- The Persian Empire (the Achaemenids): the Immortals' spearmen, archers and horse archers, the Royal Road, the
-- wealth and tribute of the satrapies, Persepolis, and a tolerant empire of many faiths under the Magi.
ee.add_civilization("Persian Empire", {
    name = "persian_empire",
    era  = "prehistoric_to_dark_ages",
    upgrades = {
        { "Infantry - Spear (Melee)", "civ_bonus_hit_points" },
        { "Infantry - Spear (Melee)", "civ_bonus_armor" },
        { "Archers - Foot", "civ_bonus_attack" },
        { "Archers - Foot", "civ_bonus_range" },
        { "Cavalry - Ranged", "civ_bonus_speed" },
        { "Cavalry - Sword", "civ_bonus_hit_points" },
        { "Civ - Citizens", "civ_bonus_speed" },
        { "Civ - Economy", "farming" },
        { "Civ - Economy", "gold_mining" },
        { "Civ - Bldgs, Walls, Towers", "build_time_decrease" },
        { "Civ - General", "conversion_resistance" },
        { "Religion - Priests", "civ_bonus_range" },
        { "Infantry - Spear (Melee)", "civ_bonus_attack" },
        { "Cavalry - Sword", "civ_bonus_speed" },
        { "Siege Weapons", "civ_bonus_hit_points" },
        { "Ships - Galleys, Transports, Subs", "civ_bonus_hit_points" },
        { "Religion - Priests", "civ_bonus_hit_points" },
    },
    computers = { from = E.bronze, to = E.dark },
})

-- The Moors (al-Andalus and the Maghreb): swordsmen and fast Berber cavalry, the gold of the Saharan trade, the
-- irrigated farms of al-Andalus, the Alhambra's walls, the corsairs of the straits, and a faith held fast.
ee.add_civilization("Moors", {
    name = "moors",
    era  = "middle_ages_to_industrial_age",
    upgrades = {
        { "Infantry - Sword", "civ_bonus_attack" },
        { "Infantry - Sword", "civ_bonus_speed" },
        { "Cavalry - Sword", "civ_bonus_attack" },
        { "Cavalry - Sword", "civ_bonus_speed" },
        { "Cavalry - Ranged", "civ_bonus_speed" },
        { "Archers - Foot", "civ_bonus_range" },
        { "Civ - Economy", "gold_mining" },
        { "Civ - Economy", "farming" },
        { "Civ - Bldgs, Walls, Towers", "civ_bonus_hit_points" },
        { "Ships - Galleys, Transports, Subs", "civ_bonus_speed" },
        { "Civ - General", "conversion_resistance" },
        { "Ships - Galleys, Transports, Subs", "civ_bonus_attack" },
        { "Cavalry - Ranged", "civ_bonus_attack" },
        { "Siege Weapons", "rate_of_fire" },
        { "Religion - Priests", "civ_bonus_range" },
        { "Civ - Citizens", "civ_bonus_hit_points" },
    },
    computers = { from = E.dark, to = E.renaissance },
})

-- The Inca: slingers and mace-armed warriors, the chasqui runners on the mountain roads, terraced farms, the finest
-- stonework of the Americas (Sacsayhuaman), the gold of the Sun, and armies at home in the Andes.
ee.add_civilization("Inca", {
    name = "inca",
    era  = "prehistoric_to_dark_ages",
    upgrades = {
        { "Archers - Foot", "civ_bonus_attack" },
        { "Archers - Foot", "civ_bonus_hit_points" },
        { "Infantry - Sword", "civ_bonus_armor" },
        { "Infantry - Spear (Melee)", "civ_bonus_hit_points" },
        { "Civ - Citizens", "civ_bonus_speed" },
        { "Civ - Citizens", "civ_bonus_hit_points" },
        { "Civ - Economy", "farming" },
        { "Civ - Economy", "stone_mining" },
        { "Civ - Economy", "gold_mining" },
        { "Civ - Bldgs, Walls, Towers", "civ_bonus_hit_points" },
        { "Civ - General", "mountain_combat_bonus" },
        { "Infantry - Sword", "civ_bonus_hit_points" },
        { "Religion - Priests", "civ_bonus_hit_points" },
        { "Religion - Prophets", "civ_bonus_hit_points" },
        { "Ships - Galleys, Transports, Subs", "build_time_decrease" },
    },
    computers = { from = E.copper, to = E.dark },
})

-- Ancient Egypt (the Old to the New Kingdom): chariot archers and Nubian bowmen, the Nile's farms, the stone of the
-- pyramids and temples raised fast and built to last, the priests and their magic, and the boats of the Nile.
ee.add_civilization("Ancient Egypt", {
    name = "ancient_egypt",
    era  = "prehistoric_to_dark_ages",
    upgrades = {
        { "Cavalry - Ranged", "civ_bonus_attack" },
        { "Cavalry - Ranged", "civ_bonus_speed" },
        { "Archers - Foot", "civ_bonus_range" },
        { "Archers - Foot", "civ_bonus_attack" },
        { "Civ - Economy", "farming" },
        { "Civ - Economy", "stone_mining" },
        { "Civ - Bldgs, Walls, Towers", "build_time_decrease" },
        { "Civ - Bldgs, Walls, Towers", "civ_bonus_hit_points" },
        { "Religion - Priests", "civ_bonus_range" },
        { "Religion - Priests", "civ_bonus_hit_points" },
        { "Religion - Prophets", "civ_bonus_range" },
        { "Religion - Prophets", "civ_bonus_hit_points" },
        { "Civ - Citizens", "civ_bonus_speed" },
        { "Cavalry - Sword", "civ_bonus_hit_points" },
        { "Infantry - Spear (Melee)", "civ_bonus_hit_points" },
        { "Siege Weapons", "civ_bonus_hit_points" },
        { "Ships - Galleys, Transports, Subs", "build_time_decrease" },
    },
    computers = { from = E.copper, to = E.bronze },
})

-- The Engineer, for every civilization: its technology and the Barbed Wire and Pillbox it builds, hidden in the game's
-- data unless a scenario shows them, shown.
technology "b Barb Wire"    { obsoleted_by_default = false }   -- 10011
technology "xSP10 Engineer" { obsoleted_by_default = false }   -- 10016
technology "x Pillbox"      { obsoleted_by_default = false }   -- 10019
-- Its barracks button, in the slot right of the Flamethrower's (9) on the bottom row; the game has it at 44, with the
-- scenario units, out of the barracks panel's sight.
button "Engineer" { position = 10 }

-- Lines of upgrades, for every civilization. The upgrade shows in the slot above the old unit from its epoch on;
-- researching it retires the old unit and turns every one of them into the new, which takes the old unit's slot and
-- hot key. Missile Trooper's stats are the Stinger Soldier's for now.
ee.upgrade_line("AA10 - Stinger Soldier", "x13 Missile Trooper",
    { epoch = E.nano, cost = { food = 115, gold = 115 } })
-- and the Stinger Soldier is not trained from the Nano Age on, upgraded or not
technology "AA10 - Stinger Soldier" { obsolete = E.nano }

for _, u in ipairs(UNIQUE_UNITS) do
    local unique, regular, tags = u[1], u[2], u[3]
    ee.trait(unique, { replace_unit = { regular, unique }, tags = tags })
end

-- The Asian House: Japan and China (tagged asian) build the House drawn as the Asian House from the Middle Ages on,
-- every later age too. The look alone: the House keeps its name, button, hit points and every other stat. For one age
-- only, or any ages: ages = { E.middle, E.imperial }; to close a range: to = E.imperial.
ee.civilization("Japan"):tag("asian")
ee.civilization("China"):tag("asian")
-- and Korea, which only Art of Conquest has: when it loads before this mod, its Korea is there to tag
if ee.has_civilization("Korea") then
    ee.civilization("Korea"):tag("asian")
end
ee.trait("Asian Houses", {
    tags = { "asian" },
    look_of = { "b  House", "x House - Asian", from = E.middle },
})

-- The Pagoda: with the setting "asian_pagoda_barracks" on (config.ini; off by default), the civilizations tagged asian
-- build the Barracks drawn as the game's Pagoda from the Middle Ages on, the age of its model, every later age too;
-- the look alone, as the Asian House. The setting is read as the data loads: a change takes effect at the next start.
if ee.setting("asian_pagoda_barracks") then
    ee.trait("Pagoda Barracks", {
        tags = { "asian" },
        look_of = { "b  Barracks", "x Pagoda", from = E.middle },
    })
end

-- The Orthodox Church: Russia, Novaya Russia and Byzantine Rome build the Temple drawn as the Orthodox Church from
-- the Dark Age on, every later age too; the look alone, as the Asian House.
ee.trait("Orthodox Churches", {
    tags = { "russia", "novaya_russia", "byzantine_rome" },
    look_of = { "b  Temple", "x Orthodox Church", from = E.dark },
})

-- The Mosque: the Ottoman Empire and the Moors build the Temple drawn as the Mosque from the Dark Age on, every later
-- age too; the look alone, as the Asian House.
ee.trait("Mosques", {
    tags = { "ottoman_empire", "moors" },
    look_of = { "b  Temple", "x Mosque", from = E.dark },
})
