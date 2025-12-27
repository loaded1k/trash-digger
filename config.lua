Config = {}

-- How long digging takes (ms)
Config.DigTime = 8000

-- Per-dumpster cooldown (seconds)
Config.Cooldown = 10 -- 10 minutes

-- Chance to get nothing (0.0 - 1.0)
Config.NothingChance = 0.20

-- Optional requirement item to dig (set nil to disable)
Config.RequiredItem = nil -- e.g. 'gloves'

-- Optional consume item each dig (set nil to disable)
Config.ConsumeItem = nil -- e.g. 'lockpick'

-- Dumpster/bin models to target
Config.TrashModels = {
    `prop_dumpster_01a`,
    `prop_dumpster_02a`,
    `prop_dumpster_02b`,
    `prop_dumpster_3a`,
    `prop_dumpster_4a`,
    `prop_dumpster_4b`,
    `prop_bin_01a`,
    `prop_bin_02a`,
    `prop_bin_03a`,
    `prop_bin_04a`,
    `prop_bin_05a`,
    `prop_bin_06a`,
    `prop_bin_07a`,
    `prop_bin_07b`,
    `prop_bin_07c`,
    `prop_bin_07d`,
    `prop_bin_08a`,
    `prop_bin_08open`,
    `prop_bin_09a`,
    `prop_bin_10a`,
    `prop_bin_10b`,
    `prop_bin_11a`,
    `prop_bin_11b`,
    `prop_bin_12a`,
    `prop_bin_13a`,
    `prop_bin_14a`,
}

-- Loot table:
-- weight = relative chance, min/max = amount range
Config.Loot = {
    -- Your items (common-ish)
    { item = 'steel',        min = 1, max = 4, weight = 30 },
    { item = 'springs',      min = 1, max = 3, weight = 28 },

    -- Your item (uncommon)
    { item = 'trigger',      min = 1, max = 1, weight = 14 },

    -- Your items (rare)
    { item = 'pistol_frame', min = 1, max = 1, weight = 6 },
    { item = 'rifle_frame',  min = 1, max = 1, weight = 3 },
}
