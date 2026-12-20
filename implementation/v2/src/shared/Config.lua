--!strict
-- ABYSS v2 first-slice configuration.
-- Balance values are provisional and must be playtested.

local Config = {
    DataStoreName = "ABYSS_V2_TEST_PlayerData",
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
        AutosaveInterval = 90,
        RetryCount = 3,
        RetryDelay = 2,
        SessionLockTimeout = 300,
        SessionLockSafetyMargin = 30,
        ReleaseRetryCount = 3,
        ReleaseRetryDelay = 5,
    },
}

table.freeze(Config.Profile)
table.freeze(Config.Capture)
table.freeze(Config.Saving)

assert(Config.Profile.MaxCreatures > 0, "MaxCreatures must be positive")
assert(Config.Profile.MaxCoins > 0, "MaxCoins must be positive")
assert(Config.Saving.AutosaveInterval > 0, "AutosaveInterval must be positive")
assert(Config.Saving.SessionLockTimeout >= Config.Saving.AutosaveInterval * 3,
    "SessionLockTimeout must be at least three autosave intervals")
assert(Config.Saving.SessionLockSafetyMargin > 0
    and Config.Saving.SessionLockSafetyMargin < Config.Saving.SessionLockTimeout,
    "SessionLockSafetyMargin must be positive and smaller than SessionLockTimeout")

return table.freeze(Config)
