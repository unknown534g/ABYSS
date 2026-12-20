--!strict
-- ABYSS v2 first-slice configuration.
-- Balance values are provisional and must be playtested.

local Config = {
    DataStoreName = "ABYSS_V2_PROFILESTORE_TEST_PlayerData",
    UseMockDataStoreInStudio = true,
    DataSchemaVersion = 1,

    Profile = {
        MaxCreatures = 500,
        MaxCoins = 1_000_000_000,
        MaxUpgradeLevel = 100,
    },

    Capture = {
        PromptName = "ABYSS_CapturePrompt",
        PromptActionText = "Capture",
        HoldDuration = 0.35,
        MaxDistance = 14,
        PlayerCooldown = 1.25,
        CreatureRespawnDelay = 12,
    },

    Saving = {
        -- ProfileStore manages retries, session locking, and shutdown saves.
        AutosaveInterval = 120,
    },
}

table.freeze(Config.Profile)
table.freeze(Config.Capture)
table.freeze(Config.Saving)

assert(Config.Profile.MaxCreatures > 0, "MaxCreatures must be positive")
assert(Config.Profile.MaxCoins > 0, "MaxCoins must be positive")
assert(Config.Saving.AutosaveInterval > 0, "AutosaveInterval must be positive")
assert(Config.Saving.AutosaveInterval >= 60,
    "ProfileStore autosave interval should not be set too low")

return table.freeze(Config)
