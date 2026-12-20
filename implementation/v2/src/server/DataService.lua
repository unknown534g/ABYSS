--!strict
-- Server-owned profiles with per-player DataStore session leases.
-- This is still a prototype: test in a separate place before any production use.

local DataStoreService = game:GetService("DataStoreService")
local HttpService = game:GetService("HttpService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local shared = ReplicatedStorage:WaitForChild("ABYSS_V2"):WaitForChild("Shared")
local Config = require(shared:WaitForChild("Config"))
local CreatureCatalog = require(shared:WaitForChild("CreatureCatalog"))

local store = DataStoreService:GetDataStore(Config.DataStoreName)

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

type SessionLock = {
    Token: string,
    JobId: string,
    PlaceId: number,
    LockedAt: number,
    LastHeartbeat: number,
}

type StoredProfile = {
    Data: PlayerData,
    SessionLock: SessionLock?,
}

local DataService = {}
local profiles: {[number]: PlayerData} = {}
local profileOwners: {[number]: Player} = {}
local dirty: {[number]: boolean} = {}
local generations: {[number]: number} = {}
local sessionTokens: {[number]: string} = {}
local lastHeartbeatAt: {[number]: number} = {}
local sessionLost: {[number]: boolean} = {}
local profileClosing: {[number]: boolean} = {}
local saving: {[number]: boolean} = {}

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
            if type(record) == "table"
                and type(record.CreatureId) == "string"
                and CreatureCatalog[record.CreatureId] ~= nil
                and #clean.Creatures < Config.Profile.MaxCreatures then
                local uid = if type(record.Uid) == "string" and #record.Uid > 0
                    then record.Uid
                    else HttpService:GenerateGUID(false)
                if seenUids[uid] then
                    uid = HttpService:GenerateGUID(false)
                end
                seenUids[uid] = true

                local capturedAt = if isFiniteNumber(record.CapturedAt)
                    then math.clamp(math.floor(record.CapturedAt), 0, os.time() + 86400)
                    else os.time()

                table.insert(clean.Creatures, {
                    Uid = uid,
                    CreatureId = record.CreatureId,
                    CapturedAt = capturedAt,
                })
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

local function migrate(raw: any): (PlayerData?, string?)
    if raw == nil then
        return newProfile(), nil
    end
    if type(raw) ~= "table" then
        return nil, "Stored player data is not a table."
    end

    if raw.SchemaVersion ~= nil then
        if not isFiniteNumber(raw.SchemaVersion)
            or raw.SchemaVersion < 0
            or raw.SchemaVersion % 1 ~= 0 then
            return nil, "Stored profile has an invalid schema version."
        end

        if raw.SchemaVersion > Config.DataSchemaVersion then
            return nil, ("Stored schema %d is newer than supported schema %d.")
                :format(raw.SchemaVersion, Config.DataSchemaVersion)
        end
        if raw.SchemaVersion < Config.DataSchemaVersion and raw.SchemaVersion ~= 0 then
            return nil, ("No migration path exists from schema %d to %d.")
                :format(raw.SchemaVersion, Config.DataSchemaVersion)
        end
    end

    -- Schema 0 and unversioned legacy profiles share the original field shape.
    -- Add explicit version-to-version transforms before changing the data shape.
    return sanitize(raw), nil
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

local function getStoredData(raw: any): (any, string?)
    if raw == nil then
        return nil, nil
    end
    if type(raw) ~= "table" then
        return nil, "Stored profile envelope is not a table."
    end

    -- The presence of either envelope field means this is an envelope, not
    -- a legacy flat profile. Never silently replace a malformed envelope.
    if raw.Data ~= nil or raw.SessionLock ~= nil then
        if type(raw.Data) ~= "table" then
            return nil, "Stored profile envelope has invalid or missing Data."
        end
        if raw.SessionLock ~= nil and type(raw.SessionLock) ~= "table" then
            return nil, "Stored profile envelope has invalid session metadata."
        end
        return raw.Data, nil
    end

    return raw, nil
end

function DataService:Load(player: Player): boolean
    local userId = player.UserId
    if profiles[userId] ~= nil or sessionTokens[userId] ~= nil then
        return false
    end
    local key = "Player_" .. tostring(userId)
    local token = HttpService:GenerateGUID(false)
    local loadedRecord: any = nil
    local sessionConflict = false
    local migrationError: string? = nil

    for attempt = 1, Config.Saving.RetryCount do
        local ok, result = pcall(function()
            return store:UpdateAsync(key, function(existing: any)
                local now = os.time()
                local lock = if type(existing) == "table" then existing.SessionLock else nil
                if type(lock) == "table" and lock.Token ~= token then
                    local lastHeartbeat = lock.LastHeartbeat
                    if not isFiniteNumber(lastHeartbeat)
                        or now - lastHeartbeat < Config.Saving.SessionLockTimeout then
                        sessionConflict = true
                        return nil
                    end
                end

                local storedData, storedDataError = getStoredData(existing)
                if storedDataError then
                    migrationError = storedDataError
                    return nil
                end

                local migrated, migrationFailure = migrate(storedData)
                if not migrated then
                    migrationError = migrationFailure or "Unknown data migration error."
                    return nil
                end

                local newLock: SessionLock = {
                    Token = token,
                    JobId = game.JobId,
                    PlaceId = game.PlaceId,
                    LockedAt = now,
                    LastHeartbeat = now,
                }

                local envelope: StoredProfile = {
                    Data = migrated,
                    SessionLock = newLock,
                }
                return envelope
            end)
        end)

        if ok and type(result) == "table" and type(result.Data) == "table"
            and type(result.SessionLock) == "table" and result.SessionLock.Token == token then
            loadedRecord = result
            break
        end

        if sessionConflict then
            warn(("[ABYSS] Refusing overlapping session for %s (%d).")
                :format(player.Name, userId))
            return false
        end
        if migrationError then
            warn(("[ABYSS] Data migration blocked for %s (%d): %s")
                :format(player.Name, userId, migrationError))
            return false
        end

        warn(("[ABYSS] Data load/lock failed for %s (attempt %d): %s")
            :format(player.Name, attempt, tostring(result)))
        if attempt < Config.Saving.RetryCount then
            task.wait(Config.Saving.RetryDelay * attempt)
        end
    end

    if not loadedRecord then
        return false
    end

    profiles[userId] = sanitize(loadedRecord.Data)
    profileOwners[userId] = player
    dirty[userId] = false
    generations[userId] = 0
    sessionTokens[userId] = token
    lastHeartbeatAt[userId] = loadedRecord.SessionLock.LastHeartbeat
    sessionLost[userId] = nil
    profileClosing[userId] = nil
    return true
end

function DataService:GetSnapshot(player: Player): PlayerData?
    local userId = player.UserId
    local profile = profiles[userId]
    if not profile or profileOwners[userId] ~= player then
        return nil
    end
    return cloneProfile(profile)
end

function DataService:GrantCapture(player: Player, creatureId: string, coins: number): (boolean, string?)
    local userId = player.UserId
    local profile = profiles[userId]
    if not profile or profileOwners[userId] ~= player then
        return false, "Data is still loading."
    end
    if self:HasLostSession(player) then
        return false, "Your data session expired. Please rejoin."
    end
    if profileClosing[userId] then
        return false, "Your data session is closing. Please rejoin."
    end
    if #profile.Creatures >= Config.Profile.MaxCreatures then
        return false, "Your collection is full."
    end
    if type(creatureId) ~= "string" or CreatureCatalog[creatureId] == nil then
        return false, "Invalid creature."
    end
    if not isFiniteNumber(coins) or coins < 0 or coins > 100000 then
        return false, "Invalid capture reward."
    end

    table.insert(profile.Creatures, {
        Uid = HttpService:GenerateGUID(false),
        CreatureId = creatureId,
        CapturedAt = os.time(),
    })
    profile.Coins = math.clamp(profile.Coins + math.floor(coins), 0, Config.Profile.MaxCoins)
    dirty[userId] = true
    generations[userId] = (generations[userId] or 0) + 1
    return true
end

function DataService:Save(player: Player, releaseSession: boolean?): boolean
    local userId = player.UserId
    local release = releaseSession == true
    if profiles[userId] ~= nil and profileOwners[userId] ~= player then
        return false
    end
    if release then
        profileClosing[userId] = true
    end

    while saving[userId] do
        task.wait(0.1)
    end
    saving[userId] = true

    local profile = profiles[userId]
    local token = sessionTokens[userId]
    if not profile or profileOwners[userId] ~= player or not token then
        saving[userId] = nil
        if release and profile == nil then
            profileClosing[userId] = nil
        end
        return profile == nil
    end

    if sessionLost[userId]
        or not lastHeartbeatAt[userId]
        or os.time() - lastHeartbeatAt[userId] >= Config.Saving.SessionLockTimeout - Config.Saving.SessionLockSafetyMargin then
        sessionLost[userId] = true
        saving[userId] = nil
        return false
    end

    local snapshot = cloneProfile(profile)
    local generationAtStart = generations[userId] or 0
    local key = "Player_" .. tostring(userId)
    local saved = false
    local confirmedHeartbeatAt: number? = nil

    for attempt = 1, Config.Saving.RetryCount do
        local ownershipMismatch = false
        local ok, result = pcall(function()
            return store:UpdateAsync(key, function(existing: any)
                if type(existing) ~= "table"
                    or type(existing.SessionLock) ~= "table"
                    or existing.SessionLock.Token ~= token then
                    ownershipMismatch = true
                    return nil
                end

                existing.Data = snapshot
                if release then
                    existing.SessionLock = nil
                else
                    existing.SessionLock.LastHeartbeat = os.time()
                end
                return existing
            end)
        end)

        local ownsResult = type(result) == "table"
            and type(result.Data) == "table"
            and (if release then result.SessionLock == nil
                else type(result.SessionLock) == "table" and result.SessionLock.Token == token)

        if ok and ownsResult then
            saved = true
            if not release and type(result.SessionLock) == "table"
                and isFiniteNumber(result.SessionLock.LastHeartbeat) then
                confirmedHeartbeatAt = result.SessionLock.LastHeartbeat
            end
            break
        end
        if ok and result == nil and ownershipMismatch then
            sessionLost[userId] = true
            break
        end

        warn(("[ABYSS] Data save/lease update failed for %s (attempt %d): %s")
            :format(player.Name, attempt, tostring(result)))
        if attempt < Config.Saving.RetryCount then
            task.wait(Config.Saving.RetryDelay * attempt)
        end
    end

    if saved and release then
        profiles[userId] = nil
        profileOwners[userId] = nil
        dirty[userId] = nil
        generations[userId] = nil
        sessionTokens[userId] = nil
        lastHeartbeatAt[userId] = nil
        sessionLost[userId] = nil
        profileClosing[userId] = nil
    elseif saved then
        lastHeartbeatAt[userId] = confirmedHeartbeatAt or os.time()
        if (generations[userId] or 0) == generationAtStart then
            dirty[userId] = false
        end
    end

    saving[userId] = nil
    return saved
end

function DataService:IsDirty(player: Player): boolean
    return dirty[player.UserId] == true
end

function DataService:IsLoaded(player: Player): boolean
    local userId = player.UserId
    return profiles[userId] ~= nil
        and sessionTokens[userId] ~= nil
        and profileOwners[userId] == player
end

function DataService:IsClosing(player: Player): boolean
    return profileClosing[player.UserId] == true
end

function DataService:HasLostSession(player: Player): boolean
    local userId = player.UserId
    if sessionLost[userId] then
        return true
    end

    local lastHeartbeat = lastHeartbeatAt[userId]
    if not lastHeartbeat or os.time() - lastHeartbeat >= Config.Saving.SessionLockTimeout - Config.Saving.SessionLockSafetyMargin then
        sessionLost[userId] = true
        return true
    end

    return false
end

function DataService:Release(player: Player): boolean
    -- Only the Player instance that owns the in-memory profile may release it.
    if profiles[player.UserId] ~= nil and profileOwners[player.UserId] ~= player then
        return false
    end

    -- Persist the final snapshot and clear the lease atomically. On failure,
    -- retain the local profile and retry while this server is still alive.
    local released = self:Save(player, true)
    if not released and not sessionLost[player.UserId] then
        task.spawn(function()
            for attempt = 1, Config.Saving.ReleaseRetryCount do
                task.wait(Config.Saving.ReleaseRetryDelay * attempt)
                if self:Save(player, true) then
                    return
                end
            end
            warn(("[ABYSS] Final save retries exhausted for %s (%d); the session lease will expire naturally.")
                :format(player.Name, player.UserId))
        end)
    end
    return released
end

return DataService
