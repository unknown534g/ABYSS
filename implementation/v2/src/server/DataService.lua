--!strict
-- ABYSS player data adapter around the pinned ProfileStore dependency.
-- ProfileStore owns session locking, autosaving, retry behavior, and shutdown saves.

local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local root = ReplicatedStorage:WaitForChild("ABYSS_V2")
local shared = root:WaitForChild("Shared")
local Config = require(shared:WaitForChild("Config"))
local CreatureCatalog = require(shared:WaitForChild("CreatureCatalog"))

local vendor = script.Parent.Parent:WaitForChild("Vendor")
local ProfileStore = require(vendor:WaitForChild("ProfileStore"))

ProfileStore.SetConstant("AUTO_SAVE_PERIOD", Config.Saving.AutosaveInterval)

local profileTemplate = {
    SchemaVersion = Config.DataSchemaVersion,
    Coins = 0,
    Creatures = {},
    Upgrades = {
        CapturePower = 0,
        Storage = 0,
        WalkSpeed = 0,
        HoverboardHandling = 0,
    },
}

local playerStore: any = ProfileStore.New(Config.DataStoreName, profileTemplate)
local persistence = Config.Persistence

if persistence.AllowLiveDataStore == true then
    if persistence.LiveDataStorePlaceId <= 0
        or game.PlaceId ~= persistence.LiveDataStorePlaceId then
        error("[ABYSS] Live DataStore access is enabled, but this is not the explicitly allowlisted test place.")
    end
    if game.PlaceId == Config.ProductionPlaceId then
        error("[ABYSS] Refusing to use the test DataStore namespace in the production place.")
    end
    if string.find(Config.DataStoreName, "TEST", 1, true) == nil then
        error("[ABYSS] Live DataStore access requires a clearly isolated TEST store name.")
    end
else
    -- Mock is the default everywhere, not only in Studio. This prevents an
    -- accidentally enabled v2 bootstrap from touching a live DataStore.
    playerStore = playerStore.Mock
end

type CreatureRecord = {
    Uid: string,
    CreatureId: string,
    CapturedAt: number,
}

type PlayerData = {
    SchemaVersion: number,
    Coins: number,
    Creatures: {CreatureRecord},
    Upgrades: {[string]: number},
}

local DataService = {}
local profiles: {[number]: any} = {}
local profileOwners: {[number]: Player} = {}
local profileClosing: {[number]: boolean} = {}

local function isFiniteNumber(value: any): boolean
    return type(value) == "number"
        and value == value
        and value > -math.huge
        and value < math.huge
end

local function newProfile(): PlayerData
    return {
        SchemaVersion = Config.DataSchemaVersion,
        Coins = 0,
        Creatures = {},
        Upgrades = {
            CapturePower = 0,
            Storage = 0,
            WalkSpeed = 0,
            HoverboardHandling = 0,
        },
    }
end

local function sanitize(raw: any): PlayerData
    local clean = newProfile()
    if type(raw) ~= "table" then
        return clean
    end

    if isFiniteNumber(raw.Coins) and raw.Coins >= 0 then
        clean.Coins = math.clamp(math.floor(raw.Coins), 0, Config.Profile.MaxCoins)
    end

    if type(raw.Creatures) == "table" then
        local seenUids: {[string]: boolean} = {}
        for _, record in ipairs(raw.Creatures) do
            if type(record) == "table" then
                local recordData = record :: any
                local creatureId = recordData.CreatureId
                if type(creatureId) == "string"
                    and CreatureCatalog[creatureId] ~= nil
                    and #clean.Creatures < Config.Profile.MaxCreatures then
                    local storedUid = recordData.Uid
                    local uid = if type(storedUid) == "string" and #storedUid > 0 and #storedUid <= 64
                        then storedUid
                        else HttpService:GenerateGUID(false)

                    if seenUids[uid] then
                        uid = HttpService:GenerateGUID(false)
                    end
                    seenUids[uid] = true

                    local storedCapturedAt = recordData.CapturedAt
                    local capturedAt = if isFiniteNumber(storedCapturedAt)
                        then math.clamp(math.floor(storedCapturedAt), 0, os.time() + 86400)
                        else os.time()

                    table.insert(clean.Creatures, {
                        Uid = uid,
                        CreatureId = creatureId,
                        CapturedAt = capturedAt,
                    })
                end
            end
        end
    end

    if type(raw.Upgrades) == "table" then
        for key in pairs(clean.Upgrades) do
            local value = raw.Upgrades[key]
            if isFiniteNumber(value) then
                clean.Upgrades[key] = math.clamp(math.floor(value), 0, Config.Profile.MaxUpgradeLevel)
            end
        end
    end

    clean.SchemaVersion = Config.DataSchemaVersion
    return clean
end

local function validateSchema(raw: any): (boolean, string?)
    if type(raw) ~= "table" then
        return false, "Stored profile data is not a table."
    end

    local version = raw.SchemaVersion
    if version == nil then
        return true, nil
    end
    if not isFiniteNumber(version) or version < 0 or version % 1 ~= 0 then
        return false, "Stored profile has an invalid schema version."
    end
    if version > Config.DataSchemaVersion then
        return false, ("Stored schema %d is newer than supported schema %d.")
            :format(version, Config.DataSchemaVersion)
    end
    if version < Config.DataSchemaVersion and version ~= 0 then
        return false, ("No migration path exists from schema %d to %d.")
            :format(version, Config.DataSchemaVersion)
    end

    return true, nil
end

