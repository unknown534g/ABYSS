--!strict
-- ABYSS v2 first-slice configuration.
-- Balance values are provisional and must be playtested.

local Config = {
    DataStoreName = "ABYSS_V2_PROFILESTORE_TEST_PlayerData",
    -- Real DataStore access is denied by default in every environment.
    -- Only enable it for a dedicated, unpublished test place with an explicit PlaceId.
    ProductionPlaceId = 133167205383260,
    Persistence = {
        AllowLiveDataStore = false,
        LiveDataStorePlaceId = 0,
    },
    DataSchemaVersion = 1,

    Profile = {
        MaxCreatures = 500,
        MaxCoins = 1_000_000_000,
        MaxUpgradeLevel = 100,
    },

    Capture = {
        PromptName = "ABYSS_CapturePrompt",
        CreatureTag = "ABYSS_CaptureCreature",
        PromptActionText = "Capture",
        HoldDuration = 0.35,
        MaxDistance = 14,
        PlayerCooldown = 1.25,
    },

    Spawn = {
        PointTag = "ABYSS_CreatureSpawnPoint",
        TemplateFolderName = "Creatures",
        RuntimeFolderName = "RuntimeCreatures",
        DefaultRespawnSeconds = 12,
        MinimumRespawnSeconds = 3,
        MaximumRespawnSeconds = 600,
        GroundClearance = 0.15,
    },

    Saving = {
        -- ProfileStore manages retries, session locking, and shutdown saves.
        AutosaveInterval = 120,
    },
}

table.freeze(Config.Profile)
table.freeze(Config.Persistence)
table.freeze(Config.Capture)
table.freeze(Config.Spawn)
table.freeze(Config.Saving)

assert(Config.Persistence.AllowLiveDataStore == false
    or Config.Persistence.AllowLiveDataStore == true,
    "AllowLiveDataStore must be a boolean")
assert(Config.Persistence.LiveDataStorePlaceId >= 0,
    "LiveDataStorePlaceId cannot be negative")
assert(Config.Spawn.MinimumRespawnSeconds > 0, "MinimumRespawnSeconds must be positive")
assert(Config.Spawn.MaximumRespawnSeconds >= Config.Spawn.MinimumRespawnSeconds,
    "MaximumRespawnSeconds must be at least the minimum")
assert(Config.Spawn.DefaultRespawnSeconds >= Config.Spawn.MinimumRespawnSeconds
    and Config.Spawn.DefaultRespawnSeconds <= Config.Spawn.MaximumRespawnSeconds,
    "DefaultRespawnSeconds must be within the configured range")
assert(Config.Spawn.GroundClearance >= 0, "GroundClearance cannot be negative")
assert(Config.Profile.MaxCreatures > 0, "MaxCreatures must be positive")
assert(Config.Profile.MaxCoins > 0, "MaxCoins must be positive")
assert(Config.Saving.AutosaveInterval > 0, "AutosaveInterval must be positive")
assert(Config.Saving.AutosaveInterval >= 60,
    "ProfileStore autosave interval should not be set too low")

return table.freeze(Config)
