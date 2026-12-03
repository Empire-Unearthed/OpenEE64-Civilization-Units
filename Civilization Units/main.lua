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

-- copy_stats(to, from): the unit to gets every gameplay stat of the unit from, and keeps its own name, look, sounds,
-- effects, technology and unit type. A stat either unit lacks is skipped and logged.
local STATS = {
    "hit_points", "attack", "range", "min_range", "reload_time", "line_of_sight", "target_search_interval",
    "max_velocity", "acceleration", "angular_acceleration", "max_angular_velocity", "turret_max_angular_velocity",
    "slope_speed_penalty", "firing_arc", "fires_while_moving", "fires_broadside", "shoots_high", "can_attack_ground",
    "can_fire_over_walls", "missile_delay_time", "has_special_attack", "friendly_damage_factor",
    "area_effect", "area_effect_template0", "area_effect_template1", "area_effect_template2", "area_effect_template3",
    "pierce_armor", "shock_armor", "gun_armor", "arrow_armor", "laser_armor", "missile_armor",
    "can_upgrade_area_effect", "can_upgrade_arrow_armor", "can_upgrade_gun_armor", "can_upgrade_laser_armor",
    "can_upgrade_missile_armor", "can_upgrade_pierce_armor", "can_upgrade_range", "can_upgrade_repair",
    "can_upgrade_shock_armor", "upgrade_table_index",
    "flight_time", "cruise_altitude", "ammunition", "uses_ammunition", "ammo_type",
    "conversion_resistance", "regeneration", "heal_delay", "heal_range", "heal_threshold", "healing_points",
    "counter_kind1", "counter_kind2", "counter_kind3", "family", "category",
    "transport_capacity", "transport_size", "garrison_capacity", "pop_limit_bonus", "work_rate",
    "influence", "power", "power_regeneration", "leadership",
    -- what it hits with: weapon picks the target's armor and a weapon-to-weapon factor; ammo_type is its column in
    -- the to-hit table (how hard it hits each kind of target). Both gameplay, not looks (projectile_type is the look).
    "weapon", "garrison_technology", "behavior",
    "command0", "command1", "command2", "command3", "command4", "command5", "command6", "command7", "command8",
    "can_fly", "can_garrison", "can_disband", "can_cross_forest", "can_move_on_land", "can_move_on_shallow_water",
    "can_move_on_deep_water", "can_move_on_cliffs", "can_move_on_mud", "can_move_on_pavement", "can_move_on_rock",
    "can_move_on_rough_grass", "can_move_on_sand", "can_move_in_space",
    "can_enter_air_transports", "can_enter_airports", "can_enter_carriers", "can_enter_fortresses",
    "can_enter_land_transports", "can_enter_sea_transports",
    "is_attack_unit", "is_defense_unit", "is_melee",
}
local function copy_stats(to, from)
    local skipped = {}
    for _, field in ipairs(STATS) do
        local ok = pcall(function() unit(to) { [field] = unit(from)[field] } end)
        if not ok then skipped[#skipped + 1] = field end
    end
    ee.log(to .. " has the stats of " .. from .. (#skipped > 0 and ("; skipped: " .. table.concat(skipped, ", ")) or ""))
end

-- Unique units whose stats differ a little from the unit they replace: made the same
copy_stats("x10 German Machine Gunner", "Inf10 - Machine Gun")   -- gun armor 8 to 9
copy_stats("x11 P38", "a Strafe Fighter11 ME262")                -- speed 1.10 to 1.05
copy_stats("x11a F-86 Sabre", "a Fighter11 P51")                 -- its speed, turning, ammunition and counters
copy_stats("x11 ME110", "a Bomber 11 B-17")                   -- its hit points and command
copy_stats("x11a MiG-15", "a Fighter11 P51")                    -- hit points, turning and counters
copy_stats("x a10 Albatros D.V.", "a Fighter10 Sopwith Camel F.1")   -- (the same already)
copy_stats("x11 FW190", "a Fighter11 Spitfire")                      -- its turning and counters
copy_stats("x10a Sopwith Triplane", "a Strafe Fighter10 Fokker DR.1") -- its counters
copy_stats("x09 Agincourt Battleship", "s09 Royal Battleship")       -- its ammunition and influence
-- and the Agincourt's training costs the Royal Battleship's (its own: 100 wood, to 250 wood and 250 gold)
for _, field in ipairs({ "cost2", "cost3", "cost4", "cost5", "cost6", "build_time" }) do
    technology "(Agincourt)" { [field] = technology "s09 Victory"[field] }
end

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