local function cloneProfile(profile: PlayerData): PlayerData
    local copy = newProfile()
    copy.Coins = profile.Coins
    for key, value in pairs(profile.Upgrades) do
        copy.Upgrades[key] = value
    end
    for _, record in ipairs(profile.Creatures) do
        table.insert(copy.Creatures, {
            Uid = record.Uid,
            CreatureId = record.CreatureId,
            CapturedAt = record.CapturedAt,
        })
    end
    return copy
end

ProfileStore.OnError:Connect(function(message: string, storeName: string, profileKey: string)
    warn(("[ABYSS] ProfileStore error (%s / %s): %s")
        :format(storeName, profileKey, tostring(message)))
end)

ProfileStore.OnOverwrite:Connect(function(storeName: string, profileKey: string)
    warn(("[ABYSS] ProfileStore reported invalid/overwritten data (%s / %s).")
        :format(storeName, profileKey))
end)

ProfileStore.OnCriticalToggle:Connect(function(isCritical: boolean)
    if isCritical then
        warn("[ABYSS] ProfileStore entered critical DataStore error state.")
    else
        warn("[ABYSS] ProfileStore recovered from critical DataStore error state.")
    end
end)

function DataService:Load(player: Player): boolean
    local userId = player.UserId
    if profiles[userId] ~= nil then
        return profileOwners[userId] == player
    end

    local loaded, profileOrError = pcall(function()
        return playerStore:StartSessionAsync("Player_" .. tostring(userId), {
            Cancel = function()
                return player.Parent ~= Players
            end,
        })
    end)

    if not loaded then
        warn(("[ABYSS] Profile session load threw for %s (%d): %s")
            :format(player.Name, userId, tostring(profileOrError)))
        return false
    end

    local profile = profileOrError
    if not profile then
        return false
    end

    local validSchema, schemaError = validateSchema(profile.Data)
    if not validSchema then
        warn(("[ABYSS] Profile schema rejected for %s (%d): %s")
            :format(player.Name, userId, tostring(schemaError)))
        profile:EndSession()
        return false
    end

    local prepared, preparationError = pcall(function()
        profile:AddUserId(userId)
        profile:Reconcile()
    end)
    if not prepared then
        warn(("[ABYSS] Profile preparation failed for %s (%d): %s")
            :format(player.Name, userId, tostring(preparationError)))
        profile:EndSession()
        return false
    end

    profile.Data = sanitize(profile.Data)
    profile.OnSessionEnd:Connect(function()
        if profiles[userId] == profile then
            local expectedRelease = profileClosing[userId] == true
            profiles[userId] = nil
            profileOwners[userId] = nil
            profileClosing[userId] = nil
            if not expectedRelease
                and player:IsDescendantOf(Players)
                and not ProfileStore.IsClosing then
                player:Kick("Your ABYSS data session ended. Please rejoin.")
            end
        end
    end)

    if not profile:IsActive() or player.Parent ~= Players then
        profile:EndSession()
        return false
    end

    profiles[userId] = profile
    profileOwners[userId] = player
    profileClosing[userId] = nil
    return true
end

function DataService:GetSnapshot(player: Player): PlayerData?
    local userId = player.UserId
    local profile = profiles[userId]
    if not profile or profileOwners[userId] ~= player or not profile:IsActive() then
        return nil
    end
    return cloneProfile(profile.Data)
end

function DataService:GrantCapture(player: Player, creatureId: string, coins: number): (boolean, string?)
    local userId = player.UserId
    local profile = profiles[userId]
    if not profile or profileOwners[userId] ~= player then
        return false, "Data is still loading."
    end
    if ProfileStore.IsClosing or profileClosing[userId] then
        return false, "Your data session is closing. Please rejoin."
    end
    if not profile:IsActive() then
        return false, "Your data session expired. Please rejoin."
    end
    if #profile.Data.Creatures >= Config.Profile.MaxCreatures then
        return false, "Your collection is full."
    end
    if type(creatureId) ~= "string" or CreatureCatalog[creatureId] == nil then
        return false, "Invalid creature."
    end
    if not isFiniteNumber(coins) or coins < 0 or coins > 100000 then
        return false, "Invalid capture reward."
    end

    table.insert(profile.Data.Creatures, {
        Uid = HttpService:GenerateGUID(false),
        CreatureId = creatureId,
        CapturedAt = os.time(),
    })
    profile.Data.Coins = math.clamp(
        profile.Data.Coins + math.floor(coins),
        0,
        Config.Profile.MaxCoins
    )
    return true, nil
end

function DataService:IsLoaded(player: Player): boolean
    local userId = player.UserId
    local profile = profiles[userId]
    return profile ~= nil
        and profileOwners[userId] == player
        and profile:IsActive()
end

function DataService:IsClosing(player: Player): boolean
    return ProfileStore.IsClosing == true or profileClosing[player.UserId] == true
end

function DataService:HasLostSession(player: Player): boolean
    local userId = player.UserId
    local profile = profiles[userId]
    return profile ~= nil
        and profileOwners[userId] == player
        and not profile:IsActive()
end

function DataService:Release(player: Player): boolean
    local userId = player.UserId
    local profile = profiles[userId]
    if not profile then
        return true
    end
    if profileOwners[userId] ~= player then
        return false
    end

    -- ProfileStore:EndSession() immediately marks/releases the session and
    -- schedules its save internally; the library owns its retry and shutdown flow.
    profileClosing[userId] = true
    profile:EndSession()

    profiles[userId] = nil
    profileOwners[userId] = nil
    profileClosing[userId] = nil
    return true
end

return DataService
